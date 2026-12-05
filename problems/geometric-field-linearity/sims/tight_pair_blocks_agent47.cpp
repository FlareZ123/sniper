// Agent 47: exact integer rank-bound proof for scattered binary supports.
// g++ -O3 -std=c++17 tight_rank_scattered_agent47.cpp -o tight_rank_scattered
// ./tight_rank_scattered 3 4 13   (F8 rank four, ambient row-space dimension 10)
// No numerical optimization, randomization, or external dependencies.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
using U=uint32_t;using I=int64_t;
U bit(int i){return U(1)<<i;}
int pc(U x){return __builtin_popcount(x);}
int len(U x){return x?32-__builtin_clz(x):0;}
U norm(U x){return x?x>>__builtin_ctz(x):0;}
struct Q{U a,b,c,d;};
// r(A)+r(B)>=r(A intersection B)+r(A union B).
struct Model{
 int k,L,a; U T,F; vector<int>lo,hi; vector<Q>ineq;
 bool changed=false,bad=false; I steps=0;
 int profile(int h)const{return min(k,h+min(h,a));}
 Model(int k0,int L0,int a0,U T0,U F0):k(k0),L(L0),a(a0),T(T0),F(F0),lo(bit(L)),hi(bit(L),k){
  // Translation-normalized subsets of a finite interval. All rank bounds are integers.
  for(U S=0;S<bit(L);S++)if(norm(S)==S){
   int n=pc(S),h=len(S);hi[S]=min(2*n,k);lo[S]=h<=k?n:0;
   // Span of an interval, less at most two per missing row-space.
   for(int u=0;u<h;u++)for(int v=u+1;v<=h;v++){
    int p=pc(S&(bit(v)-bit(u))),z=v-u;
    lo[S]=max(lo[S],profile(z)-2*(z-p));if(z<=k)lo[S]=max(lo[S],p);
   }
   if(h==n){lo[S]=max(lo[S],profile(h));hi[S]=min(hi[S],profile(h));}
   if(n==2&&(F&bit(h-1)))lo[S]=max(lo[S],4);
   // Any tight set is disjoint from T or contains T.
   for(int sh=0;sh+len(S)<=len(T);sh++){U R=S<<sh;if((R&T)!=0&&(R&T)!=T)lo[S]=max(lo[S],n+1);}
   if(S==T){lo[S]=max(lo[S],pc(T));hi[S]=min(hi[S],pc(T));}
   if(lo[S]>hi[S])bad=true;
  }
  if(bad)return;
  // Elementary submodularity, and general submodularity against every translated T.
  for(U S=0;S<bit(L);S++)for(int i=0;i<L;i++)if(!(S&bit(i)))
   for(int j=i+1;j<L;j++)if(!(S&bit(j)))
    ineq.push_back({norm(S|bit(i)),norm(S|bit(j)),norm(S),norm(S|bit(i)|bit(j))});
  for(int sh=0;sh+len(T)<=L;sh++){
   U R=T<<sh;for(U S=0;S<bit(L);S++)ineq.push_back({norm(S),T,norm(S&R),norm(S|R)});
  }
 }
 void lower(U s,int v){if(v>lo[s]){lo[s]=v;changed=true;steps++;if(v>hi[s])bad=true;}}
 void upper(U s,int v){if(v<hi[s]){hi[s]=v;changed=true;steps++;if(v<lo[s])bad=true;}}
 bool solve(){ // true means not excluded, NOT a realizability claim.
  if(bad)return false;
  for(int round=0;round<1000;round++){
   changed=false;
   for(U S=0;S<bit(L);S++)if(norm(S)==S)for(int i=0;i<L;i++)if(!(S&bit(i))){
    U R=norm(S|bit(i));lower(R,lo[S]);upper(S,hi[R]);upper(R,hi[S]+2);lower(S,lo[R]-2);
    if(bad)return false;
   }
   for(auto q:ineq){
    lower(q.a,lo[q.c]+lo[q.d]-hi[q.b]);lower(q.b,lo[q.c]+lo[q.d]-hi[q.a]);
    upper(q.c,hi[q.a]+hi[q.b]-lo[q.d]);upper(q.d,hi[q.a]+hi[q.b]-lo[q.c]);
    if(bad)return false;
   }
   if(!changed)return true;
  }
  cerr<<"round cap (not an exclusion)\n";return true;
 }
};
// A residual pair block with gap g forces an F_(2^g) subline, unless
// its higher index is below the maximum point weight. The companion
// proof excludes such sublines when m <= g/gcd(d,g).
#include <numeric>
int main(int argc,char**argv){
 if(argc!=4){cerr<<"usage: tight_pair_blocks d m interval_length\n";return 2;}
 int d=atoi(argv[1]),m=atoi(argv[2]),L=atoi(argv[3]),b=d*(m-1),k=b+1;
 assert(d>=2&&m>=3&&L>=k&&L<=19);
 U F=bit(d+1)-2,allowed=0;for(int j=0;j<=b;j+=d)allowed|=bit(j);
 int groups=0,models=0,rank_open=0,pair_closed=0,open=0;I steps=0;
 for(U mask=0;mask<bit(b-d-1);mask++){
  U T=bit(0)|bit(d)|bit(b);for(int j=d+1;j<b;j++)if(mask&bit(j-d-1))T|=bit(j);
  if((T&~allowed)==0)continue;
  groups++;
  for(int a=2;a<=k/2;a++){
   Model M(k,L,a,T,F);bool ok=M.solve();steps+=M.steps;models++;
   if(!ok)continue;rank_open++;
   bool closed=false;
   for(int i=1;i<=b;i++)if(!(T&bit(i)))
    for(int j=i+1;j<=b;j++)if(!(T&bit(j))){
     int g=j-i;
     if(j<b-d || m>g/std::gcd(d,g))continue;
     U R=T|bit(i)|bit(j);
     if(M.hi[R]<=pc(T)+2){
      cout<<"PAIR T="<<T<<" a="<<a<<" i="<<i<<" j="<<j<<" rank="<<M.lo[R]<<","<<M.hi[R]<<"\n";
      closed=true;
     }
    }
   if(closed)pair_closed++;
   else{open++;cout<<"OPEN T="<<T<<" a="<<a<<"\n";}
  }
 }
 cout<<"DONE groups="<<groups<<" models="<<models<<" rank_OPEN="<<rank_open
     <<" pair_closed="<<pair_closed<<" OPEN="<<open<<" steps="<<steps<<"\n";
 return open?1:0;
}
