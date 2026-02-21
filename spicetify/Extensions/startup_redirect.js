(function StartupRedirect() {
    // Wait for Spicetify History API to be ready
    if (!Spicetify.Platform?.History) {
        setTimeout(StartupRedirect, 300);
        return;
    }

    // Define your target path (BetterLibrary usually lives here)
    // Note: Check if your BetterLibrary uses /betterlibrary or /apps/betterlibrary
    // You can check by clicking it and looking at the address bar (if enabled)
    // or just try '/betterlibrary' first.
    const TARGET_PATH = '/betterlibrary';

    function redirect() {
        const currentPath = Spicetify.Platform.History.location.pathname;
        
        // Only redirect if we are at the root (Home)
        if (currentPath === '/' || currentPath === '/home') {
            Spicetify.Platform.History.replace(TARGET_PATH);
        }
    }

    // Redirect immediately
    redirect();

    // Also add a listener in case Spotify tries to go "Back" to home
    Spicetify.Platform.History.listen((location) => {
        if (location.pathname === '/' || location.pathname === '/home') {
             Spicetify.Platform.History.replace(TARGET_PATH);
        }
    });
})();

(function FocusFix() {
    // Wait for the app to load
    const observer = new MutationObserver(() => {
        const iframe = document.querySelector('iframe[src*="betterlibrary"]'); // Or whatever selector matches the app container
        if (iframe && iframe.contentWindow) {
            // Re-dispatch key events from iframe to top window
            iframe.contentWindow.addEventListener('keydown', (e) => {
                const event = new KeyboardEvent('keydown', e);
                window.dispatchEvent(event);
            });
            observer.disconnect(); // Stop watching once attached
        }
    });
    
    observer.observe(document.body, { childList: true, subtree: true });
})();

