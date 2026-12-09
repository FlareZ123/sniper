// Binary trace quotient [511,73]. Exact anchored information-set search.
// g++ -O3 -march=native -fopenmp fiber9.cpp -o fiber9
#include <algorithm>
#include <array>
#include <atomic>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <random>
#include <vector>
#include <immintrin.h>
#include <omp.h>
using U=uint64_t;using B=__uint128_t;
constexpr int N=511,K=73,PW=7,FW=8;
template<int W> struct Word {std::array<U,W> v{};Word operator^(const Word& b)const{Word c;for(int i=0;i<W;i++)c.v[i]=v[i]^b.v[i];return c;}Word& operator^=(const Word& b){for(int i=0;i<W;i++)v[i]^=b.v[i];return *this;}void set(int i){v[i/64]|=U(1)<<(i%64);}int bit(int i)const{return (v[i/64]>>(i%64))&1;}int wt()const{int s=0;for(U x:v)s+=__builtin_popcountll(x);return s;}};
using Full=Word<FW>;using Par=Word<PW>;
int mul(int a,int b){int z=0;while(b){if(b&1)z^=a;b>>=1;a<<=1;if(a&512)a^=0x211;}return z;}
int power(int a,int b){int z=1;while(b){if(b&1)z=mul(z,a);a=mul(a,a);b>>=1;}return z;}
int tr(int a){int r=0;for(int j=0;j<9;j++){r^=a;a=mul(a,a);}assert(r==0||r==1);return r;}
std::vector<Full> raw,sys;std::vector<Par> par;std::vector<B> coeff;int prim;
void init(){for(int a=1;a<512;a++)assert(power(a,511)==1);for(prim=2;prim<512;prim++)if(power(prim,73)!=1&&power(prim,7)!=1)break;assert(prim<512);std::array<int,N> xx;int x=1;std::array<bool,512> seen{};for(int i=0;i<N;i++){assert(x&&!seen[x]);seen[x]=true;xx[i]=x;x=mul(x,prim);}assert(x==1);Full one;for(int i=0;i<N;i++)one.set(i);raw.push_back(one);for(int d=1;d<9;d++)for(int h=0;h<9;h++){Full w;for(int i=0;i<N;i++)if(tr(mul(1<<h,power(xx[i],(1<<d)-1))))w.set(i);raw.push_back(w);}assert(raw.size()==K);sys=raw;coeff.resize(K);for(int i=0;i<K;i++)coeff[i]=B(1)<<i;for(int j=0;j<K;j++){int t=j;while(t<K&&!sys[t].bit(7*j))t++;assert(t<K);std::swap(sys[t],sys[j]);std::swap(coeff[t],coeff[j]);for(int i=0;i<K;i++)if(i!=j&&sys[i].bit(7*j)){sys[i]^=sys[j];coeff[i]^=coeff[j];}}par.assign(K,{});for(int i=0;i<K;i++){int j0=0;for(int j=0;j<N;j++)if(j%7){if(sys[i].bit(j))par[i].set(j0);j0++;}assert(j0==N-K);for(int j=0;j<K;j++)assert(sys[i].bit(7*j)==(i==j));} // Also check the common mod-4 block weight law directly from generator rows and pair intersections.
for(int b=0;b<7;b++){std::vector<B> rows(K);for(int i=0;i<K;i++){for(int t=0;t<K;t++)if(sys[i].bit(b+7*t))rows[i]|=B(1)<<t;int z=__builtin_popcountll((U)rows[i])+__builtin_popcountll((U)(rows[i]>>64));assert(z%4==1);}for(int i=0;i<K;i++)for(int j=0;j<i;j++){B z=rows[i]&rows[j];assert((__builtin_popcountll((U)z)+__builtin_popcountll((U)(z>>64)))%2==0);}}std::cout<<"primitive="<<prim<<" rank="<<K<<" block-mod4 PASS\n";}
U choose(int n,int k){if(k<0||k>n)return 0;B z=1;for(int i=1;i<=k;i++)z=z*(n-i+1)/i;assert(z<=UINT64_MAX);return(U)z;}
B adj[73];int alpha=0;U nodes=0;
int pc(B x){return __builtin_popcountll((U)x)+__builtin_popcountll((U)(x>>64));}int first(B x){U lo=x;return lo?__builtin_ctzll(lo):64+__builtin_ctzll((U)(x>>64));}
void alphadfs(B cand,int d){nodes++;alpha=std::max(alpha,d);while(cand){if(d+pc(cand)<=alpha)return;int v=first(cand);cand&=cand-1;alphadfs(cand&adj[v],d+1);}}
void checkanchor(){bool H[73]={};int z=1;for(int i=0;i<9;i++){H[z]=H[73-z]=true;z=2*z%73;}assert(z==1);for(int i=0;i<73;i++)for(int j=0;j<73;j++)if(i!=j&&!H[(j-i+73)%73])adj[i]|=B(1)<<j;alphadfs(adj[0],1);assert(alpha==11);std::cout<<"anchor alpha="<<alpha<<" nodes="<<nodes<<"\n";}
struct List {std::array<std::vector<U>,PW> x;std::vector<U> mask;int off=0;void reserve(U n){for(auto&a:x)a.reserve(n);mask.reserve(n);}void add(Par w,U m){for(int i=0;i<PW;i++)x[i].push_back(w.v[i]);mask.push_back(m);}size_t size()const{return mask.size();}};
void build(List& l,int at,int end,int left,Par w,U mask){if(!left){l.add(w,mask);return;}for(int i=at;i<=end-left;i++)build(l,i+1,end,left-1,w^par[i],mask|(U(1)<<(i-l.off)));}
List makeList(int off,int len,int w){List l;l.off=off;l.reserve(choose(len,w));build(l,off,off+len,w,{},0);assert(l.size()==choose(len,w));return l;}
int target;std::atomic<int> best(512);std::atomic<U> hits(0);bool heuristic=false;
void witness(B mask,int wt){int old=best.load(std::memory_order_relaxed);while(wt<old&&!best.compare_exchange_weak(old,wt,std::memory_order_relaxed)){}if(!heuristic||wt<old){B c=0;Full w;for(int i=0;i<K;i++)if(mask>>i&1){c^=coeff[i];w^=sys[i];}assert(w.wt()==wt);Full direct;for(int i=0;i<K;i++)if(c>>i&1)direct^=raw[i];assert((w^direct).wt()==0);hits++;
#pragma omp critical
{std::cout<<"WITNESS "<<wt<<" c="<<(int)(c&1)<<" a=";for(int d=1;d<9;d++)std::cout<<(int)((c>>(1+9*(d-1)))&511)<<",";std::cout<<" info="<<std::hex<<(U)(mask>>64)<<":"<<(U)mask<<std::dec<<"\n";std::cout.flush();}}}
// All words in an inner list share its weight. Outer parity includes anchored bits.
void compare(const List& L,Par A,B am,int w,int lim){if(heuristic)lim=best.load(std::memory_order_relaxed)-1-w;if(lim<0)return;long long nb=L.size(),b=0;std::array<__m512i,PW> v;for(int i=0;i<PW;i++)v[i]=_mm512_set1_epi64(A.v[i]);const __m512i vl=_mm512_set1_epi64(lim);
for(;b+8<=nb;b+=8){__m512i p=_mm512_setzero_si512();for(int i=0;i<4;i++)p=_mm512_add_epi64(p,_mm512_popcnt_epi64(_mm512_xor_si512(v[i],_mm512_loadu_si512(L.x[i].data()+b))));__mmask8 good=_mm512_cmple_epu64_mask(p,vl);if(!good)continue;for(int i=4;i<PW;i++)p=_mm512_add_epi64(p,_mm512_popcnt_epi64(_mm512_xor_si512(v[i],_mm512_loadu_si512(L.x[i].data()+b))));good&=_mm512_cmple_epu64_mask(p,vl);if(!good)continue;alignas(64) U pp[8];_mm512_store_si512(pp,p);while(good){int j=__builtin_ctz((unsigned)good);good&=good-1;int z=w+pp[j];if(!heuristic||z<best.load(std::memory_order_relaxed))witness(am|(B(L.mask[b+j])<<L.off),z);}}
for(;b<nb;b++){int p=0;for(int i=0;i<4;i++)p+=__builtin_popcountll(A.v[i]^L.x[i][b]);if(p>lim)continue;for(int i=4;i<PW;i++)p+=__builtin_popcountll(A.v[i]^L.x[i][b]);if(p<=lim&&(!heuristic||w+p<best.load(std::memory_order_relaxed)))witness(am|(B(L.mask[b])<<L.off),w+p);}}
struct Job{int at,left;Par w;B mask;};
void jobs(std::vector<Job>& out,int at,int end,int left,int depth,Par w,B mask){if(!left||!depth){out.push_back({at,left,w,mask});return;}for(int i=at;i<=end-left;i++)jobs(out,i+1,end,left-1,depth-1,w^par[i],mask|(B(1)<<i));}
U outer(const List& L,int at,int end,int left,Par w,B mask,int total,int lim){if(!left){compare(L,w,mask,total,lim);return 1;}U z=0;for(int i=at;i<=end-left;i++)z+=outer(L,i+1,end,left-1,w^par[i],mask|(B(1)<<i),total,lim);return z;}
U pairsearch(int offA,int lenA,int wa,int offB,int lenB,int wb,Par anchor,B am,int w,int lim){U na=choose(lenA,wa),nb=choose(lenB,wb);if(na<nb){std::swap(offA,offB);std::swap(lenA,lenB);std::swap(wa,wb);std::swap(na,nb);}auto L=makeList(offB,lenB,wb);std::vector<Job> work;jobs(work,offA,offA+lenA,wa,std::min(wa,2),anchor,am);U enumerated=0;
#pragma omp parallel for reduction(+:enumerated) schedule(dynamic,1)
for(long long j=0;j<(long long)work.size();j++){auto& a=work[j];enumerated+=outer(L,a.at,offA+lenA,a.left,a.w,a.mask,w,lim);}assert(enumerated==na);return enumerated*nb;}
int main(int argc,char**argv){init();checkanchor();int lo=argc>1?atoi(argv[1]):1,hi=argc>2?atoi(argv[2]):10;target=argc>3?atoi(argv[3]):104;heuristic=(target==512);best=heuristic?512:target+1;U total=0;auto t0=std::chrono::steady_clock::now();for(int w=lo;w<=hi;w++){int anch=w<=alpha?1:2;B mask=(B(1)<<anch)-1;Par ap;for(int i=0;i<anch;i++)ap^=par[i];int la=(K-anch)/2,lb=K-anch-la,k=w-anch;int lim=target-w; if(!heuristic){int t=target;while((t-7*w)%4!=0)t--;lim=t-w;}U count=0;for(int i=0;i<=k;i++){int j=k-i;if(i>la||j>lb)continue;U z=pairsearch(anch,la,i,anch+la,lb,j,ap,mask,w,lim);count+=z;total+=z;std::cout<<"DONE w="<<w<<" i="<<i<<" j="<<j<<" pairs="<<z<<" total="<<total<<" best="<<best<<" hits="<<hits<<" sec="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-t0).count()<<"\n";std::cout.flush();}assert(count==choose(K-anch,k));std::cout<<"WEIGHT COMPLETE "<<w<<" count="<<count<<"\n";std::cout.flush();}std::cout<<"COMPLETE count="<<total<<" best="<<best<<" hits="<<hits<<"\n";}
