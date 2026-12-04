// Makes the game fully offline for the app: removes the Google Fonts links
// and fetches the free Pixelify Sans font into www/fonts if it isn't there yet.
const fs = require('fs'), path = require('path'), https = require('https');
const file = path.join(__dirname, '..', 'www', 'index.html');
let html = fs.readFileSync(file, 'utf8');
html = html.replace(/<link[^>]+fonts\.(googleapis|gstatic)\.com[^>]*>\s*/g, '');
fs.writeFileSync(file, html);
fs.mkdirSync(path.join(__dirname, '..', 'www', 'fonts'), { recursive: true });
const ofl = path.join(__dirname, '..', 'www', 'fonts', 'OFL.txt');
if (!fs.existsSync(ofl)) https.get('https://raw.githubusercontent.com/google/fonts/main/ofl/pixelifysans/OFL.txt', r => { if (r.statusCode === 200) r.pipe(fs.createWriteStream(ofl)); }).on('error', () => {});
const font = path.join(__dirname, '..', 'www', 'fonts', 'PixelifySans.ttf');
if (fs.existsSync(font)) console.log('font ok'); else {
const url = 'https://raw.githubusercontent.com/google/fonts/main/ofl/pixelifysans/PixelifySans%5Bwght%5D.ttf';
https.get(url, r => {
  if (r.statusCode !== 200) { console.warn('Could not download the font (' + r.statusCode + '). The game will use the system font.'); return; }
  r.pipe(fs.createWriteStream(font)).on('finish', () => console.log('font downloaded'));
}).on('error', e => console.warn('Font download failed, using the system font:', e.message));
}
