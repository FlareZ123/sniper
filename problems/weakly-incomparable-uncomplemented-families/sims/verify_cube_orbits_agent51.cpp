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
int code[N],decode[N],startRank[n+2],startWord[n+1],rankWords[n+1];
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
struct RankBits{
 int off=0;vector<uint64_t>w;
 void init(int r){off=startWord[r];w.assign(rankWords[r],0);}
 void set(int a){int i=code[a];w[(i>>6)-off]|=1ull<<(i&63);}
 void join(const RankBits&b){assert(off==b.off&&w.size()==b.w.size());for(size_t i=0;i<w.size();i++)w[i]|=b.w[i];}
 Bits bits()const{Bits b;for(size_t i=0;i<w.size();i++){uint64_t q=w[i];while(q){int x=64*(off+i)+__builtin_ctzll(q);q&=q-1;b.set(decode[x]);}}return b;}
 Bits intersect(const Bits&packed)const{Bits b;for(size_t i=0;i<w.size();i++){uint64_t q=w[i]&packed.w[off+i];while(q){int x=64*(off+i)+__builtin_ctzll(q);q&=q-1;b.set(decode[x]);}}return b;}
 int countAnd(const Bits&b)const{int s=0;for(size_t i=0;i<w.size();i++)s+=__builtin_popcountll(w[i]&b.w[off+i]);return s;}
};
RankBits down[N],up[N];Bits dnbr[N],dnbrcp[N],enbr[N],all,layer[n+1],ballotLow;
array<int,h> elem[N];
int rk[N]; long long nodes=0; int maxdiff=-1; long long kills[8]{}; int pivot; vector<Bits> traceClasses;
int killed(Bits b){return (b&b.cp()).count()/2;}
bool ballot(int a){int c=0;for(int i=0;i<n;i++){if(a>>i&1)++c;if(2*c>i+1)return false;}return true;}
int partner_minimum(int b){vector<int> st;int a=0;for(int j=0;j<n;j++){if(b>>j&1){assert(!st.empty());a|=1<<st.back();st.pop_back();}else st.push_back(j);}assert(st.size()==1);return a;}
void dfs(Bits I,Bits U,Bits NN,int sz,int k){
 ++nodes;
 if(nodes%1000==0)cerr<<"nodes="<<nodes<<" k="<<k<<" sz="<<sz<<" prunes="<<kills[0]<<","<<kills[1]<<","<<kills[2]<<","<<kills[3]<<"\n";
 int pot=(U|U.cp()).count()/2;
 if(sz+pot<N/4+1||sz+pot-k<=0){++kills[0];return;}
 if(sz>=N/4+1&&sz-k>maxdiff){maxdiff=sz-k;if(maxdiff>0){cerr<<"counterexample gap="<<maxdiff<<" nodes="<<nodes<<endl;for(int i=0;i<N;i++)if(I.get(i))cout<<i<<",";cout<<endl;exit(1);}}
 int gap=sz+pot-k;
 if(gap<=MATCH_LIMIT){
  Bits ncp=NN.cp();uint64_t used[W/2];for(int j=0;j<W/2;j++)used[j]=NN.w[j]&ncp.w[j];int got=0;vector<int> unmatched;
  for(int a=0;a<N/2;a++){
   int b=(N-1)^a;bool aa=U.get(a),bb=U.get(b);if(!aa&&!bb)continue;
   int c=aa?a:b;bool matched=false;
   for(int j=0;j<W/2;j++){
    uint64_t x=(NN.w[j]|dnbr[c].w[j])&(ncp.w[j]|dnbrcp[c].w[j])&~used[j];
    if(aa&&bb)x&=(NN.w[j]|dnbr[b].w[j])&(ncp.w[j]|dnbrcp[b].w[j]);
    if(x){used[j]|=x&-x;matched=true;if(++got>=gap){++kills[2];return;}break;}
   }
   if(!matched&&aa&&bb)unmatched.push_back(a);
  }
  // An unmatched input orbit may reserve two output orbits, one for
  // each orientation. At least one of its reserved outputs is killed
  // whenever this input orbit is used. All output blocks are disjoint.
  for(int a:unmatched){int b=N-1-a,ca=-1,cb=-1;
   for(int j=0;j<W/2&&(ca<0||cb<0);j++){
    if(ca<0){uint64_t x=(NN.w[j]|dnbr[a].w[j])&(ncp.w[j]|dnbrcp[a].w[j])&~used[j];if(x)ca=64*j+__builtin_ctzll(x);}
    if(cb<0){uint64_t x=(NN.w[j]|dnbr[b].w[j])&(ncp.w[j]|dnbrcp[b].w[j])&~used[j];if(x)cb=64*j+__builtin_ctzll(x);}
   }
   if(ca>=0&&cb>=0){used[ca/64]|=1ull<<(ca%64);used[cb/64]|=1ull<<(cb%64);if(++got>=gap){++kills[7];return;}}
  }
 }
 Bits packedU;for(int j=0;j<W;j++){uint64_t q=U.w[j];while(q){int a=__builtin_ctzll(q)+64*j;q&=q-1;int i=code[a];packedU.w[i>>6]|=1ull<<(i&63);}}
 int best=-1,score=-1;
 for(int j=0;j<W;j++){uint64_t q=U.w[j];while(q){int a=__builtin_ctzll(q)+64*j;q&=q-1;int nd=down[a].countAnd(packedU),nu=up[a].countAnd(packedU);int sc=nd*nu;if(sc>score){best=a;score=sc;}}}

 if(best<0)return;
 Bits bestD=down[best].intersect(packedU),bestE=up[best].intersect(packedU);
 Bits newNN=NN|dnbr[best];dfs(I|bestD,U-bestD-bestD.cp(),newNN,sz+bestD.count(),killed(newNN));dfs(I,U-bestE,NN,sz,k);
}
Bits strict_neighbors(int a){
 Bits b;int free=(N-1)^a;
 if(a)for(int z=(a-1)&a;;z=(z-1)&a){b.set(z);if(!z)break;}
 if(free)for(int z=free;z;z=(z-1)&free)b.set(a|z);
 return b;
}
void prepare(){
 int ix=0;for(int r=0;r<=n;r++){startRank[r]=ix;for(int a=0;a<N;a++)if(__builtin_popcount(a)==r){code[a]=ix;decode[ix++]=a;}}startRank[n+1]=ix;assert(ix==N);
 for(int r=0;r<=n;r++){startWord[r]=startRank[r]/64;rankWords[r]=(startRank[r+1]+63)/64-startWord[r];}
 for(int a=0;a<N;a++){
  down[a].init(__builtin_popcount(a));up[a].init(__builtin_popcount(a));
  all.set(a);rk[a]=__builtin_popcount(a);layer[rk[a]].set(a);
  if(rk[a]==h){int q=a;for(int i=0;i<h;i++){elem[a][i]=__builtin_ctz(q);q&=q-1;}if(ballot(a))ballotLow.set(a);}
  down[a].set(a);dnbr[a]=strict_neighbors(a);
  for(int j=0;j<n-1;j++)if(((a>>j)&3)==2){int b=a^(3<<j);down[a].join(down[b]);dnbr[a]=dnbr[a]|dnbr[b];}
  dnbrcp[a]=dnbr[a].cp();
 }
 for(int a=N-1;a>=0;a--){
  up[a].set(a);if(rk[a]==h)enbr[a]=strict_neighbors(a);
  for(int j=0;j<n-1;j++)if(((a>>j)&3)==1){int b=a^(3<<j);up[a].join(up[b]);if(rk[a]==h)enbr[a]=enbr[a]|enbr[b];}
 }
}
int main(int argc,char**argv){ int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):N-1; prepare();
 for(int a=hi;a>=lo;a--)if(ballotLow.get(a)){
  pivot=a;
  Bits I=down[a].bits();if((I&I.cp()).any())abort();Bits NN=dnbr[a],exc=I.cp();
  exc=exc|enbr[partner_minimum(a)];
  if((exc&I).any())continue;
  long long prior=nodes;dfs(I,all-I-exc,NN,I.count(),killed(NN));cerr<<"pivot="<<a<<" completed nodes="<<nodes-prior<<" total="<<nodes<<"\n";
 }
 cout<<"PASS nodes="<<nodes<<" maxdiff="<<maxdiff<<" prunes=";for(auto x:kills)cout<<x<<",";cout<<endl;
}

