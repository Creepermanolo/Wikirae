(function () {
    

    document.querySelectorAll(".collapsible-title").forEach(function (h) {
        var btn = h.querySelector(".toggle");
        var body = h.nextElementSibling;
        function toggle() {
            var open = btn.getAttribute("aria-expanded") === "true";
            btn.setAttribute("aria-expanded", open ? "false" : "true");
            btn.textContent = open ? "+" : "-";
            body.hidden = open;
        }
        h.addEventListener("click", function (e) {
            if (e.target.closest("a")) return;
            toggle();
        });
    });
})();
