// Arbitrary (not necessarily bipartite) graphs with one-vertex chain deletion.
// Symmetric reversed-transposed half-word meet-in-the-middle certificate.
#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using U=uint64_t;using W=__uint128_t;
constexpr U P=2305843009213693921ULL,X=1461179484001767453ULL;
U add(U a,U b){U c=a+b;return c>=P?c-P:c;}
U neg(U a){return a?P-a:0;}
U mul(U a,U b){return W(a)*b%P;}
U powmod(U a,U b){U r=1;while(b){if(b&1)r=mul(r,a);a=mul(a,a);b>>=1;}return r;}
U Y,inv;std::vector<U> yi;
struct Set{
 std::vector<U> data;size_t mask;
 static U hash(U x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}
 explicit Set(size_t k){size_t n=1;while(n<2*k+1)n*=2;data.assign(n,UINT64_MAX);mask=n-1;}
 void put(U x){size_t i=hash(x)&mask;while(data[i]!=UINT64_MAX&&data[i]!=x)i=(i+1)&mask;data[i]=x;}
 bool has(U x)const{size_t i=hash(x)&mask;while(data[i]!=UINT64_MAX){if(data[i]==x)return true;i=(i+1)&mask;}return false;}
};
template<class T> void uniq(std::vector<T>&v){std::sort(v.begin(),v.end());v.erase(std::unique(v.begin(),v.end()),v.end());}
struct Scalar{
 std::vector<U> v;std::vector<uint32_t> up,col;uint32_t initial;int bits;U mask,vmask;
 explicit Scalar(int L){v={neg(1)};for(int l=1;l<=L;l++){std::vector<U>w;w.reserve(v.size()*2);for(U a:v){w.push_back(mul(add(a,neg(X)),inv));w.push_back(mul(Y,a));}uniq(w);v.swap(w);}bits=1;while((1ULL<<bits)<v.size())++bits;assert(2*bits<64&&(U(L)<<(2*bits))>>(2*bits)==U(L));mask=(1ULL<<bits)-1;vmask=(1ULL<<(2*bits))-1;initial=id(neg(1));for(U a:v){up.push_back(id(mul(add(a,neg(X)),inv)));col.push_back(id(mul(Y,a)));}}
 uint32_t id(U a)const{auto p=std::lower_bound(v.begin(),v.end(),a);return p!=v.end()&&*p==a?uint32_t(p-v.begin()):UINT32_MAX;}
};
// All words over R0,R1,C0,C1, compressed by their two normalized scalars
// and the number r of R1 letters. R1/C1 are omitted in the second projection.
std::vector<U> states(int L,const Scalar&s){U init=U(s.initial)|(U(s.initial)<<s.bits);std::vector<U>v{init};U step=1ULL<<(2*s.bits),mask=s.mask;
 for(int l=1;l<=L;l++){std::vector<U>w;w.reserve(v.size()*4);for(U a:v){U i=a&mask,j=(a>>s.bits)&mask,rest=a&~s.vmask;
   U ui=s.up[i],uj=s.up[j],ci=s.col[i],cj=s.col[j];assert(ui!=UINT32_MAX&&uj!=UINT32_MAX&&ci!=UINT32_MAX&&cj!=UINT32_MAX);
   w.push_back(rest|ui|(uj<<s.bits));w.push_back((rest+step)|ui|(j<<s.bits));w.push_back(rest|ci|(cj<<s.bits));w.push_back(rest|ci|(j<<s.bits));}
  uniq(w);std::vector<U>(w.begin(),w.end()).swap(v);std::cerr<<"prefix "<<l<<" states "<<v.size()<<std::endl;}
 return v;
}
std::vector<std::pair<size_t,size_t>> ranges(const std::vector<U>&v,int L,const Scalar&s){std::vector<std::pair<size_t,size_t>>r(L+1);size_t i=0;for(int k=0;k<=L;k++){size_t j=i;while(j<v.size()&&(v[j]>>(2*s.bits))==U(k))++j;r[k]={i,j};i=j;}assert(i==v.size());return r;}
int main(int argc,char**argv){
 if(argc!=2&&argc!=4){std::cerr<<"usage: checker odd-N [lo hi] (total deleted-count range)\n";return 2;}int N=atoi(argv[1]);assert(N>=1&&N%2==1&&N<=61);
 U X2=mul(X,X);assert(add(add(mul(X2,X2),mul(3,X2)),1)==0);Y=add(1,X);inv=powmod(Y,P-2);assert(mul(Y,inv)==1);yi.assign(N+1,1);for(int i=1;i<=N;i++)yi[i]=mul(yi[i-1],inv);
 int L=(N-1)/2,lo=argc==4?atoi(argv[2]):0,hi=argc==4?atoi(argv[3]):2*L+1;assert(0<=lo&&lo<=hi&&hi<=2*L+1);
 auto start=std::chrono::steady_clock::now();Scalar s(L);auto v=states(L,s);auto g=ranges(v,L,s);std::cout<<"N="<<N<<" halves="<<L<<","<<L<<" scalar_states="<<s.v.size()<<" half_states="<<v.size()<<" totals="<<lo<<":"<<hi<<"/"<<2*L+1<<std::endl;
 U queries=0,insertions=0,hits=0,pairs=0;
 for(int c=lo;c<hi;c++){U k=mul(X,yi[c]),target=neg(add(1,k));std::vector<U>t;for(U a:s.v)t.push_back(mul(k,a));auto key=[&](U p){return add(s.v[p&s.mask],t[(p>>s.bits)&s.mask]);};
  for(int r=std::max(0,c-L);r<=c-r;r++){int d=c-r;assert(d<=L);auto a=g[r],b=g[d];if(a.second-a.first>b.second-b.first)std::swap(a,b);Set tab(a.second-a.first);for(size_t i=a.first;i<a.second;i++){tab.put(key(v[i]));++insertions;}for(size_t i=b.first;i<b.second;i++){++queries;U q=add(target,neg(key(v[i])));if(tab.has(q)){++hits;if(hits<=20)std::cout<<"hit r="<<r<<" d="<<d<<" state="<<v[i]<<" key="<<q<<std::endl;}}++pairs;}
  std::cerr<<"total="<<c<<" pairs="<<pairs<<" queries="<<queries<<" hits="<<hits<<std::endl;
 }
 auto sec=std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count();std::cout<<"pairs="<<pairs<<" insertions="<<insertions<<" queries="<<queries<<" modular_hits="<<hits<<" seconds="<<sec<<std::endl;return hits?1:0;
}
