'use strict';
const MANIFEST = 'flutter-app-manifest';
const TEMP = 'flutter-temp-cache';
const CACHE_NAME = 'flutter-app-cache';

const RESOURCES = {"assets/AssetManifest.bin": "c62529231871735d32d346875dee2a05",
"assets/AssetManifest.bin.json": "21b23d864095112c3a74e7d9931bd840",
"assets/AssetManifest.json": "3ee8a7b1be29c8bfcbeba440f45e3bd2",
"assets/assets/fonts/AnnieUseYourTelescope-Regular.ttf": "5a6b9c2a0fcf8141c1bbf42b27fdafab",
"assets/assets/fonts/ReenieBeanie-Regular.ttf": "8cb243bf82f1be05fd8771cf09bff808",
"assets/assets/fonts/Roboto-Regular.ttf": "303c6d9e16168364d3bc5b7f766cfff4",
"assets/assets/fonts/RubikDirt-Regular.ttf": "0bf08523d9252c89af1065056585e522",
"assets/assets/fonts/Slackey-Regular.ttf": "541d88a3d01df6246d1e56c6ff659c77",
"assets/assets/fonts/SpecialElite-Regular.ttf": "0361d96faa98b0a716bec7e56e794c3d",
"assets/assets/fonts/SpecialElite.ttf": "e91f4ee1fa3e86ac219fbfa0d175e774",
"assets/assets/introPage/backImg.png": "14d1893c13e5481c25d070e7ea6013c2",
"assets/assets/introPage/backPaper.png": "2e7c088cf9153460a48725556caddcae",
"assets/assets/introPage/backPaperTopics.png": "ed04ecd03fc428d2e847b374118a59c3",
"assets/assets/introPage/blue%2520avatars%25202.png": "8c57643e189bf8525b927230d9c186fc",
"assets/assets/introPage/blueAvatars.png": "4fd5b33b4c31f19f6c5a4b4fee5bb70c",
"assets/assets/introPage/blueAvatars5.png": "e5d70ee57aa613e5ae19ea451a4b54c8",
"assets/assets/introPage/downArrow.png": "a93fa4c92159f00ea57ab172e6e273b0",
"assets/assets/introPage/fullSphere.png": "1542986f9cee552cbb6dd417cf07bed5",
"assets/assets/introPage/goldenflower.png": "60dfe12cb1e27a637f791a200eacfd12",
"assets/assets/introPage/green%2520avatars%25202.png": "010528cfdc59abd79ed6c08a5aa17db9",
"assets/assets/introPage/greenAvatars.png": "bb94652000f4c61e0eb769a1a63fe0fa",
"assets/assets/introPage/greenAvatars5.png": "7c0d06d91513b4eec3226046ead62dc5",
"assets/assets/introPage/greenflower.png": "2d1defb60ac097e1de0fa2e7865fa202",
"assets/assets/introPage/halfSphere.png": "e7363175a4e7d54011606a4540cc1bfc",
"assets/assets/introPage/information.png": "99a2aa4a06b39589337edef9262c0586",
"assets/assets/introPage/knowsyFamily.png": "fa495b1d65295ed85eea123561585fa7",
"assets/assets/introPage/knowsylogo.png": "7cf820669227eb1426d6fa568122308f",
"assets/assets/introPage/knowsyText.png": "58a801973e881d70156a32b3e87d1c9d",
"assets/assets/introPage/knowsyTextFull.png": "1017416a9fd76cf1756655951413f2a3",
"assets/assets/introPage/pinkLoveLogo.png": "40a1a04bf4140ba7ddb18ff21acc7c71",
"assets/assets/introPage/Polygon.png": "445da4a7fafce1be6c708f9e07d2beae",
"assets/assets/introPage/Rectangle.png": "f3f30e93ff3414199212f8e05c9099a8",
"assets/assets/introPage/RectangleRotated.png": "14dbdcf8e2aba1ab000f5cf45a5cb496",
"assets/assets/introPage/red%2520avatars%25202.png": "0ab7e176affc3e7c9f4ba0672e4c3149",
"assets/assets/introPage/redAvatars.png": "00e91509fd9dba7089d31ef94e5a701e",
"assets/assets/introPage/redAvatars5.png": "28729e04d09a8797f7d141fea96793db",
"assets/assets/introPage/redLoveLogo.png": "d65b7aace06a6e51c9152b0b551df73d",
"assets/assets/introPage/starLogo.png": "46dc9bad70c76c1ca1f8a440d0061214",
"assets/assets/introPage/whitePaper.png": "92e686e58a430851b5fb7cb2b7a2250f",
"assets/assets/introPage/yellow%2520avatars%25203.png": "d5a92b7bdd2150a33277820047e773f2",
"assets/assets/introPage/yellowAvatars.png": "315230d3a3b2e20f35ebfeb5236f814e",
"assets/assets/introPage/yellowAvatars5.png": "dd7d3630512c58a30954c59a8da85863",
"assets/assets/mainDart_File/blue%2520avatars%25202.png": "8c57643e189bf8525b927230d9c186fc",
"assets/assets/mainDart_File/blurBG.png": "86342c6e501ae69bd587c4f76e36e36b",
"assets/assets/mainDart_File/flowerImg.png": "78b396f504778653d88035aedada9163",
"assets/assets/mainDart_File/goldenflower.png": "60dfe12cb1e27a637f791a200eacfd12",
"assets/assets/mainDart_File/green%2520avatars%25202.png": "010528cfdc59abd79ed6c08a5aa17db9",
"assets/assets/mainDart_File/greenAvatars.png": "4126d1495c62d0a4053938c6e6a1a88c",
"assets/assets/mainDart_File/greenflower.png": "2d1defb60ac097e1de0fa2e7865fa202",
"assets/assets/mainDart_File/groupPics.png": "aeb1838033ff79f3b1f25be41dd07b45",
"assets/assets/mainDart_File/Instagram.png": "647c65680d4f7e368973bd5ddd1df13a",
"assets/assets/mainDart_File/knowsyLogo.png": "cd85a2a030df65f4f7dca6f480f104a9",
"assets/assets/mainDart_File/knowsyLogo3.png": "ff93214e3d7cde9dddf79ad718885beb",
"assets/assets/mainDart_File/knowsyText.png": "58a801973e881d70156a32b3e87d1c9d",
"assets/assets/mainDart_File/knowsyTextFull.png": "1017416a9fd76cf1756655951413f2a3",
"assets/assets/mainDart_File/loveImg.png": "823307c80d2a116cf4ede6f5b323bc99",
"assets/assets/mainDart_File/luverlyLogo.png": "df654047733296fed9b4972af7a7cb82",
"assets/assets/mainDart_File/messagesSMIcon.png": "451b95cce4eb678c245a0cdfc2532574",
"assets/assets/mainDart_File/paper.png": "6fb594533f13a4c61f7c01ea7be591c1",
"assets/assets/mainDart_File/pinInterest.png": "ef32d03b6de23ac50ff4e1f47512359b",
"assets/assets/mainDart_File/pinkLoveLogo.png": "40a1a04bf4140ba7ddb18ff21acc7c71",
"assets/assets/mainDart_File/purpleAvatars.png": "5687d34c5eca574e50c0bab7b21ad506",
"assets/assets/mainDart_File/red%2520avatars%25202.png": "0ab7e176affc3e7c9f4ba0672e4c3149",
"assets/assets/mainDart_File/Redit.png": "de51a97817cea6a0ace5ddce63adad16",
"assets/assets/mainDart_File/redLoveLogo.png": "d65b7aace06a6e51c9152b0b551df73d",
"assets/assets/mainDart_File/sfety_Pin.png": "09b6d21eef52b27cfbfaca88678fa68a",
"assets/assets/mainDart_File/starLogo.png": "46dc9bad70c76c1ca1f8a440d0061214",
"assets/assets/mainDart_File/yellow%2520avatars%25203.png": "d5a92b7bdd2150a33277820047e773f2",
"assets/assets/mainDart_File/yellowAvatars.png": "d02f8e7fb4e6035453e01e8bbb9e098b",
"assets/assets/mainDart_File/Youtube.png": "895b77c9686cb50bb24f5d112dca2599",
"assets/FontManifest.json": "62de5497715c1e231b2b1eadef1a3dc7",
"assets/fonts/MaterialIcons-Regular.otf": "b732bb32cb180474ab4c3c30ea356159",
"assets/NOTICES": "7a8089544a061ef104e9c1c07a815992",
"assets/packages/cupertino_icons/assets/CupertinoIcons.ttf": "33b7d9392238c04c131b6ce224e13711",
"assets/shaders/ink_sparkle.frag": "ecc85a2e95f5e9f53123dcaf8cb9b6ce",
"canvaskit/canvaskit.js": "728b2d477d9b8c14593d4f9b82b484f3",
"canvaskit/canvaskit.js.symbols": "bdcd3835edf8586b6d6edfce8749fb77",
"canvaskit/canvaskit.wasm": "7a3f4ae7d65fc1de6a6e7ddd3224bc93",
"canvaskit/chromium/canvaskit.js": "8191e843020c832c9cf8852a4b909d4c",
"canvaskit/chromium/canvaskit.js.symbols": "b61b5f4673c9698029fa0a746a9ad581",
"canvaskit/chromium/canvaskit.wasm": "f504de372e31c8031018a9ec0a9ef5f0",
"canvaskit/skwasm.js": "ea559890a088fe28b4ddf70e17e60052",
"canvaskit/skwasm.js.symbols": "e72c79950c8a8483d826a7f0560573a1",
"canvaskit/skwasm.wasm": "39dd80367a4e71582d234948adc521c0",
"favicon.png": "2d91e639b0d5190b8c19616b07e7d47e",
"flutter.js": "83d881c1dbb6d6bcd6b42e274605b69c",
"flutter_bootstrap.js": "c0b0700a1d16979c09b18f59ef3852d9",
"fonts/MaterialIcons-Regular.otf": "286bf2a3c8d2518913efc3760bfce04a",
"fonts/ReenieBeanie-Regular.ttf": "8cb243bf82f1be05fd8771cf09bff808",
"icons/Icon-192.png": "5b872d2f222703e1e56e90a84acd3bfd",
"icons/Icon-512.png": "4207e768e03cb9e89cbbd0f964bbe1e8",
"icons/Icon-maskable-192.png": "5b872d2f222703e1e56e90a84acd3bfd",
"icons/Icon-maskable-512.png": "4207e768e03cb9e89cbbd0f964bbe1e8",
"index.html": "5ae27b7e38c1162410d9dfc0f8ab4c51",
"/": "5ae27b7e38c1162410d9dfc0f8ab4c51",
"main.dart.js": "b0a66062a20c95f5efec1c09d914d21d",
"manifest.json": "66ef5871c3b4421f9abcd213f254ae18",
"version.json": "aa23b83c9dcf5e956a9d4aa39cd0e77b"};
// The application shell files that are downloaded before a service worker can
// start.
const CORE = ["main.dart.js",
"index.html",
"flutter_bootstrap.js",
"assets/AssetManifest.bin.json",
"assets/FontManifest.json"];

