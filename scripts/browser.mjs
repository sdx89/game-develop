import {createRequire} from 'node:module';
import {pathToFileURL} from 'node:url';
import assert from 'node:assert/strict';
const root = process.env.GAMEFORGE_CACHE;
const req = createRequire(root + '/design/package.json');
const load = async name => (await import(pathToFileURL(req.resolve(name)))).default;
const chromium = await load('@sparticuz/chromium');
const browser = await (await load('puppeteer')).launch({executablePath:await chromium.executablePath(), args:[...chromium.args,'--enable-webgl','--use-angle=swiftshader'],headless:true});
try {
 const page = await browser.newPage();
 await page.setContent('<button onclick="this.textContent=1">0</button><canvas></canvas>');
 await page.click('button');
 assert.equal(await page.$eval('button',b=>b.textContent),'1');
 const pixel=await page.evaluate(()=>{
   const gl=document.querySelector('canvas').getContext('webgl2');
   gl.clearColor(1,0,0,1);
   gl.clear(gl.COLOR_BUFFER_BIT);
   const p=new Uint8Array(4);
   gl.readPixels(0,0,1,1,gl.RGBA,gl.UNSIGNED_BYTE,p);
   return [...p];
 });
 assert.deepEqual(pixel,[255,0,0,255]);
 await page.screenshot({path:root+'/browser-test.png'});
 console.log('PASS click and WebGL2 pixel readback');
} finally {await browser.close()}
