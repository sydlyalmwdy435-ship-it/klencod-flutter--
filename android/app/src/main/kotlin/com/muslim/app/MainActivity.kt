
package com.muslim.app

import android.content.Context
import android.content.Intent
import android.appwidget.AppWidgetManager
import android.content.ComponentName
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {

    private val CHANNEL = "com.muslim.app/widget"

    override fun configureFlutterEngine(
        flutterEngine: FlutterEngine
    ) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            CHANNEL
        ).setMethodCallHandler { call, result ->

            if (call.method == "updateWidget") {

                val prefs = getSharedPreferences(
                    "muslim_widget_data",
                    Context.MODE_PRIVATE
                )

                val clock = call.argument<String>("clock") ?: "--:--"
                val date = call.argument<String>("date") ?: ""
                val location = call.argument<String>("location") ?: ""
                val nextPrayer = call.argument<String>("nextPrayer") ?: ""
                val prayerTimes = call.argument<String>("prayerTimes") ?: ""
                val dhikr = call.argument<String>("dhikr") ?: ""

                prefs.edit()
                    .putString("clock", clock)
                    .putString("date", date)
                    .putString("location", location)
                    .putString("nextPrayer", nextPrayer)
                    .putString("prayerTimes", prayerTimes)
                    .putString("dhikr", dhikr)
                    .apply()

                val manager = AppWidgetManager.getInstance(this)

                val component = ComponentName(
                    this,
                    MuslimWidgetProvider::class.java
                )

                val ids = manager.getAppWidgetIds(component)

                for (id in ids) {
                    MuslimWidgetProvider.updateWidget(
                        this,
                        manager,
                        id
                    )
                }

                result.success(true)

            } else {
                result.notImplemented()
            }
        }
    }
}