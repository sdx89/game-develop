#include <meshoptimizer.h>
#include <Recast.h>
#include <FastNoise/FastNoise.h>
#include <cstdio>
int main() {
 unsigned int idx[]={0,1,2}, out[3];
 meshopt_optimizeVertexCache(out,idx,3,3);
 rcHeightfield* f=rcAllocHeightfield(); if(!f)return 1; rcFreeHeightField(f);
 auto gen=FastNoise::New<FastNoise::Simplex>(); float value=gen->GenSingle2D(1,2,42);
 printf("native link OK %u %f\n",out[0],value);
}
