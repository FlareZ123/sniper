// Binary trace quotient n=9, exact residue-pair search. Build with -O3 -march=native -fopenmp.
#include <array>
#include <algorithm>
#include <atomic>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <iostream>
#include <vector>
#include <immintrin.h>
#include <omp.h>
#include <random>
using U=uint64_t; using W=__uint128_t;
constexpr int N=73, F=512, K=27; constexpr uint32_t TOTAL=1u<<27;
constexpr U HIMASK=511;
int mul(int a,int b){int z=0;while(b){if(b&1)z^=a;b>>=1;a<<=1;if(a&512)a^=0x211;}return z;}
int power(int a,int b){int z=1;while(b){if(b&1)z=mul(z,a);a=mul(a,a);b>>=1;}return z;}
int tr(int a){int r=0;for(int j=0;j<9;j++){r^=a;a=mul(a,a);}assert(r==0||r==1);return r;}
int reltr(int a){return a^power(a,8)^power(a,64);}
int prim=2; int E[8], ecode[512], etr[8], emul[8][8], einv[8];
int x[N], xx[511];
void initfield(){for(int a=1;a<512;a++)assert(power(a,511)==1); assert(power(prim,73)!=1 && power(prim,7)!=1);std::array<bool,512>seen{};int a=1;for(int i=0;i<511;i++){assert(a&&!seen[a]);seen[a]=1;xx[i]=a;a=mul(a,prim);}assert(a==1);for(int i=0;i<N;i++)x[i]=xx[7*i];int u=0;for(int i=2;i<512;i++)if(power(i,3)==(i^1)){u=i;break;}assert(u&&power(u,8)==u);std::fill(ecode,ecode+512,-1);for(int i=0;i<8;i++){E[i]=((i&1)?1:0)^((i&2)?u:0)^((i&4)?mul(u,u):0);assert(ecode[E[i]]<0);ecode[E[i]]=i;}for(int i=0;i<8;i++)for(int j=0;j<8;j++){emul[i][j]=ecode[mul(E[i],E[j])];assert(emul[i][j]>=0);}for(int i=0;i<8;i++){etr[i]=tr(E[i]);if(i){einv[i]=ecode[power(E[i],6)];assert(emul[i][einv[i]]==1);}}for(int a=0;a<8;a++)for(int b=0;b<8;b++){int wt=0;for(int y=1;y<8;y++)wt+=etr[emul[a][y]^emul[b][einv[y]]];int v=emul[a][b];assert(wt==(a==0&&b==0?0:4-2*etr[v]+4*(v==1)));}std::cout<<"field and local weight formula PASS\n";}
struct Vec {std::array<W,3> p{};Vec operator^(const Vec&b)const{Vec c;for(int i=0;i<3;i++)c.p[i]=p[i]^b.p[i];return c;}int at(int i)const{return int((p[0]>>i)&1)+2*int((p[1]>>i)&1)+4*int((p[2]>>i)&1);}void set(int i,int v){for(int j=0;j<3;j++)if(v>>j&1)p[j]|=W(1)<<i;}};
Vec row[27], invrow[27]; std::vector<Vec> low,high,ilow,ihigh;
std::vector<Vec> makepart(Vec*r,int lo,int k){std::vector<Vec> v(1u<<k);for(uint32_t i=1;i<v.size();i++){int b=__builtin_ctz(i);v[i]=v[i&(i-1)]^r[lo+b];}return v;}
Vec word(uint32_t a,bool inv=false){return inv?(ilow[a&8191]^ihigh[a>>13]):(low[a&8191]^high[a>>13]);}
int pop(W z){return __builtin_popcountll((U)z)+__builtin_popcountll((U)(z>>64));}
W valid=(W(1)<<73)-1;
void initwords(){int d[3]={1,4,7};for(int a=0;a<27;a++)for(int i=0;i<N;i++){int b=ecode[reltr(mul(1<<(a%9),power(x[i],(1<<d[a/9])-1)))];assert(b>=0);row[a].set(i,b);invrow[a].set((N-i)%N,b);}low=makepart(row,0,13);high=makepart(row,13,14);ilow=makepart(invrow,0,13);ihigh=makepart(invrow,13,14);}
// All input scaling x->gamma^s x and Frobenius x->x^(2^k) act on
// the coefficient triple a_d by a_d -> (a_d * gamma^(s*(2^d-1)))^(2^(9-k)).
// Generating by scaling and independent coefficient squaring gives the same group.
// Inversion exchanges the two residue triples when represented by U(x), V(x)=U'(1/x).
std::vector<uint32_t> members,reps,starts;
uint16_t sc[3][511][512], sq[512];
void initorbits(){int d[3]={1,4,7};for(int k=0;k<3;k++)for(int s=0;s<511;s++){int t=power(prim,s*((1<<d[k])-1)%511);for(int a=0;a<512;a++)sc[k][s][a]=mul(a,t);}for(int a=0;a<512;a++)sq[a]=mul(a,a);std::vector<U> seen(TOTAL/64);auto mark=[&](uint32_t t){U m=U(1)<<(t%64);U&v=seen[t/64];if(v&m)return false;v|=m;return true;};mark(0);members.reserve(TOTAL-1);for(uint32_t a=1;a<TOTAL;a++){if(seen[a/64]>>(a%64)&1)continue;reps.push_back(a);starts.push_back(members.size());int aa=a&511,bb=(a>>9)&511,cc=a>>18;for(int k=0;k<9;k++){for(int s=0;s<511;s++){uint32_t b=sc[0][s][aa]|(uint32_t(sc[1][s][bb])<<9)|(uint32_t(sc[2][s][cc])<<18);assert(b>=a);if(mark(b))members.push_back(b);}aa=sq[aa];bb=sq[bb];cc=sq[cc];}}starts.push_back(members.size());assert(members.size()==TOTAL-1);for(U v:seen)assert(v==~U(0));std::cout<<"orbits="<<reps.size()<<" members="<<members.size()<<"\n";}
struct Score {std::array<W,3> t{},i{};W zero=0;uint32_t a=0;int maxhi=0;};std::vector<Score> scores;
Score makescore(uint32_t a){Vec u=word(a);Score s;s.a=a;for(int j=0;j<N;j++){int z=u.at(j);if(!z)s.zero|=W(1)<<j;for(int k=0;k<3;k++){if(etr[emul[z][1<<k]])s.t[k]|=W(1)<<j;if(einv[z]>>k&1)s.i[k]|=W(1)<<j;}}s.maxhi=18+__builtin_popcountll((U)(s.zero>>64));return s;}
void initscores(){int minactive=73;for(uint32_t a:reps){auto s=makescore(a);minactive=std::min(minactive,73-pop(s.zero));scores.push_back(s);}assert(minactive>=40);std::cout<<"single-residue minimum active blocks="<<minactive<<"\n";}
// c(x) = constant + T_K(a_3 x^7+a_6 x^63), x in H. Binary dimension 19.
std::vector<W> cwords;std::vector<U> clo,chi;
void initc(){std::array<W,19>r{};r[0]=valid;for(int d=0;d<2;d++)for(int j=0;j<9;j++)for(int i=0;i<N;i++)if(tr(mul(1<<j,power(x[i],d?63:7))))r[1+9*d+j]|=W(1)<<i; cwords.resize(1<<19);clo.resize(1<<19);chi.resize(1<<19);for(uint32_t a=1;a<cwords.size();a++){cwords[a]=cwords[a&(a-1)]^r[__builtin_ctz(a)];clo[a]=cwords[a];chi[a]=cwords[a]>>64;}auto t=cwords;std::sort(t.begin(),t.end());assert(std::adjacent_find(t.begin(),t.end())==t.end());int minc=73;for(int a=1;a<(int)cwords.size();a++)minc=std::min(minc,pop(cwords[a]));assert(minc>=19);std::cout<<"parity subcode min blocks="<<minc<<"\n";}
std::atomic<U> relaxedHits{0},hits{0},pairsDone{0}; int target=115; std::atomic<int> best{116};
// Return exact c-mask witnesses for a residue pair. Independent direct weight reconstruction.
void checkc(uint32_t a,uint32_t b,int rwt){Vec u=word(a),v=word(b,true);W z[7]={};W pref=0;int wrel=0;for(int j=0;j<N;j++){int p=u.at(j),q=v.at(j),k=emul[p][q];int g=(p||q)?4-2*etr[k]+4*(k==1):0;assert(g==0||g==2||g==4||g==6);z[g]|=W(1)<<j;if(g>=4)pref|=W(1)<<j;wrel+=std::min(g,7-g);}assert(wrel==rwt);int lim=target-rwt; // all penalties >= 1
int localbest=target+1; uint32_t bestc=0;
const __m512i pl=_mm512_set1_epi64((U)pref),ph=_mm512_set1_epi64((U)(pref>>64));
__m512i zl[3],zh[3];int weights[3]={0,2,6};for(int i=0;i<3;i++){zl[i]=_mm512_set1_epi64((U)z[weights[i]]);zh[i]=_mm512_set1_epi64((U)(z[weights[i]]>>64));}
for(uint32_t j=0;j<cwords.size();j+=8){__m512i dl=_mm512_xor_si512(pl,_mm512_loadu_si512(clo.data()+j)),dh=_mm512_xor_si512(ph,_mm512_loadu_si512(chi.data()+j));__m512i p=_mm512_add_epi64(_mm512_popcnt_epi64(dl),_mm512_popcnt_epi64(dh));__mmask8 good=_mm512_cmple_epu64_mask(p,_mm512_set1_epi64(lim));if(!good)continue;for(int i=0;i<3;i++){__m512i t=_mm512_add_epi64(_mm512_popcnt_epi64(_mm512_and_si512(dl,zl[i])),_mm512_popcnt_epi64(_mm512_and_si512(dh,zh[i])));p=_mm512_add_epi64(p,_mm512_slli_epi64(t,1));if(i==0||i==2)p=_mm512_add_epi64(p,_mm512_slli_epi64(t,1));if(i==0)p=_mm512_add_epi64(p,_mm512_slli_epi64(t,1));}good&=_mm512_cmple_epu64_mask(p,_mm512_set1_epi64(lim));if(!good)continue;alignas(64) U pp[8];_mm512_store_si512(pp,p);while(good){int k=__builtin_ctz((unsigned)good);good&=good-1;int wt=rwt+pp[k];if(wt<localbest){localbest=wt;bestc=j+k;}hits++;}}
if(localbest<=target){int wt=0;for(int j=0;j<N;j++)for(int y=1;y<8;y++)wt+=((cwords[bestc]>>j)&1)^etr[emul[u.at(j)][y]^emul[v.at(j)][einv[y]]];assert(wt==localbest);int old=best.load();while(wt<old&&!best.compare_exchange_weak(old,wt)){}
#pragma omp critical
{std::cout<<"HIT weight="<<wt<<" U="<<a<<" Vpreinv="<<b<<" c="<<bestc<<" relaxed="<<rwt<<"\n";std::cout.flush();}}
}
constexpr int BS=16384;
struct Block{int lo,hi,imax;};
// Generate blocks in orbit order; no orbit is split for the symmetry cutoff.
std::vector<Block> blocks;
void initblocks(){for(int i=0;i<(int)reps.size();){int j=i+1;while(j<(int)reps.size()&&starts[j+1]-starts[i]<=BS)j++;blocks.push_back({int(starts[i]),int(starts[j]),j-1});i=j;} }
struct Data{std::array<std::vector<U>,3> lo,hi;std::vector<uint32_t> id;void build(Block B){int n=B.hi-B.lo;id.resize((n+7)&~7);for(int k=0;k<3;k++){lo[k].resize(id.size());hi[k].resize(id.size());}for(int j=0;j<(int)id.size();j++){uint32_t b=members[B.lo+std::min(j,n-1)];id[j]=b;Vec v=word(b,true);for(int k=0;k<3;k++){lo[k][j]=v.p[k];hi[k][j]=v.p[k]>>64;}}}};
// Exact symmetry: for U orbit i, consider Vpreinv only in orbits j>=i.
// Block contains complete consecutive orbits; last few orbits need per-U start offset.
U evaluate(const Score&s,const Data&D,int start,int stop){if(start>=stop)return 0;int threshold=3*N-target;int limlo=threshold-s.maxhi;__m512i t[3],inv[3];for(int k=0;k<3;k++){t[k]=_mm512_set1_epi64((U)s.t[k]);inv[k]=_mm512_set1_epi64((U)s.i[k]);}__m512i zero=_mm512_set1_epi64((U)s.zero),loLim=_mm512_set1_epi64(limlo);int j=start; // unaligned vector loads, last <8 scalar through same padded arrays but mask out extras
for(;j<stop;j+=8){__m512i v[3],a[3],b[3];for(int k=0;k<3;k++){v[k]=_mm512_loadu_si512(D.lo[k].data()+j);a[k]=_mm512_and_si512(v[k],t[k]);b[k]=_mm512_xor_si512(v[k],inv[k]);}__m512i trr=_mm512_ternarylogic_epi64(a[0],a[1],a[2],0x96);__m512i ma=_mm512_ternarylogic_epi64(b[0],b[1],b[2],0x01);__m512i z=_mm512_and_si512(ma,zero);__m512i ss=_mm512_add_epi64(_mm512_add_epi64(_mm512_popcnt_epi64(trr),_mm512_popcnt_epi64(ma)),_mm512_slli_epi64(_mm512_popcnt_epi64(z),1));__mmask8 good=_mm512_cmpge_epu64_mask(ss,loLim);if(j+8>stop)good&=(1u<<(stop-j))-1;if(!good)continue;alignas(64) U p[8];_mm512_store_si512(p,ss);while(good){int k=__builtin_ctz((unsigned)good);good&=good-1;U v0=D.hi[0][j+k],v1=D.hi[1][j+k],v2=D.hi[2][j+k];U trr=((v0&(U)(s.t[0]>>64))^(v1&(U)(s.t[1]>>64))^(v2&(U)(s.t[2]>>64)));U ma=~((v0^(U)(s.i[0]>>64))|(v1^(U)(s.i[1]>>64))|(v2^(U)(s.i[2]>>64)))&HIMASK;U z=ma&(U)(s.zero>>64);int score=p[k]+__builtin_popcountll(trr)+__builtin_popcountll(ma)+2*__builtin_popcountll(z);if(score<threshold)continue;relaxedHits++;checkc(s.a,D.id[j+k],3*N-score);}}
return stop-start;}

