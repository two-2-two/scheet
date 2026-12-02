{
  "rewrites": [
    { "source": "/api/:path*", "destination": "/api/index?__path=:path*" },
    { "source": "/:path*", "destination": "/api/index?__path=__page/:path*" }
  ],
  "functions": {
    "api/index.js": { "maxDuration": 30, "includeFiles": "public/**" }
  }
}
