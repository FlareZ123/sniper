// Exact counterexample search for W(n,2)>2^(n-1), n=9.
// Compile: g++ -O3 -std=c++17 verify_opposite_orbits.cpp -o check
// Optional -DGROUND=7 is a positive control (prints counterexample).
#include <bits/stdc++.h>
using namespace std;
#ifndef GROUND
#define GROUND 9
#endif
constexpr int n=GROUND,N=1<<n,W=N/64;
static_assert(n>=7&&n%2==1&&n<=13);
struct Bits {
 uint64_t w[W]{};
 void set(int i){w[i>>6]|=1ull<<(i&63);}
 bool get(int i)const{return w[i>>6]>>(i&63)&1;}
 int count()const{int s=0;for(auto a:w)s+=__builtin_popcountll(a);return s;}
 bool any()const{for(auto a:w)if(a)return true;return false;}
 Bits operator|(const Bits&b)const{Bits c;for(int i=0;i<W;i++)c.w[i]=w[i]|b.w[i];return c;}
 Bits operator&(const Bits&b)const{Bits c;for(int i=0;i<W;i++)c.w[i]=w[i]&b.w[i];return c;}
 Bits operator-(const Bits&b)const{Bits c;for(int i=0;i<W;i++)c.w[i]=w[i]&~b.w[i];return c;}
 // Complement of a family: reverse the N bits, since A^c=(N-1)^A.
 Bits cp()const{
  Bits c;for(int i=0;i<W;i++){uint64_t a=w[i];
   a=((a&0x5555555555555555ull)<<1)|((a>>1)&0x5555555555555555ull);
   a=((a&0x3333333333333333ull)<<2)|((a>>2)&0x3333333333333333ull);
   a=((a&0x0f0f0f0f0f0f0f0full)<<4)|((a>>4)&0x0f0f0f0f0f0f0full);
   a=__builtin_bswap64(a);c.w[W-1-i]=a;
  }return c;
 }
};
Bits down[N],up[N],nbr[N],dnbr[N],all,layer[n+1];
int rk[N];long long nodes=0;int maxdiff=-1;
int killed(Bits b){return (b&b.cp()).count()/2;}
void dfs(Bits I,Bits U,Bits NN,int sz,int k){
 ++nodes;
 int pot=(U|U.cp()).count()/2;
 if(sz+pot<N/4+1||sz+pot-k<=0)return;
 // Every common set must be isolated in F; nonzero harmonic support
 // requires at least 2^floor(n/2) members in one middle rank.
 Bits poss=(I|U)-NN;
 if((poss&layer[n/2]).count()<(1<<(n/2))&&
    (poss&layer[n/2+1]).count()<(1<<(n/2)))return;
 if(sz>=N/4+1&&sz-k>maxdiff){
  maxdiff=sz-k;
  if(maxdiff>0){
   cerr<<"counterexample gap="<<maxdiff<<" nodes="<<nodes<<endl;
   for(int i=0;i<N;i++)if(I.get(i))cout<<i<<",";cout<<endl;exit(1);
  }
 }
 int gap=sz+pot-k;
 if(gap<=60){
  Bits used=NN&NN.cp();int got=0;
  for(int a=0;a<N/2;a++){
   int b=(N-1)^a;if(!U.get(a)&&!U.get(b))continue;
   Bits x;
   if(U.get(a)){Bits z=NN|dnbr[a];x=(z&z.cp())-used;}
   else {Bits z=NN|dnbr[b];x=(z&z.cp())-used;}
   if(U.get(a)&&U.get(b)){Bits z=NN|dnbr[b];x=x&(z&z.cp());}
   bool ok=false;
   for(int j=0;j<W/2;j++)if(x.w[j]){
    int i=__builtin_ctzll(x.w[j])+64*j;used.set(i);used.set((N-1)^i);ok=true;break;
   }
   if(ok&&++got>=gap)return;
  }
 }
 int best=-1,score=-1;Bits bestD,bestE;
 for(int j=0;j<W;j++){
  uint64_t q=U.w[j];
  while(q){
   int a=__builtin_ctzll(q)+64*j;q&=q-1;
   Bits d=down[a]&U,e=up[a]&U;
   if((d&d.cp()).any()){dfs(I,U-e,NN,sz,k);return;}
   int sc=d.count()*e.count();
   if(sc>score){best=a;score=sc;bestD=d;bestE=e;}
  }
 }
 if(best<0)return;
 Bits newNN=NN|dnbr[best];int nk=killed(newNN);
 dfs(I|bestD,U-bestD-bestD.cp(),newNN,sz+bestD.count(),nk);
 dfs(I,U-bestE,NN,sz,k);
}
int main(){
 for(int a=0;a<N;a++){
  all.set(a);rk[a]=__builtin_popcount(a);layer[rk[a]].set(a);
  for(int b=0;b<N;b++){
   if(a!=b&&((a&b)==a||(a&b)==b))nbr[a].set(b);
   if(rk[a]!=__builtin_popcount(b))continue;
   int x=a,y=b;bool le=true;
   while(x){int i=__builtin_ctz(x),j=__builtin_ctz(y);
    if(j>i){le=false;break;}x&=x-1;y&=y-1;
   }
   if(le){down[a].set(b);up[b].set(a);}
  }
 }
 for(int a=0;a<N;a++)for(int b=0;b<N;b++)if(down[a].get(b))dnbr[a]=dnbr[a]|nbr[b];
 dfs({},all,{},0,0);
 cout<<"PASS nodes="<<nodes<<" maxdiff="<<maxdiff<<endl;
}
