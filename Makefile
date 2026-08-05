CXX := clang++
CXXFLAGS := -O2 -std=c++17

TARGET := raytracer
SRC := main.cpp
OUT := image.ppm
PNG := image.png

$(TARGET): $(SRC)
	$(CXX) $(CXXFLAGS) $(SRC) -o $(TARGET)

run: $(TARGET)
	./$(TARGET) > $(OUT)

view: run
	magick $(OUT) $(PNG)
	open $(PNG)

clean:
	rm -f $(TARGET) $(OUT) $(PNG)

.PHONY: run view clean