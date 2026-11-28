
package com.muslim.app

import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.Context
import android.widget.RemoteViews
import java.text.SimpleDateFormat
import java.util.Calendar
import java.util.Date
import java.util.Locale

class MuslimWidgetProvider : AppWidgetProvider() {

    override fun onEnabled(context: Context) {
        super.onEnabled(context)
        MuslimWidgetUpdateReceiver.schedule(context)
    }

    override fun onDisabled(context: Context) {
        super.onDisabled(context)
        MuslimWidgetUpdateReceiver.cancel(context)
    }

    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray
    ) {
        for (widgetId in appWidgetIds) {
            updateWidget(context, appWidgetManager, widgetId)
        }
    }

    companion object {

        private val adhkar = listOf(
            "سبحان الله",
            "الحمد لله",
            "لا إله إلا الله",
            "الله أكبر",
            "أستغفر الله"
        )

        fun updateWidget(
            context: Context,
            manager: AppWidgetManager,
            widgetId: Int
        ) {
            val views = RemoteViews(
                context.packageName,
                R.layout.muslim_widget
            )

            val prefs = context.getSharedPreferences(
                "muslim_widget_data",
                Context.MODE_PRIVATE
            )

            val now = Date()

            val timeFormat = SimpleDateFormat(
                "hh:mm a",
                Locale("ar")
            )

            val calendar = Calendar.getInstance()
            val minuteSlot = calendar.get(Calendar.MINUTE) / 2
            val dhikrIndex = minuteSlot % adhkar.size

            val clock = prefs.getString("clock", null)
                ?: timeFormat.format(now)

            val date = prefs.getString(
                "date",
                "التاريخ غير متاح"
            ) ?: "التاريخ غير متاح"

            val location = prefs.getString(
                "location",
                "غير محدد"
            ) ?: "غير محدد"

            val nextPrayer = prefs.getString(
                "nextPrayer",
                "غير محددة"
            ) ?: "غير محددة"

            val prayerTimes = prefs.getString(
                "prayerTimes",
                "مواقيت الصلاة غير متاحة"
            ) ?: "مواقيت الصلاة غير متاحة"

            val dhikr = prefs.getString(
                "dhikr",
                adhkar[dhikrIndex]
            ) ?: adhkar[dhikrIndex]

            views.setTextViewText(
                R.id.widget_clock,
                clock
            )

            views.setTextViewText(
                R.id.widget_date,
                date
            )

            views.setTextViewText(
                R.id.widget_location,
                "الموقع: $location"
            )

            views.setTextViewText(
                R.id.widget_next_prayer,
                "الصلاة القادمة: $nextPrayer"
            )

            views.setTextViewText(
                R.id.widget_prayer_times,
                prayerTimes
            )

            views.setTextViewText(
                R.id.widget_dhikr,
                dhikr
            )

            views.setTextViewText(
                R.id.widget_salah,
                "اللهم صل وسلم على نبينا محمد ﷺ"
            )

            manager.updateAppWidget(widgetId, views)
        }
    }
}