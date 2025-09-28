#include <stdio.h>
#include <stdlib.h>
#include <time.h>

float train[][2] = {
  {0, 0},
  {1, 1},
  {2, 4},
  {3, 9},
  {4, 16},
  {5, 25},
  {6, 36},
  {7, 49},
  {8, 64},
  {9, 81},
  {10, 100},
  {11, 121},
  {12, 144},
  {13, 169},
  {14, 196},
  {15, 225},
  {16, 256},
  {17, 289},
  {18, 324},
  {19, 361},
  {20, 400},
};
#define train_count sizeof(train)/sizeof(train[0])

float rand_float(void)
{
  return (float)rand() / (float)RAND_MAX; 
}

// x1, x2, x3, ..., b
// w1, w2, w3, ...
// y = x1*w1 + x2*w2 + x3*w3 + ... + b

float cost(float w, float b)
{
  float result = 0.f; 
  for (size_t i = 0; i < train_count; ++i)
    {
      float x = train[i][0];
      float y = x*x*w + b;
      float d = y - train[i][1]; 
      result += d*d;
    }
  result /= train_count;
  return result; 
}

int main()
{
  srand(time(0));
  float w = rand_float()*10.f;
  float b = rand_float()*5.f;
  
  float eps = 1e-3;
  float rate = 1e-3; 
  
  printf("%f\n", cost(w,b));
  for (size_t i = 0; i < 500; ++i)
    {
      float c = cost(w, b);
      float dw = (cost(w+eps, b) - c)/eps;
      float db = (cost(w, b+eps) - c)/eps;
      w -= rate*dw;
      b -= rate*db; 
      printf("cost = %f, w = %f, b = %f\n", cost(w, b), w, b);
    }
  
  printf("------------------------------------\n");
  printf("w = %f, b = %f\n", w, b); 
  
  return 0;
}
