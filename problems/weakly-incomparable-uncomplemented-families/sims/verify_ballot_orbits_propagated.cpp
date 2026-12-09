#include <bits/stdc++.h>
using namespace std;
#ifndef GROUND
#define GROUND 11
#endif
#ifndef MATCH_LIMIT
#define MATCH_LIMIT 512
#endif
constexpr int n=GROUND,N=1<<n,W=N/64,h=n/2;
static_assert(n%2==1);
struct Bits{
 uint64_t w[W]{};
 void set(int i){w[i>>6]|=1ull<<(i&63);}bool get(int i)const{return w[i>>6]>>(i&63)&1;}
 int count()const{int s=0;for(auto a:w)s+=__builtin_popcountll(a);return s;}
 bool any()const{for(auto a:w)if(a)return true;return false;}
 Bits operator|(const Bits&b)const{Bits c;for(int i=0;i<W;i++)c.w[i]=w[i]|b.w[i];return c;}
 Bits operator&(const Bits&b)const{Bits c;for(int i=0;i<W;i++)c.w[i]=w[i]&b.w[i];return c;}
 Bits operator-(const Bits&b)const{Bits c;for(int i=0;i<W;i++)c.w[i]=w[i]&~b.w[i];return c;}
 Bits cp()const{Bits c;for(int i=0;i<W;i++){uint64_t a=w[i];a=((a&0x5555555555555555ull)<<1)|((a>>1)&0x5555555555555555ull);a=((a&0x3333333333333333ull)<<2)|((a>>2)&0x3333333333333333ull);a=((a&0x0f0f0f0f0f0f0f0full)<<4)|((a>>4)&0x0f0f0f0f0f0f0f0full);a=__builtin_bswap64(a);c.w[W-1-i]=a;}return c;}
};
Bits down[N],up[N],nbr[N],dnbr[N],dnbrcp[N],enbr[N],all,layer[n+1],ballotLow;
array<int,h> elem[N];
int rk[N]; long long nodes=0; int maxdiff=-1; long long kills[8]{}; int pivot; vector<Bits> traceClasses;
int killed(Bits b){return (b&b.cp()).count()/2;}
bool ballot(int a){int c=0;for(int i=0;i<n;i++){if(a>>i&1)++c;if(2*c>i+1)return false;}return true;}
void dfs(Bits I,Bits U,Bits NN,int sz,int k){
 ++nodes;
 if(nodes%1000000==0)cerr<<"nodes="<<nodes<<" k="<<k<<" sz="<<sz<<" prunes="<<kills[0]<<","<<kills[1]<<","<<kills[2]<<","<<kills[3]<<"\n";
 int pot=(U|U.cp()).count()/2;
 if(sz+pot<N/4+1||sz+pot-k<=0){++kills[0];return;}
 Bits poss=(I|U)-NN;
 if(!poss.get(pivot)||(poss&layer[h]).count()<(1<<h)){++kills[1];return;}
 for(auto& mask:traceClasses)if(!(poss&mask).any()){++kills[4];return;}
 if(sz>=N/4+1&&sz-k>maxdiff){maxdiff=sz-k;if(maxdiff>0){cerr<<"counterexample gap="<<maxdiff<<" nodes="<<nodes<<endl;for(int i=0;i<N;i++)if(I.get(i))cout<<i<<",";cout<<endl;exit(1);}}
 int gap=sz+pot-k;
 if(gap<=MATCH_LIMIT){
  Bits ncp=NN.cp();uint64_t used[W/2];for(int j=0;j<W/2;j++)used[j]=NN.w[j]&ncp.w[j];int got=0;
  for(int a=0;a<N/2;a++){
   int b=(N-1)^a;bool aa=U.get(a),bb=U.get(b);if(!aa&&!bb)continue;
   int c=aa?a:b;
   for(int j=0;j<W/2;j++){
    uint64_t x=(NN.w[j]|dnbr[c].w[j])&(ncp.w[j]|dnbrcp[c].w[j])&~used[j];
    if(aa&&bb)x&=(NN.w[j]|dnbr[b].w[j])&(ncp.w[j]|dnbrcp[b].w[j]);
    if(x){used[j]|=x&-x;if(++got>=gap){++kills[2];return;}break;}
   }
  }
 }
 // For each intersection class of the active harmonic support, at least
 // one candidate belongs to both F and G. Meet forces F, join forces G.
 Bits forceI,forceX,forceN;
 for(const auto& mask:traceClasses){
  Bits cand=poss&mask;
  array<int,h> mi,ma;mi.fill(n);ma.fill(-1);
  for(int j=0;j<W;j++){uint64_t q=cand.w[j];while(q){int a=__builtin_ctzll(q)+64*j;q&=q-1;for(int z=0;z<h;z++){mi[z]=min(mi[z],elem[a][z]);ma[z]=max(ma[z],elem[a][z]);}}}
  int a=0,b=0;for(int z=0;z<h;z++){assert(mi[z]<n&&ma[z]>=0);a|=1<<mi[z];b|=1<<ma[z];}
  forceI=forceI|down[a];forceN=forceN|dnbr[a];forceX=forceX|enbr[b];
 }
 if((forceI-(I|U)).any()||((I|forceI)&(forceI.cp()|forceX)).any()){++kills[5];return;}
 Bits newI=I|forceI,newU=U-forceI-forceI.cp()-forceX;
 if(newU.count()!=U.count()||newI.count()!=sz){++kills[6];Bits z=NN|forceN;dfs(newI,newU,z,newI.count(),killed(z));return;}
 int best=-1,score=-1;
 for(int j=0;j<W;j++){uint64_t q=U.w[j];while(q){int a=__builtin_ctzll(q)+64*j;q&=q-1;int nd=0,nu=0;for(int z=0;z<W;z++){nd+=__builtin_popcountll(down[a].w[z]&U.w[z]);nu+=__builtin_popcountll(up[a].w[z]&U.w[z]);}int sc=nd*nu;if(sc>score){best=a;score=sc;}}}

 if(best<0)return;
 Bits bestD=down[best]&U,bestE=up[best]&U;
 Bits newNN=NN|dnbr[best];dfs(I|bestD,U-bestD-bestD.cp(),newNN,sz+bestD.count(),killed(newNN));dfs(I,U-bestE,NN,sz,k);
}
int main(int argc,char**argv){ int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):N-1;for(int a=0;a<N;a++){all.set(a);rk[a]=__builtin_popcount(a);layer[rk[a]].set(a);if(rk[a]==h){int q=a;for(int i=0;i<h;i++){elem[a][i]=__builtin_ctz(q);q&=q-1;}if(ballot(a))ballotLow.set(a);}for(int b=0;b<N;b++){if(a!=b&&((a&b)==a||(a&b)==b))nbr[a].set(b);if(rk[a]!=__builtin_popcount(b))continue;int x=a,y=b;bool le=true;while(x){int i=__builtin_ctz(x),j=__builtin_ctz(y);if(j>i){le=false;break;}x&=x-1;y&=y-1;}if(le){down[a].set(b);up[b].set(a);}}}
 for(int a=0;a<N;a++)for(int b=0;b<N;b++){if(down[a].get(b))dnbr[a]=dnbr[a]|nbr[b];if(rk[a]==h&&nbr[a].get(b))enbr[a]=enbr[a]|up[b];}
 for(int a=0;a<N;a++)dnbrcp[a]=dnbr[a].cp();
 for(int a=hi;a>=lo;a--)if(ballotLow.get(a)){
  pivot=a; traceClasses.clear();for(int j=a;;j=(j-1)&a){Bits m;for(int b=0;b<=a;b++)if(rk[b]==h&&(b&a)==j)m.set(b);traceClasses.push_back(m);if(j==0)break;}
  Bits I=down[a];if((I&I.cp()).any())abort();Bits NN=dnbr[a],exc=I.cp();
  for(int b=0;b<N;b++)if(nbr[a].get(b))exc=exc|up[b];
  if((exc&I).any())continue;
  long long prior=nodes;dfs(I,all-I-exc,NN,I.count(),killed(NN));cerr<<"pivot="<<a<<" completed nodes="<<nodes-prior<<" total="<<nodes<<"\n";
 }
 cout<<"PASS nodes="<<nodes<<" maxdiff="<<maxdiff<<" prunes=";for(auto x:kills)cout<<x<<",";cout<<endl;
}
