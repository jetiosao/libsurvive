all: build

build:
	mkdir -p bin
	cd bin && cmake -DCMAKE_BUILD_TYPE=RelWithDebInfo -DUSE_HIDAPI=1 -DUSE_LIBUSB=0 .. && cmake --build .  -j 4

install: build
	cd bin && cmake --build . --target install

clean:
	rm -rf bin

.PHONY: build install clean