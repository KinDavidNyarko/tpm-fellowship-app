/** @type {import('tailwindcss').Config} */
module.exports = {
  content: [
    "./app/**/*.{js,jsx}",
    "./components/**/*.{js,jsx}",
  ],
  theme: {
    extend: {
      colors: {
        cream: "#FBF7EE",
        ink: "#1B2340",
        gold: "#D9A441",
        muted: "#9A927E",
        mutedDark: "#7A7263",
        cardBorder: "#EFE9DC",
        fieldBorder: "#E7E1D3",
        body: "#4A4536",
        danger: "#B24C34",
        success: "#2F6B4F",
        orange: "#E07B28",
      },
      fontFamily: {
        display: ["Fraunces", "serif"],
        sans: ["IBM Plex Sans", "sans-serif"],
      },
    },
  },
  plugins: [],
};
