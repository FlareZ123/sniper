#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <chrono>
#include <immintrin.h>
#include <omp.h>
#include <functional>
using Poly=std::array<uint16_t,16>;
struct Part{Poly c,rev;uint32_t pack;};
std::vector<std::vector<int>> affreps(int n){
 std::vector<char> seen(1<<17);std::vector<std::vector<int>> reps;
 for(int m=0;m<1<<17;m++)if(__builtin_popcount((unsigned)m)==n&&!seen[m]){
  std::vector<int>a;for(int x=0;x<17;x++)if(m>>x&1)a.push_back(x);reps.push_back(a);
  for(int s=1;s<17;s++)for(int t=0;t<17;t++){int b=0;for(int x:a)b|=1<<((s*x+t)%17);seen[b]=1;}
 }return reps;
}
Poly factors[17][14];
Poly mul(const Poly&a,const Poly&b){Poly c{};for(int j=0;j<16;j++){int x=0;for(int k=0;k<=j;k++)x+=a[k]*b[j-k];c[j]=x%17;}return c;}
int dot(const Poly&a,const Poly&b,int j){int x=0;for(int k=0;k<=j;k++)x+=a[k]*b[j-k];return x%17;}
int dotrev(const Poly&a,const Poly&b){
 auto v=_mm256_madd_epi16(_mm256_loadu_si256((const __m256i*)a.data()),_mm256_loadu_si256((const __m256i*)b.data()));
 auto x=_mm_add_epi32(_mm256_castsi256_si128(v),_mm256_extracti128_si256(v,1));
 x=_mm_hadd_epi32(x,x);x=_mm_hadd_epi32(x,x);return _mm_cvtsi128_si32(x)%17;
}
std::vector<std::vector<Part>> gen(const std::vector<int>&A,int lo,int hi,int B,int j0){
 std::vector<std::vector<Part>> g(B+1);
 std::function<void(int,int,Poly,uint32_t)> rec=[&](int i,int s,Poly c,uint32_t pack){
  if(i==hi){Poly rev{};for(int j=0;j<=j0;j++)rev[j]=c[j0-j];g[s].push_back({c,rev,pack});return;}
  for(int d=0;d<=12&&s+d<=B;d++)rec(i+1,s+d,mul(c,factors[A[i]][13-d]),pack|(uint32_t(d)<<(4*(i-lo))));
 };Poly one{};one[0]=1;rec(lo,0,one,0);return g;
}
bool periodic(const std::vector<int>&A,const std::vector<int>&n,int M){
 std::vector<int> c(M+1);c[0]=1;int deg=0;
 for(int i=0;i<(int)A.size();i++)for(int k=0;k<n[i];k++){
  int a=A[i];for(int j=deg+1;j>0;j--)c[j]=(c[j]+(17-a)*c[j-1])%17;deg++;
 }
 if(deg!=M)abort();
 for(int j=0;j<=M;j++)if((M-j)%17>=14&&c[j])return false;
 return true;
}
int main(int argc,char**argv){
 int e=atoi(argv[1]),r=17-e,M=221-16*e,B=3*e,j0=e+1;
 for(int a=0;a<17;a++){factors[a][0][0]=1;for(int n=1;n<=13;n++){auto p=factors[a][n-1];for(int j=1;j<16;j++)p[j]=(p[j]+(17-a)*factors[a][n-1][j-1])%17;factors[a][n]=p;}}
 auto As=affreps(r);int lo=argc>2?atoi(argv[2]):0,hi=argc>3?atoi(argv[3]):As.size();hi=std::min(hi,(int)As.size());
 uint64_t cases=0,first=0,top=0,full=0;auto start=std::chrono::steady_clock::now();
 #pragma omp parallel for reduction(+:cases,first,top,full) schedule(dynamic,1)
 for(int i=lo;i<hi;i++){
  auto&A=As[i];int h=r/2;auto L=gen(A,0,h,B,j0),R=gen(A,h,r,B,j0);
  for(int s=0;s<=B;s++)for(auto&a:L[s]){auto&rr=R[B-s];cases+=rr.size();for(auto&b:rr){
    if(dotrev(a.c,b.rev))continue;first++;
    bool ok=true;for(int j=j0+1;j<16;j++)if(dot(a.c,b.c,j)){ok=false;break;}if(!ok)continue;top++;
    std::vector<int>n;for(int j=0;j<h;j++)n.push_back(13-(a.pack>>(4*j)&15));for(int j=0;j<r-h;j++)n.push_back(13-(b.pack>>(4*j)&15));
    if(periodic(A,n,M)){full++;
     #pragma omp critical
     {printf("WITNESS e=%d A=",e);for(int x:A)printf("%d,",x);printf(" n=");for(int x:n)printf("%d,",x);printf("\n");fflush(stdout);}
    }
  }}
 }
 printf("e=%d r=%d orbits=%zu range=%d,%d cases=%llu first=%llu top=%llu periodic=%llu sec=%.3f\n",e,r,As.size(),lo,hi,(unsigned long long)cases,(unsigned long long)first,(unsigned long long)top,(unsigned long long)full,std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count());
}
