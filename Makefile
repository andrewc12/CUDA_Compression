# Compiler and flags
NVCC = nvcc
CFLAGS = -g
CUDA_ARCH = -arch=sm_50
LIBS = -lcudart -lpthread
LIB_PATHS = -L/usr/local/cuda/lib64/

main: main.c culzss gpu_compress deculzss gpu_decompress decompression
	$(NVCC) $(CFLAGS) $(LIB_PATHS) $(LIBS) -o main main.c culzss.o gpu_compress.o deculzss.o gpu_decompress.o decompression.o

decompression: decompression.c decompression.h
	$(NVCC) $(CFLAGS) -c -o decompression.o decompression.c
	
culzss: culzss.c culzss.h 
	$(NVCC) $(CFLAGS) -c -o culzss.o culzss.c 

gpu_compress: gpu_compress.cu gpu_compress.h
	$(NVCC) -O3 $(CFLAGS) -c $(CUDA_ARCH) -o gpu_compress.o gpu_compress.cu       

deculzss: deculzss.c deculzss.h 
	$(NVCC) $(CFLAGS) -c -o deculzss.o deculzss.c

gpu_decompress: gpu_decompress.cu gpu_decompress.h
	$(NVCC) -c $(CFLAGS) $(CUDA_ARCH) -o gpu_decompress.o gpu_decompress.cu      
	
clean:
	rm -f *.o main

.PHONY: clean