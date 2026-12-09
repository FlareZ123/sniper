// Exact low-information-weight search for the [255,57] trace-quotient binary code.
// g++ -O3 -march=native -fopenmp fiber8.cpp -o fiber8
#include <algorithm>
#include <array>
#include <atomic>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <cstring>
#include <iostream>
#include <random>
#include <vector>
#include <immintrin.h>
#include <omp.h>
using U=uint64_t;
struct Word { std::array<U,4> v{}; Word operator^(const Word& b)const{return {{v[0]^b.v[0],v[1]^b.v[1],v[2]^b.v[2],v[3]^b.v[3]}};} Word& operator^=(const Word& b){for(int i=0;i<4;i++)v[i]^=b.v[i];return *this;} void set(int i){v[i/64]|=U(1)<<(i%64);} int bit(int i)const{return (v[i/64]>>(i%64))&1;} int wt()const{return __builtin_popcountll(v[0])+__builtin_popcountll(v[1])+__builtin_popcountll(v[2])+__builtin_popcountll(v[3]);}};
int mul(int a,int b){int z=0;while(b){if(b&1)z^=a;b>>=1;a<<=1;if(a&256)a^=0x11d;}return z;}
int power(int a,int b){int z=1;while(b){if(b&1)z=mul(z,a);a=mul(a,a);b>>=1;}return z;}
int tr(int a){int r=0;for(int j=0;j<8;j++){r^=a;a=mul(a,a);}assert(r==0||r==1);return r;}
const int N=255,K=57;
std::vector<Word> basegen,sysgen,pargen;std::vector<U> syscoef;
std::array<int,255> xx;
void init(){int x=1;std::array<bool,256> seen{};for(int i=0;i<N;i++){assert(!seen[x]&&x);seen[x]=true;xx[i]=x;x=mul(x,2);}assert(x==1);Word one;for(int i=0;i<N;i++)one.set(i);basegen.push_back(one);for(int d=1;d<8;d++)for(int h=0;h<8;h++){Word w;for(int i=0;i<N;i++)if(tr(mul(1<<h,power(xx[i],(1<<d)-1))))w.set(i);basegen.push_back(w);}assert(basegen.size()==K);}
void systematic(const std::vector<int>& positions){sysgen=basegen;syscoef.resize(K);for(int i=0;i<K;i++)syscoef[i]=U(1)<<i;for(int j=0;j<K;j++){int t=j;while(t<K&&!sysgen[t].bit(positions[j]))t++;if(t==K)throw std::runtime_error("not an information set");std::swap(sysgen[t],sysgen[j]);std::swap(syscoef[t],syscoef[j]);for(int i=0;i<K;i++)if(i!=j&&sysgen[i].bit(positions[j])){sysgen[i]^=sysgen[j];syscoef[i]^=syscoef[j];}}std::array<bool,N> info{};for(auto i:positions)info[i]=true;pargen.assign(K,{});for(int i=0;i<K;i++){int j0=0;for(int j=0;j<N;j++)if(!info[j]){if(sysgen[i].bit(j))pargen[i].set(j0);j0++;}assert(j0==N-K);for(int j=0;j<K;j++)assert(sysgen[i].bit(positions[j])==(i==j));}}
U choose(int n,int k){if(k<0||k>n)return 0;U z=1;for(int i=1;i<=k;i++)z=z*(n-i+1)/i;return z;}
struct List {std::vector<U> x[4];std::vector<uint32_t> mask;int off=0;void reserve(U n){for(auto &a:x)a.reserve(n);mask.reserve(n);}void add(Word w,uint32_t m){for(int i=0;i<4;i++)x[i].push_back(w.v[i]);mask.push_back(m);}size_t size()const{return mask.size();}};
void buildrec(List& l,int at,int end,int left,Word w,uint32_t mask){if(!left){l.add(w,mask);return;}for(int i=at;i<=end-left;i++)buildrec(l,i+1,end,left-1,w^pargen[i],mask|(uint32_t(1)<<(i-l.off)));}
List makeList(int off,int len,int w){List l;l.off=off;l.reserve(choose(len,w));buildrec(l,off,off+len,w,{},0);assert(l.size()==choose(len,w));return l;}
std::atomic<int> best(256);std::atomic<U> hitcount(0);int target=256;bool collect=false;
void witness(U mask,int weight){int old=best.load(std::memory_order_relaxed);while(weight<old&&!best.compare_exchange_weak(old,weight,std::memory_order_relaxed)){}if(weight<=target||weight<=old){if(weight<=target)hitcount++;if(weight<old||collect&&weight<=target){U coeff=0;Word full;for(int i=0;i<K;i++)if(mask>>i&1){coeff^=syscoef[i];full^=sysgen[i];}assert(full.wt()==weight);Word direct;for(int i=0;i<K;i++)if(coeff>>i&1)direct^=basegen[i];assert((full^direct).wt()==0);
#pragma omp critical
{std::cout<<"WITNESS "<<weight<<" info="<<std::hex<<mask<<" coeff="<<coeff<<std::dec<<" c="<<(coeff&1)<<" a=";for(int d=1;d<8;d++)std::cout<<((coeff>>(1+8*(d-1)))&255)<<",";std::cout<<"\n";std::cout.flush();}}}}
// Enumerate every combination of specified left and right weights. Lists contain only parity coordinates.
// Each vector lane represents one inner list entry. Partial 128-bit distance is a certified lower bound.
void pairsearch(const List& A,const List& B,int w){long long na=A.size(),nb=B.size();
#pragma omp parallel for schedule(dynamic,32)
for(long long a=0;a<na;a++){
 U a0=A.x[0][a],a1=A.x[1][a],a2=A.x[2][a],a3=A.x[3][a];U am=U(A.mask[a])<<A.off;
 __m512i v0=_mm512_set1_epi64(a0),v1=_mm512_set1_epi64(a1),v2=_mm512_set1_epi64(a2),v3=_mm512_set1_epi64(a3);
 int lim=target<256?target-w:best.load(std::memory_order_relaxed)-1-w;
 if(lim<0)continue;__m512i vl=_mm512_set1_epi64(lim);
 long long b=0;
 for(;b+8<=nb;b+=8){
   __m512i p=_mm512_add_epi64(_mm512_popcnt_epi64(_mm512_xor_si512(v0,_mm512_loadu_si512(B.x[0].data()+b))),_mm512_popcnt_epi64(_mm512_xor_si512(v1,_mm512_loadu_si512(B.x[1].data()+b))));
   __mmask8 good=_mm512_cmple_epu64_mask(p,vl);if(!good)continue;
   p=_mm512_add_epi64(p,_mm512_add_epi64(_mm512_popcnt_epi64(_mm512_xor_si512(v2,_mm512_loadu_si512(B.x[2].data()+b))),_mm512_popcnt_epi64(_mm512_xor_si512(v3,_mm512_loadu_si512(B.x[3].data()+b)))));
   good&=_mm512_cmple_epu64_mask(p,vl);if(!good)continue;alignas(64) U v[8];_mm512_store_si512(v,p);while(good){int j=__builtin_ctz((unsigned)good);good&=good-1;int z=w+v[j];if(z<=target||z<best.load(std::memory_order_relaxed))witness(am|(U(B.mask[b+j])<<B.off),z);}
 }
 for(;b<nb;b++){int p=__builtin_popcountll(a0^B.x[0][b])+__builtin_popcountll(a1^B.x[1][b]);if(p>lim)continue;p+=__builtin_popcountll(a2^B.x[2][b])+__builtin_popcountll(a3^B.x[3][b]);if(p<=lim&&(w+p<=target||w+p<best.load(std::memory_order_relaxed)))witness(am|(U(B.mask[b])<<B.off),w+p);}
}}
int main(int argc,char**argv){init();std::vector<int> pos(K);for(int i=0;i<K;i++)pos[i]=i;int random_seed=argc>4?atoi(argv[4]):0;if(random_seed){std::vector<int> all(N);for(int i=0;i<N;i++)all[i]=i;std::mt19937 rng(random_seed);for(;;){std::shuffle(all.begin(),all.end(),rng);std::copy(all.begin(),all.begin()+K,pos.begin());try{systematic(pos);break;}catch(...){} }}else systematic(pos);int lo=argc>1?atoi(argv[1]):1,hi=argc>2?atoi(argv[2]):7;target=argc>3?atoi(argv[3]):256;collect=target<256;best=target<256?target+1:256;std::cout<<"START info_seed="<<random_seed<<" range="<<lo<<".."<<hi<<" target="<<target<<" threads="<<omp_get_max_threads()<<"\n";U count=0;auto t0=std::chrono::steady_clock::now();for(int w=lo;w<=hi;w++){for(int i=0;i<=w;i++){int j=w-i;if(i>28||j>29)continue;auto A=makeList(0,28,i),B=makeList(28,29,j);U pairs=A.size()*B.size();if(A.size()<B.size())std::swap(A,B);pairsearch(A,B,w);count+=pairs;auto t1=std::chrono::steady_clock::now();std::cout<<"DONE w="<<w<<" i="<<i<<" j="<<j<<" pairs="<<pairs<<" count="<<count<<" best="<<best<<" hits="<<hitcount<<" seconds="<<std::chrono::duration<double>(t1-t0).count()<<"\n";std::cout.flush();}}U expected=0;for(int w=lo;w<=hi;w++)expected+=choose(K,w);assert(count==expected);std::cout<<"COMPLETE count="<<count<<" best="<<best<<" hits="<<hitcount<<"\n";}
