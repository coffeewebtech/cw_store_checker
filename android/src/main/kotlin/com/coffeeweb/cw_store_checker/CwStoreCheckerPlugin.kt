package com.coffeeweb.cw_store_checker

import android.content.Context
import android.os.Build
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.MethodChannel.MethodCallHandler
import io.flutter.plugin.common.MethodChannel.Result

/** Android install-source plugin for [CwStoreChecker]. */
class CwStoreCheckerPlugin : FlutterPlugin, MethodCallHandler {
  private lateinit var channel: MethodChannel
  private var applicationContext: Context? = null

  override fun onAttachedToEngine(flutterPluginBinding: FlutterPlugin.FlutterPluginBinding) {
    applicationContext = flutterPluginBinding.applicationContext
    channel = MethodChannel(
      flutterPluginBinding.binaryMessenger,
      "com.coffeeweb/cw_store_checker",
    )
    channel.setMethodCallHandler(this)
  }

  override fun onMethodCall(call: MethodCall, result: Result) {
    if (call.method == "getSource") {
      val context = applicationContext
      if (context == null) {
        result.success(null)
        return
      }
      result.success(installerPackageName(context))
    } else {
      result.notImplemented()
    }
  }

  private fun installerPackageName(context: Context): String? {
    val packageManager = context.packageManager
    val packageName = context.packageName
    return if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
      try {
        packageManager.getInstallSourceInfo(packageName).installingPackageName
      } catch (_: Exception) {
        @Suppress("DEPRECATION")
        packageManager.getInstallerPackageName(packageName)
      }
    } else {
      @Suppress("DEPRECATION")
      packageManager.getInstallerPackageName(packageName)
    }
  }

  override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
    channel.setMethodCallHandler(null)
    applicationContext = null
  }
}
