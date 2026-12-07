// Binary (7,5), m=15, relative-Sidon proper-span gate for a two-dimensional E-carrier.
// E=GF(2^5), W=E+theta E. Enumerate every 5-space in W up to E*.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
#include <bitset>
#include <immintrin.h>
#include <omp.h>
using namespace std;
constexpr int M=15,Q=1<<M, MASK=Q-1,W=1<<10;
int expv[2*MASK],lg[Q],wfield[W],wcoord[Q],action[31][W];
int mult0(int a,int b,int f){int x=0;while(b){if(b&1)x^=a;b>>=1;a<<=1;if(a&Q)a^=f;}return x;}
inline int mul(int a,int b){return a&&b?expv[lg[a]+lg[b]]:0;}
inline int divi(int a,int b){assert(b);return a?expv[lg[a]+MASK-lg[b]]:0;}
struct Space {int p[M]={}; bool add(int x){while(x){int i=31-__builtin_clz(x);if(p[i])x^=p[i];else{p[i]=x;return 1;}}return 0;}int reduce(int x) const{for(int i=M-1;i>=0;i--)if((x>>i&1)&&p[i])x^=p[i];return x;}};
struct Pat {int piv[5],free[5],bits[5],offset,count;};
vector<Pat> pats;int patid[W],total=0;
void init(){int f=32771,a=1;for(int i=0;i<MASK;i++){assert(a&&lg[a]==0);lg[a]=i;expv[i]=expv[i+MASK]=a;a=mult0(a,2,f);assert(i==MASK-1||a!=1);}assert(a==1);cerr<<"primitive modulus "<<f<<"\n";int eb[5];for(int i=0;i<5;i++)eb[i]=expv[1057*i];Space e;for(int x:eb)assert(e.add(x));int wb[10];for(int i=0;i<5;i++){wb[i]=eb[i];wb[i+5]=mul(2,eb[i]);}Space w;for(int x:wb)assert(w.add(x));fill(wcoord,wcoord+Q,-1);wcoord[0]=0;for(int i=1;i<W;i++){wfield[i]=wfield[i&(i-1)]^wb[__builtin_ctz(i)];assert(wcoord[wfield[i]]<0);wcoord[wfield[i]]=i;}for(int k=0;k<31;k++)for(int x=0;x<W;x++){action[k][x]=wcoord[mul(expv[1057*k],wfield[x])];assert(action[k][x]>=0);}fill(patid,patid+W,-1);for(int pm=0;pm<W;pm++)if(__builtin_popcount((unsigned)pm)==5){Pat p{};int z=0,j=0;for(int i=0;i<10;i++)if(pm>>i&1){p.piv[j]=i;p.free[j]=((1<<i)-1)&~pm;p.bits[j]=__builtin_popcount((unsigned)p.free[j]);z+=p.bits[j++];}p.offset=total;p.count=1<<z;total+=p.count;patid[pm]=pats.size();pats.push_back(p);}assert(total==109221651);}
void decode(const Pat& p,int idx,int* v){for(int j=0;j<5;j++){v[j]=(1<<p.piv[j])|_pdep_u32(idx&((1<<p.bits[j])-1),p.free[j]);idx>>=p.bits[j];}assert(!idx);}
int id(const int* v){int p[10]={},pm=0;for(int j=0;j<5;j++){int x=v[j];while(x){int i=31-__builtin_clz(x);if(p[i])x^=p[i];else{p[i]=x;pm|=1<<i;break;}}assert(x);}for(int i=0;i<10;i++)if(p[i])for(int j=i+1;j<10;j++)if(p[j]>>i&1)p[j]^=p[i];const Pat& pa=pats[patid[pm]];int z=0,shift=0;for(int j=0;j<5;j++){z|=_pext_u32(p[pa.piv[j]],pa.free[j])<<shift;shift+=pa.bits[j];}assert(z<pa.count);return pa.offset+z;}
struct Counts {uint64_t all=0,full=0,good=0,pairs=0,rank2=0,triples=0,rank3=0;int maxgood=0;};
struct Pair {int r;Space s;};
bool compatible(const vector<Pair>& planes,const int* ds,int n){for(auto& x:planes){Space t=x.s;for(int i=0;i<n;i++)if(!t.add(ds[i])||!t.add(mul(ds[i],x.r)))return false;}return true;}
Counts eval(const int* vc){Counts c;c.all=1;int v[5];for(int i=0;i<5;i++)v[i]=wfield[vc[i]];Space S;for(int i=0;i<5;i++)for(int j=i;j<5;j++)if(!S.add(mul(v[i],v[j])))return c;c.full=1;int B[32]={};for(int i=1;i<32;i++)B[i]=B[i&(i-1)]^v[__builtin_ctz(i)];Space bv;for(int i=0;i<5;i++)assert(bv.add(v[i]));int free=MASK;for(int i=0;i<M;i++)if(bv.p[i])free^=1<<i;assert(__builtin_popcount((unsigned)free)==10);
int red[3][32];for(int j=0;j<3;j++)for(int i=0;i<32;i++)red[j][i]=_pext_u32(bv.reduce(i<<(5*j)),free);
// B has all 15 independent symmetric products. For a new quotient line d+B,
// the forbidden condition is d in B+(c/b)B for some independent b,c.
// The set of forbidden quotient points equals the image of BB/B, including 0.
uint8_t bad[1024]={};int nb=1;bad[0]=1;for(int i=1;i<32&&nb<1024;i++)for(int j=i;j<32&&nb<1024;j++){int prod=mul(B[i],B[j]);for(int k=1;k<32;k++){int x=divi(prod,B[k]),r=red[0][x&31]^red[1][x>>5&31]^red[2][x>>10];if(!bad[r]){bad[r]=1;nb++;}}}
vector<int> g;for(int i=1;i<1024;i++)if(!bad[i])g.push_back(i);assert((int)g.size()==1024-nb);c.good=!g.empty();c.maxgood=g.size();vector<array<int,2>> cand;for(int a:g)for(int b:g)if(a<b&&b<(a^b)&&!bad[a^b])cand.push_back({a,b});c.pairs=cand.size();if(cand.empty())return c;
vector<Pair> planes;for(int i=1;i<32;i++)for(int j=i+1;j<32;j++)if(j<(i^j)){int r=divi(B[j],B[i]);Space t=bv;int rank=5;for(int k=0;k<5;k++)rank+=t.add(mul(v[k],r));assert(rank==9);planes.push_back({r,t});}assert(planes.size()==155);
for(auto ab:cand){int a=ab[0],b=ab[1];int ds[3]={(int)_pdep_u32(a,free),(int)_pdep_u32(b,free),0};if(!compatible(planes,ds,2))continue;c.rank2++;for(int z:g)if(z>(a^b)&&z<(a^z)&&z<(b^z)&&z<(a^b^z)&&!bad[a^z]&&!bad[b^z]&&!bad[a^b^z]){c.triples++;ds[2]=_pdep_u32(z,free);if(compatible(planes,ds,3)){c.rank3++;
#pragma omp critical
{cerr<<"FOUND B";for(int x:v)cerr<<" "<<x;cerr<<" D "<<ds[0]<<" "<<ds[1]<<" "<<ds[2]<<"\n";}}}}return c;}
int main(int argc,char**argv){init();int lo=0,hi=total;if(argc>1)hi=atoi(argv[1]);assert(hi<=total&&hi>=0);vector<uint64_t> seen((total+63)/64);auto get=[&](int i){return (seen[i>>6]>>(i&63))&1;};auto set=[&](int i){seen[i>>6]|=1ull<<(i&63);};vector<array<int,5>> reps;reps.reserve(total/31+33);uint64_t covered=0,lines=0;for(auto& p:pats)for(int x=0;x<p.count;x++){int ix=p.offset+x;if(ix>=hi)break;if(get(ix))continue;int v[5],z[5];decode(p,x,v);assert(id(v)==ix);int orbit=0;for(int k=0;k<31;k++){for(int j=0;j<5;j++)z[j]=action[k][v[j]];int i=id(z);if(!get(i)){set(i);orbit++;}}assert(orbit==31||orbit==1);covered+=orbit;lines+=orbit==1;reps.push_back({v[0],v[1],v[2],v[3],v[4]});}cerr<<"enum representatives="<<reps.size()<<" covered="<<covered<<" E-lines="<<lines<<" limit="<<hi<<"\n";if(hi==total){assert(covered==total);assert(lines==33);assert(reps.size()==(total-33)/31+33);}uint64_t full=0,good=0,pairs=0,rank2=0,triples=0,rank3=0;int maxgood=0;
#pragma omp parallel for reduction(+:full,good,pairs,rank2,triples,rank3) reduction(max:maxgood) schedule(dynamic,128)
for(size_t i=0;i<reps.size();i++){auto r=eval(reps[i].data());full+=r.full;good+=r.good;pairs+=r.pairs;rank2+=r.rank2;triples+=r.triples;rank3+=r.rank3;maxgood=max(maxgood,r.maxgood);}
cerr<<"FINAL reps="<<reps.size()<<" full="<<full<<" good="<<good<<" maxgood="<<maxgood<<" candidate2="<<pairs<<" valid2="<<rank2<<" candidate3="<<triples<<" valid3="<<rank3<<"\n";}
