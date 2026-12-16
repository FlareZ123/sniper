// Exact modular meet-in-the-middle certificate for one-exception Ferrers graphs.
// A zero modular hit count excludes divisibility by the golden quartic.
#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <utility>
#include <vector>
using U=uint64_t;using W=__uint128_t;using Pair=std::pair<U,U>;
constexpr U P=2305843009213693921ULL,X=1461179484001767453ULL;
U add(U a,U b){U c=a+b;return c>=P?c-P:c;}
U neg(U a){return a?P-a:0;}
U mul(U a,U b){return W(a)*b%P;}
U powmod(U a,U b){U r=1;while(b){if(b&1)r=mul(r,a);a=mul(a,a);b>>=1;}return r;}
U Y,X2,inv;std::vector<U> yp;
struct Set{
 std::vector<U> data;size_t mask;
 static U hash(U x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}
 explicit Set(const std::vector<U>& v){size_t n=1;while(n<2*v.size()+1)n*=2;data.assign(n,UINT64_MAX);mask=n-1;for(U x:v){size_t i=hash(x)&mask;while(data[i]!=UINT64_MAX&&data[i]!=x)i=(i+1)&mask;data[i]=x;}}
 bool has(U x)const{size_t i=hash(x)&mask;while(data[i]!=UINT64_MAX){if(data[i]==x)return true;i=(i+1)&mask;}return false;}
};
template<class T> void uniq(std::vector<T>&v){std::sort(v.begin(),v.end());v.erase(std::unique(v.begin(),v.end()),v.end());}
// All normalized prefix states, regardless of counts. This merges identical
// pairs across different count groups, which is safe since the suffix formula
// depends only on the normalized pair.
std::vector<Pair> prefix(int L){std::vector<Pair> v={{neg(1),neg(X)}};
 for(int l=1;l<=L;l++){std::vector<Pair>w;w.reserve(v.size()*3);
  for(auto [a,b]:v){w.emplace_back(mul(add(a,neg(X)),inv),mul(add(b,neg(X2)),inv));w.emplace_back(mul(Y,a),mul(Y,b));w.emplace_back(mul(Y,a),b);}
  uniq(w);std::vector<Pair>(w.begin(),w.end()).swap(v);std::cerr<<"prefix "<<l<<" states "<<v.size()<<std::endl;
 }return v;}
// Enumerate canonical suffix words with exact prescribed counts; S precedes
// D inside each uninterrupted column block. A=x*A_word, B=x^2*B_word.
void suffix(int u,int s,int d,int used,int last,U A,U B,std::vector<U>&v,U&raw){
 if(!u&&!s&&!d){v.push_back(add(A,B));++raw;return;}
 if(u)suffix(u-1,s,d,used+1,0,add(A,mul(X,yp[used])),add(B,mul(X2,yp[used])),v,raw);
 if(s&&last!=2)suffix(u,s-1,d,used,1,mul(Y,A),mul(Y,B),v,raw);
 if(d)suffix(u,s,d-1,used,2,mul(Y,A),B,v,raw);
}
int main(int argc,char**argv){
 if(argc!=2&&argc!=4){std::cerr<<"usage: checker N [lo hi] (suffix-group half-open range)\n";return 2;}int N=atoi(argv[1]);assert(N>=1&&N<=45);
 X2=mul(X,X);assert(add(add(mul(X2,X2),mul(3,X2)),1)==0);
 Y=add(1,X);inv=powmod(Y,P-2);assert(mul(Y,inv)==1);yp.assign(N+1,1);for(int i=1;i<=N;i++)yp[i]=mul(yp[i-1],Y);
 int L=(N-1)/2,R=N-1-L,ng=(R+1)*(R+2)/2,lo=argc==4?atoi(argv[2]):0,hi=argc==4?atoi(argv[3]):ng;assert(0<=lo&&lo<=hi&&hi<=ng);
 auto start=std::chrono::steady_clock::now();auto v=prefix(L);
 std::cout<<"N="<<N<<" halves="<<L<<","<<R<<" prefix_states="<<v.size()<<" groups="<<lo<<":"<<hi<<"/"<<ng<<std::endl;
 U queries=0,hits=0,raw=0,unique=0;int gi=0;
 for(int u=0;u<=R;u++)for(int s=0;s<=R-u;s++,gi++){if(gi<lo||gi>=hi)continue;int d=R-u-s;std::vector<U>w;U nraw=0;suffix(u,s,d,0,0,0,0,w,nraw);raw+=nraw;uniq(w);unique+=w.size();Set tab(w);U z=yp[s+d],k=yp[s];
  for(auto [a,b]:v){U q=add(mul(z,a),mul(k,b));++queries;if(tab.has(q)){++hits;if(hits<=20)std::cout<<"hit suffix="<<u<<","<<s<<","<<d<<" prefix_key="<<a<<","<<b<<" suffix_key="<<q<<std::endl;}}
  if((gi-lo+1)%16==0)std::cerr<<"groups "<<gi+1<<"/"<<ng<<" queries="<<queries<<" hits="<<hits<<std::endl;
 }
 assert(gi==ng&&queries==v.size()*size_t(hi-lo));auto sec=std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count();std::cout<<"suffix_words="<<raw<<" suffix_unique_sum="<<unique<<" queries="<<queries<<" modular_hits="<<hits<<" seconds="<<sec<<std::endl;
 return hits?1:0;
}