int scalarRelax(uint32_t a,uint32_t b){Vec u=word(a),v=word(b,true);int wt=0;for(int j=0;j<N;j++){int g=0;for(int y=1;y<8;y++)g+=etr[emul[u.at(j)][y]^emul[v.at(j)][einv[y]]];wt+=std::min(g,7-g);}return wt;}
void selftest(){std::mt19937 gen(20261204);for(int it=0;it<2000;it++){uint32_t a=(gen()&(TOTAL-1)),b=(gen()&(TOTAL-1));Score s=makescore(a);Vec v=word(b,true);W a0=v.p[0]&s.t[0],a1=v.p[1]&s.t[1],a2=v.p[2]&s.t[2];W m=~((v.p[0]^s.i[0])|(v.p[1]^s.i[1])|(v.p[2]^s.i[2]))&valid;int r=3*N-pop(a0^a1^a2)-pop(m)-2*pop(m&s.zero);assert(r==scalarRelax(a,b));}
// Known weight-116 word from prior direct calculation, in original trace coefficients.
uint32_t a=1u|(336u<<9)|(336u<<18), b=uint32_t(power(337,2))|(1u<<9)|(1u<<18);uint32_t c=(29u<<1)|(29u<<10);Vec u=word(a),v=word(b,true);int w=0;for(int j=0;j<N;j++)for(int y=1;y<8;y++)w+=((cwords[c]>>j)&1)^etr[emul[u.at(j)][y]^emul[v.at(j)][einv[y]]];assert(w==116);int rw=scalarRelax(a,b);assert(rw<=116);int save=target;target=116;checkc(a,b,rw);assert(hits>0&&best<=116);hits=0;best=save+1;target=save;std::cout<<"scalar score 2000 pairs and known 116 witness PASS relaxed="<<rw<<"\n";
// Test the actual SIMD evaluator on a block containing the known witness and random pairs.
Data D;D.id.resize(16);for(int i=0;i<3;i++){D.lo[i].resize(16);D.hi[i].resize(16);}for(int j=0;j<16;j++){D.id[j]=j==9?b:(gen()&(TOTAL-1));Vec v=word(D.id[j],true);for(int i=0;i<3;i++){D.lo[i][j]=v.p[i];D.hi[i][j]=v.p[i]>>64;}}target=116;U expect=0;for(int j=1;j<12;j++)expect+=scalarRelax(a,D.id[j])<=116;assert(expect>=1);evaluate(makescore(a),D,1,12);assert(relaxedHits==expect&&hits>0);relaxedHits=0;hits=0;target=save;best=save+1;std::cout<<"actual SIMD unaligned range and witness PASS\n";
}
int main(int argc,char**argv){auto t0=std::chrono::steady_clock::now();initfield();initwords();initorbits();initscores();initc();initblocks();int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):blocks.size();target=argc>3?atoi(argv[3]):115;best=target+1;selftest();hi=std::min(hi,(int)blocks.size());std::cout<<"blocks="<<blocks.size()<<" range="<<lo<<".."<<hi<<" target="<<target<<" init_s="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-t0).count()<<"\n";std::cout.flush();U expected=0;for(int k=lo;k<hi;k++){auto b=blocks[k];for(int i=0;i<=b.imax;i++)expected+=b.hi-std::max(b.lo,(int)starts[i]);}std::cout<<"expected_pairs="<<expected<<"\n";std::cout.flush();
#pragma omp parallel for schedule(dynamic,1)
for(int k=lo;k<hi;k++){auto B=blocks[k];Data D;D.build(B); // add extra pad for unaligned starts
for(int i=0;i<3;i++){D.lo[i].resize(D.lo[i].size()+8);D.hi[i].resize(D.hi[i].size()+8);}D.id.resize(D.id.size()+8);
U count=0;for(int i=0;i<=B.imax;i++)count+=evaluate(scores[i],D,std::max(B.lo,(int)starts[i])-B.lo,B.hi-B.lo);pairsDone+=count;
#pragma omp critical
{if(k%16==0||k==hi-1){std::cout<<"block="<<k<<" pairs="<<pairsDone<<" relaxed="<<relaxedHits<<" hits="<<hits<<" best="<<best<<" sec="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-t0).count()<<"\n";std::cout.flush();}}}
assert(pairsDone==expected);std::cout<<"COMPLETE pairs="<<pairsDone<<" relaxed="<<relaxedHits<<" hits="<<hits<<" best="<<best<<" sec="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-t0).count()<<"\n";}
