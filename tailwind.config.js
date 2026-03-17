/** @type {import('tailwindcss').Config} */
export default {
  content: [
    "./index.html",
    "./src/**/*.{js,ts,jsx,tsx}",
  ],
  theme: {
    extend: {
      fontFamily: {
        'patrick': ['"Patrick Hand"', 'cursive'],
      },
      colors: {
        'gray-6': '#454545',
        'gray-5': '#696969',
        'gray-3': '#b4b4b4',
        'gray-1': '#eeeeee',
        'accent-green': '#4da764',
        'accent-red': '#e12b56',
      },
      borderWidth: {
        '3': '3px',
      },
      boxShadow: {
        'small': '0px 4px 4px 0px rgba(0, 0, 0, 0.25)',
      },
    },
  },
  plugins: [],
}
