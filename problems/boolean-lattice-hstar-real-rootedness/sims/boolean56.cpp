#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <unordered_map>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using U=uint64_t;
using Big=boost::multiprecision::cpp_int;
constexpr uint32_t NONE=UINT32_MAX;
struct Hash {
 vector<U> keys; vector<uint32_t> vals; U mask;
 Hash(int n):keys(U(1)<<n),vals(U(1)<<n,NONE),mask((U(1)<<n)-1){}
 static U mix(U x) { x^=x>>30; x*=0xbf58476d1ce4e5b9ULL; x^=x>>27; x*=0x94d049bb133111ebULL; return x^(x>>31); }
 uint32_t get(U x) const { U j=mix(x)&mask; while(vals[j]!=NONE && keys[j]!=x) j=(j+1)&mask; return vals[j]; }
 bool put(U x,uint32_t v) { U j=mix(x)&mask;while(vals[j]!=NONE&&keys[j]!=x)j=(j+1)&mask;if(vals[j]!=NONE){assert(vals[j]==v);return false;}keys[j]=x;vals[j]=v;return true;}
};
vector<U> ideals(int n){
 if(n==0)return {0,1};
 auto v=ideals(n-1);vector<U>w;int shift=1<<(n-1);
 for(U x:v)for(U y:v)if((x&y)==y)w.push_back(x|(y<<shift));
 return w;
}
struct Perm{array<array<U,256>,8> tab{};};
vector<Perm> perms(int n){
 vector<int> p(n);iota(p.begin(),p.end(),0);vector<Perm> v;int d=1<<n,bytes=(d+7)/8;
 do {Perm t;array<int,64> m{};for(int s=0;s<d;s++)for(int i=0;i<n;i++)if(s>>i&1)m[s]|=1<<p[i];
  for(int j=0;j<bytes;j++)for(int b=1;b<256;b++){int x=__builtin_ctz(b);t.tab[j][b]=t.tab[j][b&(b-1)]|((8*j+x<d)?(U(1)<<m[8*j+x]):0);}
  v.push_back(t);
 }while(next_permutation(p.begin(),p.end()));return v;
}
U act(U x,const Perm&t,int bytes){U y=0;for(int j=0;j<bytes;j++){y|=t.tab[j][x&255];x>>=8;}return y;}
struct Edge{uint32_t j,w;};
struct Layer{vector<uint32_t>start;vector<Edge>e;};
int main(int argc,char**argv){
 int n=argc>1?atoi(argv[1]):6;assert(n>=1&&n<=6);int d=1<<n,bytes=(d+7)/8;
 int steps=argc>2?atoi(argv[2]):d+1;
 auto v=ideals(n-1);auto ps=perms(n);Hash H(n==6?24:n==5?15:10);vector<U> reps;vector<uint32_t> sizes;
 U count=0;
 for(U x:v)for(U y:v)if((x&y)==y){U I=x|(y<<(d/2));if(H.get(I)!=NONE)continue;uint32_t k=reps.size(),s=0;reps.push_back(I);for(auto&t:ps)s+=H.put(act(I,t,bytes),k);sizes.push_back(s);count+=s;}
 cerr<<"n="<<n<<" ideals="<<count<<" orbits="<<reps.size()<<"\n";
 const U expected[]={2,3,6,20,168,7581,7828354};assert(count==expected[n]);
 vector<U> rank(n+1);array<U,64> cover{};for(int x=0;x<d;x++){rank[__builtin_popcount(x)]|=U(1)<<x;for(int i=0;i<n;i++)if(!(x>>i&1))cover[x]|=U(1)<<(x|(1<<i));}
 vector<Layer>L(n+1);vector<uint32_t> hist(reps.size());vector<uint32_t> touched;
 for(int r=0;r<=n;r++){
  auto&l=L[r];l.start.push_back(0);U subcount=0;
  for(U I:reps){U m=0;for(U a=I&rank[r];a;a&=a-1){int x=__builtin_ctzll(a);if(!(I&cover[x]))m|=U(1)<<x;}
   for(U S=m;;S=(S-1)&m){uint32_t j=H.get(I^S);assert(j!=NONE);if(hist[j]++==0)touched.push_back(j);++subcount;if(!S)break;}
   for(uint32_t j:touched){l.e.push_back({j,hist[j]});hist[j]=0;}touched.clear();l.start.push_back(l.e.size());
  }
  cerr<<"rank="<<r<<" subsets="<<subcount<<" compressed="<<l.e.size()<<"\n";
 }
 auto full=H.get(d==64?~U(0):(U(1)<<d)-1),empty=H.get(0);assert(full!=NONE&&empty!=NONE);
 vector<Big> a(reps.size()),b(reps.size());a[empty]=1;
 for(int t=1;t<=steps;t++){
  for(auto&l:L){
   #pragma omp parallel for schedule(dynamic,64)
   for(int i=0;i<(int)reps.size();i++){Big x=0;for(uint32_t j=l.start[i];j<l.start[i+1];j++){auto e=l.e[j];if(e.w==1)x+=a[e.j];else x+=a[e.j]*e.w;}b[i]=move(x);}
   a.swap(b);
  }
  cout<<t<<" "<<a[full]<<"\n"<<flush;
  cerr<<"m="<<t<<" complete\n";
 }
}
