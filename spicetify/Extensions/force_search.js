(function ForceSearch() {
    function focusSearch(e) {
        // Only trigger if '/' is pressed and user isn't already typing in a box
        if (e.key === '/' && e.target.tagName !== 'INPUT' && e.target.tagName !== 'TEXTAREA') {
            e.preventDefault(); // Stop '/' from being typed into the box once focused
            
            // Try standard selector (Top Bar)
            let searchInput = document.querySelector('.main-topBar-searchBar');
            
            // If not found, try Sidebar selector (Text Theme specific)
            if (!searchInput) {
                 searchInput = document.querySelector('input[data-testid="search-input"]');
            }
            
            // If found, focus and select all text
            if (searchInput) {
                searchInput.focus();
                searchInput.select();
            }
        }
    }

    // Add listener to the window
    window.addEventListener('keydown', focusSearch);
})();

