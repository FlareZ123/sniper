// g++ -std=c++17 -O3 code_root_diag.cpp -o code_root_diag && ./code_root_diag
#include <array>
#include <cassert>
#include <cmath>
#include <complex>
#include <cstdint>
#include <iomanip>
#include <iostream>
#include <random>
#include <vector>
using U=uint64_t;
using C=std::complex<double>;
struct Result { int nullity; C a0,a1,a2; bool central, multiple; };
Result evaluate(int k,const std::vector<U>& a) {
  const int n=2*k;
  std::vector<U> g(k),b(k);
  for(int j=0;j<k;j++)g[j]=(U(1)<<j)|(a[j]<<k);
  for(int j=0;j<k;j++)for(int l=0;l<k;l++)
    if(__builtin_parityll(g[j]&g[l]))b[j]|=U(1)<<l;
  int rank=0;
  for(int j=0;j<k;j++){
    int l=rank;while(l<k && !(b[l]>>j&1))++l;
    if(l==k)continue;
    std::swap(b[l],b[rank]);
    for(int h=rank+1;h<k;h++)if(b[h]>>j&1)b[h]^=b[rank];
    ++rank;
  }
  std::array<int64_t,65> count{};
  U word=0;count[0]++;
  for(U i=1;i<(U(1)<<k);i++){
    word^=g[__builtin_ctzll(i)];
    count[__builtin_popcountll(word)]++;
  }
  int64_t ar[3]={},ai[3]={};
  for(int w=0;w<=n;w++){
    int64_t s=n-2*w;
    int64_t f[3]={1,s,(s*s-n)/2};
    for(int j=0;j<3;j++){
      int64_t v=f[j]*count[w];
      if(w%4==0)ar[j]+=v;
      if(w%4==1)ai[j]+=v;
      if(w%4==2)ar[j]-=v;
      if(w%4==3)ai[j]-=v;
    }
  }
  bool zero=ar[0]==0&&ai[0]==0;
  int d=k-rank;
  assert(ar[0]*ar[0]+ai[0]*ai[0] == (zero?0:(int64_t(1)<<(k+d))));
  double norm=std::exp2(-0.5*k);
  C v0=C(ar[0],ai[0])*norm, v1=C(ar[1],ai[1])*norm/std::sqrt(n), v2=C(ar[2],ai[2])*norm/double(n);
  C rot=zero?C(1,0):std::conj(v0)/std::abs(v0);
  return {d,rot*v0,rot*v1,rot*v2,zero,zero&&ar[1]==0&&ai[1]==0};
}
void run(int k,int samples,bool exhaustive,std::mt19937_64& rng) {
  uint64_t z=0,m=0; std::array<uint64_t,65>d{}; std::array<uint64_t,65>nz{};
  C s1=0,s2=0,s12=0,p1=0,p2=0; double v1=0,v2=0;
  for(int it=0;it<samples;it++){
    std::vector<U>a(k); U mask=(U(1)<<k)-1;
    for(int j=0;j<k;j++)a[j]=exhaustive?(U(it)>>(k*j)&mask):(rng()&mask);
    auto t=evaluate(k,a);z+=t.central;m+=t.multiple;d[t.nullity]++;nz[t.nullity]+=!t.central;
    s1+=t.a1;s2+=t.a2;v1+=std::norm(t.a1);v2+=std::norm(t.a2);s12+=t.a1*std::conj(t.a2);p1+=t.a1*t.a1;p2+=t.a2*t.a2;
  }
  std::cout<<"k="<<k<<" samples="<<samples<<(exhaustive?" exhaustive":" seeded")<<" central="<<z<<" multiple="<<m<<" central_fraction="<<double(z)/samples<<"\n";
  std::cout<<"  d:total:nonzero";for(int j=0;j<=k;j++)if(d[j])std::cout<<" "<<j<<":"<<d[j]<<":"<<nz[j];std::cout<<"\n";
  std::cout<<"  E c1="<<s1/double(samples)<<" E c2="<<s2/double(samples)<<" E|c1|^2="<<v1/samples<<" E|c2|^2="<<v2/samples<<" E c1conj(c2)="<<s12/double(samples)<<" E c1^2="<<p1/double(samples)<<" E c2^2="<<p2/double(samples)<<"\n";
}
int main(){
  std::mt19937_64 rng(2026120345ULL);
  std::cout<<std::fixed<<std::setprecision(6);
  for(int k=1;k<=4;k++)run(k,1<<(k*k),true,rng);
  run(8,4096,false,rng);run(12,2048,false,rng);run(16,768,false,rng);run(20,256,false,rng);run(24,16,false,rng);
  std::cout<<"All exact Gauss magnitude identities passed.\n";
}
