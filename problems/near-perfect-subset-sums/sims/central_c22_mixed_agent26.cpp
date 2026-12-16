// Exact mixed C2 x C11 marginal census for m=64,r=32.
// Input: one canonical unsigned C11 count vector per line.
// Compile: g++ -O3 -mavx2 -fopenmp -std=c++17 c22mixed.cpp -o c22mixed
#include <immintrin.h>
#include <array>
#include <vector>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cassert>
#include <algorithm>
#include <fstream>
#include <iostream>
#include <omp.h>
using namespace std;
constexpr int M=64,R=32,Q=11,P=8053,W=2180;
constexpr uint64_t P2=999999353,W2=247920456;
using u64=uint64_t;
using Profile=array<int,Q>;
struct alignas(32) Poly { uint16_t a[64]{}; uint16_t* v(){return a+16;} const uint16_t* v()const{return a+16;} };
struct alignas(32) Entry { uint16_t v[48]{}; u64 code=0; };
int roots[11],shoup[11];u64 roots2[11];
int mpow(int a,int b,int p){int c=1;while(b){if(b&1)c=(long long)c*a%p;a=(long long)a*a%p;b>>=1;}return c;}
bool prime(u64 p){if(p<2)return false;for(u64 d=2;d*d<=p;d++)if(p%d==0)return false;return true;}
void prep(){assert(prime(P)&&prime(P2)&&mpow(W,11,P)==1&&W!=1&&mpow(W2,11,P2)==1&&W2!=1);roots[0]=1;roots2[0]=1;for(int x=1;x<Q;x++){roots[x]=roots[x-1]*W%P;roots2[x]=roots2[x-1]*W2%P2;}for(int x=0;x<Q;x++)shoup[x]=(roots[x]*65536LL)/P;}
void mul(Poly& p,int x){
 auto w=_mm256_set1_epi16(roots[x]),s=_mm256_set1_epi16(shoup[x]),mod=_mm256_set1_epi16(P),pm1=_mm256_set1_epi16(P-1);auto v=p.v();
 for(int j=32;j>=0;j-=16){auto u=_mm256_loadu_si256((const __m256i*)(v+j-1));auto a=_mm256_load_si256((const __m256i*)(v+j));auto q=_mm256_mulhi_epu16(u,s);auto z=_mm256_sub_epi16(_mm256_mullo_epi16(u,w),_mm256_mullo_epi16(q,mod));z=_mm256_sub_epi16(z,_mm256_and_si256(_mm256_cmpgt_epi16(z,pm1),mod));z=_mm256_add_epi16(z,a);z=_mm256_sub_epi16(z,_mm256_and_si256(_mm256_cmpgt_epi16(z,pm1),mod));_mm256_store_si256((__m256i*)(v+j),z);}
}
void flip(Poly& p,int x,int degree){
 auto v=p.v();int a=roots[x],oldprev=v[0];
 for(int j=1;j<=degree;j++){int old=v[j];int z=old-(a*(oldprev+v[j-1]))%P;if(z<0)z+=P;v[j]=z;oldprev=old;}
}
int dot(const Entry&a,const Entry&b){auto s=_mm256_setzero_si256();for(int j=0;j<48;j+=16)s=_mm256_add_epi32(s,_mm256_madd_epi16(_mm256_load_si256((const __m256i*)(a.v+j)),_mm256_load_si256((const __m256i*)(b.v+j))));auto t=_mm_add_epi32(_mm256_castsi256_si128(s),_mm256_extracti128_si256(s,1));t=_mm_hadd_epi32(t,t);t=_mm_hadd_epi32(t,t);return _mm_cvtsi128_si32(t)%P;}
Profile decode(u64 code){Profile b;for(int x=0;x<Q;x++)b[x]=(code>>(4*x))&15;return b;}
bool second(const Profile&n,const Profile&b){u64 v[R+1]={1};int degree=0;for(int x=0;x<Q;x++)for(int i=0;i<n[x];i++){degree=min(R,degree+1);u64 a=i<b[x]?P2-roots2[x]:roots2[x];for(int j=degree;j>=1;j--)v[j]=(v[j]+v[j-1]*a)%P2;}return v[R]==0;}
bool exact(const Profile&n,const Profile&b){int64_t v[R+1][Q]{};v[0][0]=1;int degree=0;for(int x=0;x<Q;x++)for(int i=0;i<n[x];i++){degree=min(R,degree+1);int s=i<b[x]?-1:1;for(int j=degree;j>=1;j--)for(int y=0;y<Q;y++)v[j][(y+x)%Q]+=s*v[j-1][y];}for(int y=0;y<Q;y++)if(v[R][y]!=0)return false;return true;}
struct Job{
 Profile n,T{};vector<Entry> left[4096],right[4096];u64 leaves=0,pass1=0,pass2=0,passExact=0;vector<u64>sols;
 void makeT(){vector<int>E;for(int x=0;x<Q;x++)for(int i=5;i<n[x];i++)E.push_back(x);assert(E.size()==9);for(int mask=0;mask<512;mask++){int k=__builtin_popcount((unsigned)mask),sum=0;for(int i=0;i<9;i++)if(mask>>i&1)sum+=E[i];for(int x=0;x<Q;x++)T[x]^=1<<(((10-k)*x+sum)%Q);}}
 void rec(int x,int end,int deg,const Poly&p,int syndrome,u64 code,bool rev){
   if(x==end){Entry e;e.code=code;for(int j=0;j<=R;j++)e.v[j]=p.v()[rev?R-j:j];(rev?right:left)[syndrome].push_back(e);return;}
   Poly q=p;for(int i=0;i<n[x];i++)mul(q,x);int d=min(R,deg+n[x]);int maxb=(x==0?n[0]/2:n[x]);
   for(int b=0;b<=maxb;b++){int s=syndrome^((b*(b+1)/2&1)?T[x]:0)^((b&1)<<11);rec(x+1,end,d,q,s,code|((u64)b<<(4*x)),rev);if(b<maxb)flip(q,x,d);}
 }
 bool canonical(const Profile& b){ // n is fixed canonical, quotient affine stabilizer + global sign
  for(int a=1;a<Q;a++)for(int t=0;t<Q;t++){bool ok=true;for(int x=0;x<Q;x++)if(n[x]!=n[(a*x+t)%Q]){ok=false;break;}if(!ok)continue;Profile d;for(int x=0;x<Q;x++)d[x]=b[(a*x+t)%Q];if(d[0]<=n[0]/2&&d<b)return false;for(int x=0;x<Q;x++)d[x]=n[x]-d[x];if(d[0]<=n[0]/2&&d<b)return false;}
  return true;
 }
 void run(){makeT();Poly p;p.v()[0]=1;rec(0,5,0,p,0,0,false);rec(5,11,0,p,0,0,true);for(int s=0;s<4096;s++){const auto&L=left[s];const auto&U=right[s^(1<<11)];leaves+=(u64)L.size()*U.size();for(const auto&a:L)for(const auto&b:U)if(dot(a,b)==0){pass1++;u64 code=a.code|b.code;auto v=decode(code);if(second(n,v)){pass2++;if(exact(n,v)){passExact++;if(canonical(v))sols.push_back(code);}}}}}
};
int main(int argc,char**argv){assert(argc>=4);prep();ifstream in(argv[1]);vector<Profile>ns;Profile n;while(in>>n[0]){for(int x=1;x<Q;x++)in>>n[x];ns.push_back(n);}int start=atoi(argv[2]),end=min((int)ns.size(),atoi(argv[3]));
#pragma omp parallel for schedule(dynamic)
 for(int i=start;i<end;i++){auto j=new Job;j->n=ns[i];j->run();
#pragma omp critical
 {printf("job %d %llu %llu %llu %llu %zu\n",i,(unsigned long long)j->leaves,(unsigned long long)j->pass1,(unsigned long long)j->pass2,(unsigned long long)j->passExact,j->sols.size());for(auto s:j->sols){printf("profile %d %llu\n",i,(unsigned long long)s);}fflush(stdout);}delete j;}
}