// During install, the TEMP cache is populated with the application shell files.
self.addEventListener("install", (event) => {
  self.skipWaiting();
  return event.waitUntil(
    caches.open(TEMP).then((cache) => {
      return cache.addAll(
        CORE.map((value) => new Request(value, {'cache': 'reload'})));
    })
  );
});
// During activate, the cache is populated with the temp files downloaded in
// install. If this service worker is upgrading from one with a saved
// MANIFEST, then use this to retain unchanged resource files.
self.addEventListener("activate", function(event) {
  return event.waitUntil(async function() {
    try {
      var contentCache = await caches.open(CACHE_NAME);
      var tempCache = await caches.open(TEMP);
      var manifestCache = await caches.open(MANIFEST);
      var manifest = await manifestCache.match('manifest');
      // When there is no prior manifest, clear the entire cache.
      if (!manifest) {
        await caches.delete(CACHE_NAME);
        contentCache = await caches.open(CACHE_NAME);
        for (var request of await tempCache.keys()) {
          var response = await tempCache.match(request);
          await contentCache.put(request, response);
        }
        await caches.delete(TEMP);
        // Save the manifest to make future upgrades efficient.
        await manifestCache.put('manifest', new Response(JSON.stringify(RESOURCES)));
        // Claim client to enable caching on first launch
        self.clients.claim();
        return;
      }
      var oldManifest = await manifest.json();
      var origin = self.location.origin;
      for (var request of await contentCache.keys()) {
        var key = request.url.substring(origin.length + 1);
        if (key == "") {
          key = "/";
        }
        // If a resource from the old manifest is not in the new cache, or if
        // the MD5 sum has changed, delete it. Otherwise the resource is left
        // in the cache and can be reused by the new service worker.
        if (!RESOURCES[key] || RESOURCES[key] != oldManifest[key]) {
          await contentCache.delete(request);
        }
      }
      // Populate the cache with the app shell TEMP files, potentially overwriting
      // cache files preserved above.
      for (var request of await tempCache.keys()) {
        var response = await tempCache.match(request);
        await contentCache.put(request, response);
      }
      await caches.delete(TEMP);
      // Save the manifest to make future upgrades efficient.
      await manifestCache.put('manifest', new Response(JSON.stringify(RESOURCES)));
      // Claim client to enable caching on first launch
      self.clients.claim();
      return;
    } catch (err) {
      // On an unhandled exception the state of the cache cannot be guaranteed.
      console.error('Failed to upgrade service worker: ' + err);
      await caches.delete(CACHE_NAME);
      await caches.delete(TEMP);
      await caches.delete(MANIFEST);
    }
  }());
});
// The fetch handler redirects requests for RESOURCE files to the service
// worker cache.
self.addEventListener("fetch", (event) => {
  if (event.request.method !== 'GET') {
    return;
  }
  var origin = self.location.origin;
  var key = event.request.url.substring(origin.length + 1);
  // Redirect URLs to the index.html
  if (key.indexOf('?v=') != -1) {
    key = key.split('?v=')[0];
  }
  if (event.request.url == origin || event.request.url.startsWith(origin + '/#') || key == '') {
    key = '/';
  }
  // If the URL is not the RESOURCE list then return to signal that the
  // browser should take over.
  if (!RESOURCES[key]) {
    return;
  }
  // If the URL is the index.html, perform an online-first request.
  if (key == '/') {
    return onlineFirst(event);
  }
  event.respondWith(caches.open(CACHE_NAME)
    .then((cache) =>  {
      return cache.match(event.request).then((response) => {
        // Either respond with the cached resource, or perform a fetch and
        // lazily populate the cache only if the resource was successfully fetched.
        return response || fetch(event.request).then((response) => {
          if (response && Boolean(response.ok)) {
            cache.put(event.request, response.clone());
          }
          return response;
        });
      })
    })
  );
});
self.addEventListener('message', (event) => {
  // SkipWaiting can be used to immediately activate a waiting service worker.
  // This will also require a page refresh triggered by the main worker.
  if (event.data === 'skipWaiting') {
    self.skipWaiting();
    return;
  }
  if (event.data === 'downloadOffline') {
    downloadOffline();
    return;
  }
});
// Download offline will check the RESOURCES for all files not in the cache
// and populate them.
async function downloadOffline() {
  var resources = [];
  var contentCache = await caches.open(CACHE_NAME);
  var currentContent = {};
  for (var request of await contentCache.keys()) {
    var key = request.url.substring(origin.length + 1);
    if (key == "") {
      key = "/";
    }
    currentContent[key] = true;
  }
  for (var resourceKey of Object.keys(RESOURCES)) {
    if (!currentContent[resourceKey]) {
      resources.push(resourceKey);
    }
  }
  return contentCache.addAll(resources);
}
// Attempt to download the resource online before falling back to
// the offline cache.
function onlineFirst(event) {
  return event.respondWith(
    fetch(event.request).then((response) => {
      return caches.open(CACHE_NAME).then((cache) => {
        cache.put(event.request, response.clone());
        return response;
      });
    }).catch((error) => {
      return caches.open(CACHE_NAME).then((cache) => {
        return cache.match(event.request).then((response) => {
          if (response != null) {
            return response;
          }
          throw error;
        });
      });
    })
  );
}
