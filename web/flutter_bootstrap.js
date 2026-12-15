{{flutter_js}}
{{flutter_build_config}}

if (window._flutter?.buildConfig?.builds) {
  for (const build of window._flutter.buildConfig.builds) {
    if (build.compileTarget === 'dart2js') {
      build.mainJsPath = 'main-prospekte-v5.dart.js';
    }
  }
}

_flutter.loader.load({
  config: {
    renderer: 'canvaskit',
    canvasKitBaseUrl: 'canvaskit/',
  },
  onEntrypointLoaded: async function (engineInitializer) {
    try {
      const appRunner = await engineInitializer.initializeEngine();
      await appRunner.runApp();
      document.getElementById('flutter-loading')?.remove();
    } catch (error) {
      window.showFlutterStartupError?.(error);
    }
  },
}).catch((error) => {
  window.showFlutterStartupError?.(error);
});
