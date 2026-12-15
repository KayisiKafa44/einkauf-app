{{flutter_js}}
{{flutter_build_config}}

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
