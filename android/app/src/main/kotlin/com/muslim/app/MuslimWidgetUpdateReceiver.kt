
package com.muslim.app

import android.app.AlarmManager
import android.app.PendingIntent
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.appwidget.AppWidgetManager
import android.os.Build

class MuslimWidgetUpdateReceiver : BroadcastReceiver() {

    override fun onReceive(context: Context, intent: Intent?) {

        val manager = AppWidgetManager.getInstance(context)

        val widgetIds = manager.getAppWidgetIds(
            android.content.ComponentName(
                context,
                MuslimWidgetProvider::class.java
            )
        )

        for (widgetId in widgetIds) {
            MuslimWidgetProvider.updateWidget(
                context,
                manager,
                widgetId
            )
        }
    }

    companion object {

        const val ACTION_UPDATE =
            "com.muslim.app.ACTION_UPDATE_WIDGET"

        fun schedule(context: Context) {

            val alarmManager =
                context.getSystemService(Context.ALARM_SERVICE)
                    as AlarmManager

            val intent = Intent(
                context,
                MuslimWidgetUpdateReceiver::class.java
            ).apply {
                action = ACTION_UPDATE
            }

            val flags = PendingIntent.FLAG_UPDATE_CURRENT or
                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
                    PendingIntent.FLAG_IMMUTABLE
                } else {
                    0
                }

            val pendingIntent = PendingIntent.getBroadcast(
                context,
                1001,
                intent,
                flags
            )

            alarmManager.setInexactRepeating(
                AlarmManager.RTC,
                System.currentTimeMillis() + 15 * 60 * 1000,
                15 * 60 * 1000,
                pendingIntent
            )
        }

        fun cancel(context: Context) {

            val intent = Intent(
                context,
                MuslimWidgetUpdateReceiver::class.java
            ).apply {
                action = ACTION_UPDATE
            }

            val pendingIntent = PendingIntent.getBroadcast(
                context,
                1001,
                intent,
                PendingIntent.FLAG_NO_CREATE or
                    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
                        PendingIntent.FLAG_IMMUTABLE
                    } else {
                        0
                    }
            )

            if (pendingIntent != null) {
                val alarmManager =
                    context.getSystemService(Context.ALARM_SERVICE)
                        as AlarmManager

                alarmManager.cancel(pendingIntent)
                pendingIntent.cancel()
            }
        }
    }
}