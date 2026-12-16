// Binary (7,5), m=15 proper-span gate for GF(8)-carrier dimension <=3.
// Independent coverage via RREF over GF(8), simultaneous scalar/Frobenius carrier orbits.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
#include <immintrin.h>
#include <omp.h>
using namespace std;
constexpr int M=15,Q=1<<M,MASK=Q-1,D=9,W=1<<D, E=8, EN=5,EK=3;
int expv[2*MASK],lg[Q],wfield[W],wcoord[Q],action[7][W];
int ef[E],ec[Q],elmul[E][E],ev[Q],ei[Q],scal[E];
int mult0(int a,int b,int f){int x=0;while(b){if(b&1)x^=a;b>>=1;a<<=1;if(a&Q)a^=f;}return x;}
inline int mul(int a,int b){return a&&b?expv[lg[a]+lg[b]]:0;}
inline int divi(int a,int b){assert(b);return a?expv[lg[a]+MASK-lg[b]]:0;}
struct Space {int p[M]={};bool add(int x){while(x){int i=31-__builtin_clz(x);if(p[i])x^=p[i];else{p[i]=x;return 1;}}return 0;}int reduce(int x) const{for(int i=M-1;i>=0;i--)if((x>>i&1)&&p[i])x^=p[i];return x;}};
struct Pat {int piv[5],free[5],bits[5],offset,count;};
vector<Pat> pats,epats;int patid[W],epatid[1<<EN],total=0,etotal=0;
void init(){int f=32771,a=1;for(int i=0;i<MASK;i++){assert(a&&lg[a]==0);lg[a]=i;expv[i]=expv[i+MASK]=a;a=mult0(a,2,f);assert(i==MASK-1||a!=1);}assert(a==1);cerr<<"primitive modulus "<<f<<"\n";
 int eta=expv[MASK/7];int eb[3]={1,eta,mul(eta,eta)};fill(ec,ec+Q,-1);ec[0]=0;for(int i=1;i<E;i++){ef[i]=ef[i&(i-1)]^eb[__builtin_ctz(i)];assert(ec[ef[i]]<0);ec[ef[i]]=i;}for(int i=0;i<E;i++)for(int j=0;j<E;j++){elmul[i][j]=ec[mul(ef[i],ef[j])];assert(elmul[i][j]>=0);}for(int i=0;i<7;i++)scal[i]=expv[i*MASK/7];
 int basis[M];for(int i=0;i<EN;i++)for(int j=0;j<3;j++)basis[3*i+j]=mul(expv[i],eb[j]);Space s;for(int x:basis)assert(s.add(x));fill(ei,ei+Q,-1);ei[0]=0;for(int i=1;i<Q;i++){ev[i]=ev[i&(i-1)]^basis[__builtin_ctz(i)];assert(ei[ev[i]]<0);ei[ev[i]]=i;}
 fill(patid,patid+W,-1);for(int pm=0;pm<W;pm++)if(__builtin_popcount((unsigned)pm)==5){Pat p{};int z=0,j=0;for(int i=0;i<D;i++)if(pm>>i&1){p.piv[j]=i;p.free[j]=((1<<i)-1)&~pm;p.bits[j]=__builtin_popcount((unsigned)p.free[j]);z+=p.bits[j++];}p.offset=total;p.count=1<<z;total+=p.count;patid[pm]=pats.size();pats.push_back(p);}assert(total==3309747);
 fill(epatid,epatid+(1<<EN),-1);for(int pm=0;pm<(1<<EN);pm++)if(__builtin_popcount((unsigned)pm)==EK){Pat p{};int z=0,j=0;for(int i=0;i<EN;i++)if(pm>>i&1){p.piv[j]=i;p.free[j]=0;for(int k=0;k<i;k++)if(!(pm>>k&1))p.free[j]|=7<<(3*k);p.bits[j]=__builtin_popcount((unsigned)p.free[j]);z+=p.bits[j++];}p.offset=etotal;p.count=1<<z;etotal+=p.count;epatid[pm]=epats.size();epats.push_back(p);}assert(etotal==304265);
}
void decode(const Pat& p,int idx,int* v){for(int j=0;j<5;j++){v[j]=(1<<p.piv[j])|_pdep_u32(idx&((1<<p.bits[j])-1),p.free[j]);idx>>=p.bits[j];}assert(!idx);}
int id(const int* v){int p[D]={},pm=0;for(int j=0;j<5;j++){int x=v[j];while(x){int i=31-__builtin_clz(x);if(p[i])x^=p[i];else{p[i]=x;pm|=1<<i;break;}}assert(x);}for(int i=0;i<D;i++)if(p[i])for(int j=i+1;j<D;j++)if(p[j]>>i&1)p[j]^=p[i];const Pat& pa=pats[patid[pm]];int z=0,shift=0;for(int j=0;j<5;j++){z|=_pext_u32(p[pa.piv[j]],pa.free[j])<<shift;shift+=pa.bits[j];}assert(z<pa.count);return pa.offset+z;}
void edecode(const Pat& p,int idx,int* v){for(int j=0;j<EK;j++){v[j]=(1<<(3*p.piv[j]))|_pdep_u32(idx&((1<<p.bits[j])-1),p.free[j]);idx>>=p.bits[j];}assert(!idx);}
int esmul(int s,int x){int r=0;for(int j=0;j<EN;j++)r|=elmul[s][(x>>(3*j))&7]<<(3*j);return r;}
int eid(const int* v){int p[EN]={},pm=0;for(int j=0;j<EK;j++){int x=v[j];while(x){int i=(31-__builtin_clz(x))/3;int c=(x>>(3*i))&7;if(p[i])x^=esmul(c,p[i]);else{int u=ec[divi(1,ef[c])];assert(u>0);p[i]=esmul(u,x);pm|=1<<i;break;}}assert(x);}for(int i=0;i<EN;i++)if(p[i])for(int j=i+1;j<EN;j++){int c=(p[j]>>(3*i))&7;if(c)p[j]^=esmul(c,p[i]);}const Pat& pa=epats[epatid[pm]];int z=0,shift=0;for(int j=0;j<EK;j++){z|=_pext_u32(p[pa.piv[j]],pa.free[j])<<shift;shift+=pa.bits[j];}assert(z<pa.count);return pa.offset+z;}
vector<array<int,3>> carriers(){vector<uint8_t> seen(etotal);vector<array<int,3>> rs;int covered=0;for(auto& p:epats)for(int x=0;x<p.count;x++){int ix=p.offset+x;if(seen[ix])continue;int v[3],w[3],z[3];edecode(p,x,v);assert(eid(v)==ix);for(int i=0;i<3;i++)w[i]=ev[v[i]];rs.push_back({w[0],w[1],w[2]});int n=0;for(int f=0;f<15;f++){for(int k=0;k<MASK/7;k++){for(int j=0;j<3;j++)z[j]=ei[mul(expv[k],w[j])];int i=eid(z);if(!seen[i]){seen[i]=1;++n;}}for(int j=0;j<3;j++)w[j]=mul(w[j],w[j]);}assert(n%(MASK/7)==0);covered+=n;cerr<<"carrier "<<rs.size()-1<<" basis "<<rs.back()[0]<<","<<rs.back()[1]<<","<<rs.back()[2]<<" orbit "<<n<<"\n";}assert(covered==etotal);cerr<<"carrier classes="<<rs.size()<<" covered="<<covered<<"\n";return rs;}
void setup(const array<int,3>& v){int b[D];for(int i=0;i<3;i++)for(int j=0;j<3;j++)b[3*i+j]=mul(v[i],ef[1<<j]);Space s;for(int x:b)assert(s.add(x));fill(wcoord,wcoord+Q,-1);wcoord[0]=0;for(int i=1;i<W;i++){wfield[i]=wfield[i&(i-1)]^b[__builtin_ctz(i)];assert(wcoord[wfield[i]]<0);wcoord[wfield[i]]=i;}for(int k=0;k<7;k++)for(int x=0;x<W;x++){action[k][x]=wcoord[mul(scal[k],wfield[x])];assert(action[k][x]>=0);}}
struct Counts {uint64_t all=0,full=0,good=0,pairs=0,rank2=0,triples=0,rank3=0;int maxgood=0;};
struct Pair {int r;Space s;};
bool compatible(const vector<Pair>& planes,const int* ds,int n){for(auto& x:planes){Space t=x.s;for(int i=0;i<n;i++)if(!t.add(ds[i])||!t.add(mul(ds[i],x.r)))return false;}return true;}
Counts eval(const int* vc){Counts c;c.all=1;int v[5];for(int i=0;i<5;i++)v[i]=wfield[vc[i]];Space S;for(int i=0;i<5;i++)for(int j=i;j<5;j++)if(!S.add(mul(v[i],v[j])))return c;c.full=1;int B[32]={};for(int i=1;i<32;i++)B[i]=B[i&(i-1)]^v[__builtin_ctz(i)];Space bv;for(int i=0;i<5;i++)assert(bv.add(v[i]));int free=MASK;for(int i=0;i<M;i++)if(bv.p[i])free^=1<<i;assert(__builtin_popcount((unsigned)free)==10);
int red[3][32];for(int j=0;j<3;j++)for(int i=0;i<32;i++)red[j][i]=_pext_u32(bv.reduce(i<<(5*j)),free);
uint8_t bad[1024]={};int nb=1;bad[0]=1;for(int i=1;i<32&&nb<1024;i++)for(int j=i;j<32&&nb<1024;j++){int prod=mul(B[i],B[j]);for(int k=1;k<32;k++){int x=divi(prod,B[k]),r=red[0][x&31]^red[1][x>>5&31]^red[2][x>>10];if(!bad[r]){bad[r]=1;nb++;}}}
vector<int> g;for(int i=1;i<1024;i++)if(!bad[i])g.push_back(i);assert((int)g.size()==1024-nb);c.good=!g.empty();c.maxgood=g.size();vector<array<int,2>> cand;for(int a:g)for(int b:g)if(a<b&&b<(a^b)&&!bad[a^b])cand.push_back({a,b});c.pairs=cand.size();if(cand.empty())return c;
vector<Pair> planes;for(int i=1;i<32;i++)for(int j=i+1;j<32;j++)if(j<(i^j)){int r=divi(B[j],B[i]);Space t=bv;int rank=5;for(int k=0;k<5;k++)rank+=t.add(mul(v[k],r));assert(rank==9);planes.push_back({r,t});}assert(planes.size()==155);
for(auto ab:cand){int a=ab[0],b=ab[1];int ds[3]={(int)_pdep_u32(a,free),(int)_pdep_u32(b,free),0};if(!compatible(planes,ds,2))continue;c.rank2++;for(int z:g)if(z>(a^b)&&z<(a^z)&&z<(b^z)&&z<(a^b^z)&&!bad[a^z]&&!bad[b^z]&&!bad[a^b^z]){c.triples++;ds[2]=_pdep_u32(z,free);if(compatible(planes,ds,3)){c.rank3++;
#pragma omp critical
{cerr<<"FOUND B";for(int x:v)cerr<<" "<<x;cerr<<" D "<<ds[0]<<" "<<ds[1]<<" "<<ds[2]<<"\n";}}}}return c;}
Counts run(const array<int,3>& w){setup(w);vector<uint64_t> seen((total+63)/64);auto get=[&](int i){return (seen[i>>6]>>(i&63))&1;};auto set=[&](int i){seen[i>>6]|=1ull<<(i&63);};vector<array<int,5>> reps;reps.reserve(total/7);uint64_t covered=0;for(auto& p:pats)for(int x=0;x<p.count;x++){int ix=p.offset+x;if(get(ix))continue;int v[5],z[5];decode(p,x,v);assert(id(v)==ix);int orbit=0;for(int k=0;k<7;k++){for(int j=0;j<5;j++)z[j]=action[k][v[j]];int i=id(z);if(!get(i)){set(i);orbit++;}}assert(orbit==7);covered+=orbit;reps.push_back({v[0],v[1],v[2],v[3],v[4]});}assert(covered==total&&reps.size()==total/7);
uint64_t full=0,good=0,pairs=0,rank2=0,triples=0,rank3=0;int maxgood=0;
#pragma omp parallel for reduction(+:full,good,pairs,rank2,triples,rank3) reduction(max:maxgood) schedule(dynamic,128)
for(size_t i=0;i<reps.size();i++){auto r=eval(reps[i].data());full+=r.full;good+=r.good;pairs+=r.pairs;rank2+=r.rank2;triples+=r.triples;rank3+=r.rank3;maxgood=max(maxgood,r.maxgood);}
return {reps.size(),full,good,pairs,rank2,triples,rank3,maxgood};}
int main(int argc,char**argv){init();auto rs=carriers();int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):rs.size();assert(lo>=0&&hi<=int(rs.size())&&lo<hi);Counts t;for(int k=lo;k<hi;k++){auto start=chrono::steady_clock::now();auto r=run(rs[k]);t.all+=r.all;t.full+=r.full;t.good+=r.good;t.pairs+=r.pairs;t.rank2+=r.rank2;t.triples+=r.triples;t.rank3+=r.rank3;t.maxgood=max(t.maxgood,r.maxgood);cerr<<"RESULT carrier="<<k<<" reps="<<r.all<<" full="<<r.full<<" good="<<r.good<<" maxgood="<<r.maxgood<<" candidate2="<<r.pairs<<" valid2="<<r.rank2<<" candidate3="<<r.triples<<" valid3="<<r.rank3<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";}cerr<<"FINAL reps="<<t.all<<" full="<<t.full<<" good="<<t.good<<" maxgood="<<t.maxgood<<" candidate2="<<t.pairs<<" valid2="<<t.rank2<<" candidate3="<<t.triples<<" valid3="<<t.rank3<<"\n";}
