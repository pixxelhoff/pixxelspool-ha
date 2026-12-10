// The PixxelSpool mark in one color for Home Assistant's sidebar, as the icon "pixxelspool:logo".
// How to install it: see "Sidebar icon" in the app's documentation (pixxelspool/DOCS.md).
(() => {
  const logo = {
    path: "M3.54 4.05A1.91 1.91 0 0 1 7.35 4.05V20.59A1.91 1.91 0 0 1 3.54 20.59ZM5.19 9.14A7.64 7.64 0 1 1 20.46 9.14A7.64 7.64 0 1 1 5.19 9.14ZM8.24 5.4L7.41 6.23L10.32 9.14L7.41 12.04L8.24 12.87L11.15 9.97L12 10.82L10.77 12.04L11.6 12.87L12.83 11.65L14.05 12.87L14.88 12.04L13.66 10.82L14.51 9.97L17.41 12.87L18.24 12.04L15.34 9.14L18.24 6.23L17.41 5.4L14.51 8.3L13.66 7.46L14.88 6.23L14.05 5.4L12.83 6.62L11.6 5.4L10.77 6.23L12 7.46L11.15 8.3ZM11.98 9.14L12.83 8.29L13.68 9.14L12.83 9.98Z",
    viewBox: "0 0 24 24",
  };
  window.customIcons = window.customIcons || {};
  window.customIcons.pixxelspool = {
    getIcon: async () => logo,
    getIconList: async () => [{ name: "logo", keywords: ["pixxelspool", "filament", "spool"] }],
  };
})();
