# Hello, and welcome!

This is a small raytracer written in C++ with no external dependencies. It's at an early stage: right now it renders a 256×256 color gradient as a PPM image.

## Build and run

```sh
make run    # build and render to image.ppm
make view   # also convert to image.png and open it (macOS, needs ImageMagick)
```

The Makefile uses `clang++` with C++17. It only tracks `main.cpp`, so after editing a header, use `make -B run` to force a rebuild.

## Where things are

- `main.cpp`: the render loop
- `vec3.h`: vector and point math
- `color.h`: writes pixel colors
- `ray.h`: the ray class (not used by the renderer yet)

Contributions are welcome. Keep changes small, and check that the image still renders before you submit.
