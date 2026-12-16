// Exact C11 scalar marginal classification for m=64,r=32.
// Compile: g++ -O3 -mavx2 -fopenmp -std=c++17 central_c11_scalar_agent26.cpp -o c11scalar
#include <immintrin.h>
#include <array>
#include <vector>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cassert>
#include <algorithm>
#include <omp.h>
using namespace std;
constexpr int M=64,R=32,Q=11,P=8053,W=2180;
constexpr uint64_t P2=999999353,W2=247920456;
using u64=uint64_t;
struct alignas(32) Poly { uint16_t a[64]{}; uint16_t* v(){return a+16;} const uint16_t* v()const{return a+16;} };
struct alignas(32) Weight { uint16_t v[48]{}; };
Weight weights[6][65][65];
int roots[11],shoup[11];u64 roots2[11];
int mpow(int a,int b,int p){int c=1;while(b){if(b&1)c=(long long)c*a%p;a=(long long)a*a%p;b>>=1;}return c;}
bool prime(u64 p){if(p<2)return false;for(u64 d=2;d*d<=p;d++)if(p%d==0)return false;return true;}
void mul(Poly& p,int x){
  auto w=_mm256_set1_epi16(roots[x]),s=_mm256_set1_epi16(shoup[x]),mod=_mm256_set1_epi16(P),pm1=_mm256_set1_epi16(P-1);
  auto v=p.v();
  for(int j=32;j>=0;j-=16){
    auto u=_mm256_loadu_si256((const __m256i*)(v+j-1));
    auto a=_mm256_load_si256((const __m256i*)(v+j));
    auto q=_mm256_mulhi_epu16(u,s);
    auto z=_mm256_sub_epi16(_mm256_mullo_epi16(u,w),_mm256_mullo_epi16(q,mod));
    z=_mm256_sub_epi16(z,_mm256_and_si256(_mm256_cmpgt_epi16(z,pm1),mod));
    z=_mm256_add_epi16(z,a);
    z=_mm256_sub_epi16(z,_mm256_and_si256(_mm256_cmpgt_epi16(z,pm1),mod));
    _mm256_store_si256((__m256i*)(v+j),z);
  }
}
int dot(const Poly& a,const Weight& b){
  auto v=a.v();auto s=_mm256_setzero_si256();
  for(int j=0;j<48;j+=16)s=_mm256_add_epi32(s,_mm256_madd_epi16(_mm256_load_si256((const __m256i*)(v+j)),_mm256_load_si256((const __m256i*)(b.v+j))));
  auto t=_mm_add_epi32(_mm256_castsi256_si128(s),_mm256_extracti128_si256(s,1));
  t=_mm_hadd_epi32(t,t);t=_mm_hadd_epi32(t,t);
  return _mm_cvtsi128_si32(t)%P;
}
void prep(){
 assert(prime(P)&&prime(P2)&&mpow(W,11,P)==1&&W!=1&&mpow(W2,11,P2)==1&&W2!=1);
 roots[0]=1;roots2[0]=1;
 for(int x=1;x<Q;x++){roots[x]=roots[x-1]*W%P;roots2[x]=roots2[x-1]*W2%P2;}
 for(int x=0;x<Q;x++)shoup[x]=(roots[x]*65536LL)/P;
 for(int lo=0;lo<=5;lo++)for(int B=0;B<=64;B++)for(int a=0;a<=B;a++){
   Poly p;p.v()[0]=1;
   for(int i=0;i<a;i++)mul(p,9);for(int i=a;i<B;i++)mul(p,10);
   for(int i=0;i<lo;i++)for(int j=R;j>=11;j--)p.v()[j]=(p.v()[j]+p.v()[j-11])%P;
   for(int j=0;j<=R;j++)weights[lo][B][a].v[j]=p.v()[R-j];
 }
}
array<int,Q> canonical(array<int,Q> c){auto best=c;for(int a=1;a<Q;a++)for(int b=0;b<Q;b++){array<int,Q>d;for(int x=0;x<Q;x++)d[x]=c[(a*x+b)%Q];best=min(best,d);}return best;}
bool second(const array<int,Q>& c){
 u64 v[R+1]={1};int degree=0;
 for(int x=0;x<Q;x++)for(int i=0;i<c[x];i++){
   degree=min(R,degree+1);
   for(int j=degree;j>=1;j--)v[j]=(v[j]+v[j-1]*roots2[x])%P2;
 }
 return v[R]==0;
}
bool exact(const array<int,Q>& c){
 u64 v[R+1][Q]{};v[0][0]=1;int degree=0;
 for(int x=0;x<Q;x++)for(int i=0;i<c[x];i++){
   degree=min(R,degree+1);
   for(int j=degree;j>=1;j--)for(int y=0;y<Q;y++)v[j][(y+x)%Q]+=v[j-1][y];
 }
 constexpr u64 target=1832624140942590534ULL/11;
 for(int y=0;y<Q;y++)if(v[R][y]!=target)return false;return true;
}
struct Job{
 int lo,hi,cap;array<int,Q> c{};u64 leaves=0,pass1=0,pass2=0,passExact=0;vector<array<int,Q>> sols;
 void rec(int x,int B,const Poly& p){
  if(x==9){
    int low=max(0,B-cap),high=min(cap,B);
    leaves+=high-low+1;
    for(int a=low;a<=high;a++)if(dot(p,weights[lo][B][a])==0){
      pass1++;c[9]=a+lo;c[10]=B-a+lo;
      if(second(c)){pass2++;if(exact(c)){passExact++;auto d=canonical(c);if(find(sols.begin(),sols.end(),d)==sols.end())sols.push_back(d);}}
    }
    return;
  }
  int low=max(0,B-(10-x)*cap),high=min(cap,B);
  Poly q=p;for(int a=0;a<low;a++)mul(q,x);
  for(int a=low;a<=high;a++){c[x]=lo+a;rec(x+1,B-a,q);if(a<high)mul(q,x);}
 }
 void run(){
  cap=hi-lo;c[0]=lo;c[1]=hi;int B=M-10*lo-hi;
  if(B<0||B>9*cap)return;
  Poly p;p.v()[0]=1;for(int a=0;a<cap;a++)mul(p,1);
  rec(2,B,p);
 }
};
int main(int argc,char**argv){
 assert(argc>=4);int lo=atoi(argv[1]),h1=atoi(argv[2]),h2=atoi(argv[3]);assert(lo>=0&&lo<=5&&h1>=lo+1&&h2<=64);
 prep();
 #pragma omp parallel for schedule(dynamic)
 for(int hi=h1;hi<=h2;hi++){
  Job j;j.lo=lo;j.hi=hi;j.run();
  #pragma omp critical
  {printf("job %d %d %llu %llu %llu %llu %zu\n",lo,hi,(unsigned long long)j.leaves,(unsigned long long)j.pass1,(unsigned long long)j.pass2,(unsigned long long)j.passExact,j.sols.size());
   for(auto c:j.sols){printf("profile");for(int a:c)printf(" %d",a);puts("");}fflush(stdout);}
 }
}
