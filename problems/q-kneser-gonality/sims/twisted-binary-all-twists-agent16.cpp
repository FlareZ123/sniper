// Exhaustive certificate for every rank-five binary bilinear twisted core.
// This file is standalone (g++ -O3 -std=c++17).
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <unordered_set>
#include <algorithm>
using namespace std;
using U=uint64_t;
int mul(int a,int b){int c=0;while(b){if(b&1)c^=a;b>>=1;a<<=1;if(a&32)a^=37;}return c;}
int trace(int a){int r=0;for(int i=0;i<5;i++){r^=a;a=mul(a,a);}assert(r<2);return r;}
int inv(int a){assert(a);for(int b=1;b<32;b++)if(mul(a,b)==1)return b;assert(false);return 0;}
int xrep(int a){return (a<<1)^trace(a<<1);}
U nz(U v){return (v|(v>>1)|(v>>2)|(v>>3))&0x1111111111111111ULL;}
int wt(U v){return __builtin_popcountll(nz(v));}
// M maps X to Z, both indexed by high four bits. Canonical code corresponds
// to the identity quotient twist, t0=1 and f=1 (not a core assumption).
vector<bool> allowed(){
 auto project=[](int y,int x){int z=y^(trace(y)?(1^x):0);assert(!trace(z));return z>>1;};
 array<U,64> basis={},coef={};vector<U> bs;
 auto gen=[&](U v)->U{U orig=v,c=0;while(v){int p=63-__builtin_clzll(v);if(basis[p]){v^=basis[p];c^=coef[p];}else{basis[p]=v;coef[p]=c^(U(1)<<bs.size());bs.push_back(orig);return coef[p];}}return c;};
 for(int i=0;i<5;i++)for(int k=0;k<5;k++){
  U v=0;for(int a=0;a<16;a++)if(i==4||(a>>i&1))v|=U(project(1<<k,xrep(a)))<<(4*a);gen(v);
 }assert(bs.size()==24);
 array<U,16> qi={};for(int i=0;i<4;i++)for(int r=0;r<4;r++){
 U v=0;for(int a=0;a<16;a++)if(a>>i&1)v|=U(project(mul(xrep(a),2<<r),xrep(a)))<<(4*a);
 qi[i*4+r]=gen(v)>>24;
 }
 int n=bs.size();assert(n==35);int nc=1<<(n-24);
 vector<int> minwt(nc,9);vector<unordered_set<U>> minima(nc);U visits=0;
 for(int zmask=0;zmask<65536;zmask++)if(__builtin_popcount((unsigned)zmask)==8){
  U m=0;for(int a=0;a<16;a++)if(zmask>>a&1)m|=15ULL<<(4*a);
  array<U,64> piv={},cfs={};vector<pair<U,U>> ker;
  for(int i=0;i<n;i++){
   U v=bs[i]&m,c=U(1)<<i;
   while(v){int p=63-__builtin_clzll(v);if(piv[p]){v^=piv[p];c^=cfs[p];}else{piv[p]=v;cfs[p]=c;break;}}
   if(!v){U word=0;for(U a=c;a;a&=a-1)word^=bs[__builtin_ctzll(a)];assert(!(word&m));ker.emplace_back(c,word);}
  }
  assert(ker.size()<32);U word=0,co=0;
  for(U i=0;i<(U(1)<<ker.size());i++){
   if(i){auto [c,v]=ker[__builtin_ctzll(i)];co^=c;word^=v;}
   int id=co>>24,k=wt(word);assert(k<=8);visits++;
   if(k<minwt[id]){minwt[id]=k;minima[id].clear();}
   if(k==8&&minwt[id]==8)minima[id].insert(word);
  }
 }
 vector<bool> ok(nc,false);int hist[10]={},pairtotal=0;
 for(int id=0;id<nc;id++){
  hist[minwt[id]]++;if(minwt[id]<8)ok[id]=true;
  if(minwt[id]==8){bool comp=false;auto &s=minima[id];for(U a:s){for(U b:s)if(a<b&&!(nz(a)&nz(b)&nz(a^b))){comp=true;break;}if(comp)break;}ok[id]=comp;pairtotal+=comp;}
 }
 assert(visits==164160&&hist[0]==1&&hist[6]==215&&hist[7]==600&&hist[8]==1214&&hist[9]==18&&pairtotal==90);
 vector<bool> out(65536);int total=0;for(int M=0;M<65536;M++){int id=0;for(int i=0;i<16;i++)if(M>>i&1)id^=qi[i];out[M]=ok[id];total+=out[M];}
 assert(total==28992); // every coset has 2^5 representatives
 cerr<<"universal code: rank 35, "<<visits<<" visits, "<<total<<" allowed linear maps"<<endl;return out;
}
int lin4(int M,int x){int z=0;for(int i=0;i<4;i++)if(x>>i&1)z^=(M>>(4*i))&15;return z;}
int lin5(int M,int x){int z=0;for(int i=0;i<5;i++)if(x>>i&1)z^=(M>>(5*i))&31;return z;}
int MT[32][32],TR[32],IV[32];
int normalized(int M,int t){int s=IV[lin5(M,t)],out=0;for(int j=0;j<5;j++)out|=MT[s][lin5(M,MT[t][1<<j])]<<(5*j);assert((out&31)==1);return out;}
int quotient(int M){assert((M&31)==1);int q=0;for(int i=0;i<4;i++)q|=(((M>>(5*(i+1)))&31)>>1)<<(4*i);return q;}
bool inv5(int M){uint32_t m=0;for(int x=0;x<32;x++)m|=uint32_t(1)<<lin5(M,x);return m==0xffffffffU;}
// Necessary and sufficient test for the existence of an invertible delta
// satisfying the homogeneous trace-zero core equations.
bool delta_exists(int M){
 array<unsigned,25> piv={};for(int t=1;t<32;t++){
  int w=IV[lin5(M,t)];unsigned row=0;for(int i=0;i<5;i++)if(w>>i&1)for(int j=0;j<5;j++)if(TR[MT[IV[t]][1<<j]])row|=1U<<(5*i+j);
  while(row){int p=31-__builtin_clz(row);if(piv[p])row^=piv[p];else{piv[p]=row;break;}}
 }
 vector<unsigned> ker;for(int i=0;i<25;i++)if(!piv[i]){unsigned a=1U<<i;for(int j=i+1;j<25;j++)if(piv[j]&&__builtin_parity(piv[j]&a))a|=1U<<j;ker.push_back(a);}
 assert(ker.size()<25);unsigned a=0;for(unsigned i=1;i<(1U<<ker.size());i++){a^=ker[__builtin_ctz(i)];if(inv5(a))return true;}return false;
}
int main(){
 for(int a=0;a<32;a++){TR[a]=trace(a);if(a)IV[a]=inv(a);for(int b=0;b<32;b++)MT[a][b]=mul(a,b);}
 auto ok=allowed();vector<int> gl,good;array<int,65536> idx;idx.fill(-1);
 for(int M=0;M<65536;M++){int seen=0;for(int x=0;x<16;x++)seen|=1<<lin4(M,x);if(seen==65535){idx[M]=gl.size();gl.push_back(M);if(ok[M])good.push_back(M);}}
 assert(gl.size()==20160);cerr<<"allowed invertible maps "<<good.size()<<endl;
 const int NB=315;vector<array<U,NB>> masks(gl.size());
 for(int k=0;k<(int)gl.size();k++){
  int s=gl[k];array<int,16> im={};for(int x=0;x<16;x++)im[x]=lin4(s,x);
  auto &b=masks[k];b.fill(0);
  for(int v:good){int m=0;for(int i=0;i<4;i++)m|=im[(v>>(4*i))&15]<<(4*i);int j=idx[m];assert(j>=0);b[j/64]|=U(1)<<(j%64);}
 }
 cerr<<"computed translated masks"<<endl;
 int count=0,reps=0,admissible=0,delta_surv=0,surv=0,semilin=0,admissible_bad=0;vector<int> rems;
 // Every normalized map pi fixes 1 and has independent columns.
 for(int a=2;a<32;a++)for(int b=2;b<32;b++)if(b!=a&&b!=(a^1)){
  uint32_t span=0;for(int v=0;v<8;v++)span|=uint32_t(1)<<((v&1?1:0)^(v&2?a:0)^(v&4?b:0));
  for(int c=2;c<32;c++)if(!(uint32_t(span)>>c&1)){
   uint32_t sp=0;for(int v=0;v<32;v++)if(uint32_t(span)>>v&1)sp|=uint32_t(1)<<(v^c);sp|=uint32_t(span);
   for(int d=2;d<32;d++)if(!(sp>>d&1)){
    int M=1|(a<<5)|(b<<10)|(c<<15)|(d<<20);count++;
    bool canonical=true,linear=true;array<int,32> qid={};
    qid[1]=idx[quotient(M)];assert(qid[1]>=0);
    for(int t=2;t<32;t++){int m=normalized(M,t);if(m<M){canonical=false;break;}if(m!=M)linear=false;qid[t]=idx[quotient(m)];assert(qid[t]>=0);}
    if(!canonical)continue;reps++;semilin+=linear;
    // check feasibility of the delta condition first. Can omit this filter
    // to see whether every non-semilinear twist is excluded.
    bool de=delta_exists(M);admissible+=de;
    array<U,NB> bs=masks[qid[1]];bool nonempty=true;int steps=1;
    for(int t=2;t<32&&nonempty;t++){nonempty=false;steps++;auto &b=masks[qid[t]];for(int j=0;j<NB;j++){bs[j]&=b[j];nonempty|=bs[j]!=0;}}
    if(nonempty){surv++;assert(linear);if(de){delta_surv++;int nc=0;for(U x:bs)nc+=__builtin_popcountll(x);cerr<<"ADMISSIBLE SURVIVOR M="<<M<<" allowed psi inverse "<<nc<<endl;rems.push_back(M);}if(!linear)admissible_bad++;}
   }
  }
 }
 assert(count==322560&&reps==10410&&semilin==5&&admissible==25&&surv==5&&admissible_bad==0&&delta_surv==0);
 cerr<<"normalized="<<count<<" representatives="<<reps<<" fixed="<<semilin<<" delta-admissible="<<admissible<<" survivors="<<surv<<" nonfixed survivors="<<admissible_bad<<" admissible survivors="<<delta_surv<<endl;
 for(int M:rems)cout<<M<<"\n";
}
