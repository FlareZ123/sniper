// Floating discovery only: deterministic row-parallel sparse PDHG steps.
#include <algorithm>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <omp.h>
extern "C" void pdhg_steps32(int n,int v,int steps,int threads,
 const int32_t* rp,const int32_t* ci,const double* av,
 const int32_t* cp,const int32_t* ri,const double* at,
 const double* tau,const double* sig,const double* obj,const double* hi,
 double eta,double* z,double* w,double* zb,double* az,double* aw){
 assert(n>0&&v>0&&steps>0&&threads>0&&eta>0);
 #pragma omp parallel num_threads(threads)
 {
  for(int s=0;s<steps;s++){
   #pragma omp for schedule(static,256)
   for(int i=0;i<n;i++){
    double t=0;for(int j=rp[i];j<rp[i+1];j++)t+=av[j]*zb[ci[j]];
    double q=std::max(0.,w[i]+eta*sig[i]*t);w[i]=q;aw[i]+=q;
   }
   #pragma omp for schedule(static,256)
   for(int i=0;i<v;i++){
    double t=obj[i];for(int j=cp[i];j<cp[i+1];j++)t+=at[j]*w[ri[j]];
    double old=z[i],q=std::min(hi[i],std::max(0.,old-tau[i]/eta*t));z[i]=q;zb[i]=2*q-old;az[i]+=q;
   }
  }
 }
}
