// Independent degree-11 overlap census. Agent48, 2026-12-06.
// Compile: g++ -O3 -march=native -fopenmp -std=c++20 overlap11.cpp -o overlap11
// Modes: generate <file>, search <file> [threads], quick <file>.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <fstream>
#include <iostream>
#include <limits>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <vector>
#include <chrono>
#include <atomic>
#include <immintrin.h>
#include <omp.h>
using namespace std;
using u64=uint64_t;
constexpr unsigned D=11, Q=1<<D, N=Q-1, F=2071; // x^11+x^4+x^2+x+1
constexpr int ORBS=341, WORDS=6;
using Mask=array<u64,WORDS>;
struct Row { Mask mask; array<uint16_t,4> basis; uint16_t weight; };
static_assert(sizeof(Row)==64);
int lg[Q], expo[N], klass[Q], orbLog[N], pairSum[Q/2], pairMin[Q/2];
int sqClass[ORBS];
int degree(unsigned a){return a?31-__builtin_clz(a):-1;}
unsigned rempoly(unsigned a,unsigned b){while(degree(a)>=degree(b)) a^=b<<(degree(a)-degree(b));return a;}
unsigned mul(unsigned a,unsigned b){unsigned c=0;while(b){if(b&1)c^=a;b>>=1;a<<=1;if(a&Q)a^=F;}return c;}
unsigned powf(unsigned a,unsigned e){unsigned r=1;while(e){if(e&1)r=mul(r,a);a=mul(a,a);e>>=1;}return r;}
unsigned inv(unsigned a){assert(a);return powf(a,Q-2);}
unsigned jinvariant(unsigned a){assert(a>=2&&a<Q);unsigned z=mul(a,a^1),w=z^1;return mul(mul(mul(w,w),w),inv(mul(z,z)));}
void setup(){
 for(int d=1;d<=5;++d)for(unsigned g=1u<<d;g<1u<<(d+1);++g)assert(rempoly(F,g)!=0);
 int prim=2;while(powf(prim,N/23)==1||powf(prim,N/89)==1)++prim;
 fill(lg,lg+Q,-1);unsigned x=1;for(int e=0;e<N;++e){assert(lg[x]<0);lg[x]=e;expo[e]=x;x=mul(x,prim);}assert(x==1);
 // j=(x^2+x+1)^3/(x^2+x)^2 classifies the six projective-line ratios.
 map<unsigned,vector<int>> byJ;
 for(int a=2;a<Q;++a)byJ[jinvariant(a)].push_back(a);
 assert(byJ.size()==ORBS);for(auto &[j,arr]:byJ)assert(arr.size()==6);
 // Label the 31 length-11 Frobenius cycles as phase*31+cycle.
 int cycles=0;map<unsigned,int> jcls;
 for(auto &[j,arr]:byJ){if(jcls.count(j))continue;unsigned y=j;for(int i=0;i<11;++i){assert(byJ.count(y)&&!jcls.count(y));jcls[y]=31*i+cycles;y=mul(y,y);}assert(y==j);++cycles;}
 assert(cycles==31);
 fill(klass,klass+Q,-1);
 for(auto &[j,arr]:byJ){int c=jcls[j];for(int a:arr)klass[a]=c;sqClass[c]=jcls[mul(j,j)];assert(sqClass[c]==(c+31)%ORBS);}
 for(int a=2;a<Q;++a){int c=klass[a];assert(c==klass[a^1]&&c==klass[inv(a)]);}
 orbLog[0]=-1;for(int e=1;e<N;++e)orbLog[e]=klass[expo[e]];
 pairSum[0]=0;pairMin[0]=N;
 for(int i=1;i<Q/2;++i){int u=lg[2*i],v=lg[2*i+1];pairSum[i]=u+v;pairMin[i]=min((31*u)%N,(31*v)%N);assert(pairMin[i]>0);}
 cerr<<"Field modulus "<<F<<", primitive "<<prim<<", 31 Frobenius cycles of ratio classes\n";
}
int pop(Mask const &m){int p=0;for(auto x:m)p+=__builtin_popcountll(x);return p;}
int common(Mask const &a,Mask const &b){int p=0;for(int i=0;i<WORDS;++i)p+=__builtin_popcountll(a[i]&b[i]);return p;}
void put(Mask &m,int c){assert(c>=0&&c<ORBS);m[c/64]|=1ull<<(c%64);}
bool ltMask(Mask const&a,Mask const&b){for(int i=WORDS-1;i>=0;--i){if(a[i]!=b[i])return a[i]<b[i];}return false;}
Mask rot(Mask const&m){ // cyclic left shift 31 in exactly 341 bits
 Mask r{};for(int i=WORDS-1;i>=0;--i){r[i]=m[i]<<31;if(i)r[i]|=m[i-1]>>33;}
 // 341-31 = 310 = 4*64+54; high 31 bits wrap to positions 0..30
 r[0]|=(m[4]>>54)|(m[5]<<10);r[0]&=~0ull;
 r[5]&=(1ull<<(ORBS-320))-1;return r;
}
Mask canonical(Mask m){Mask best=m;for(int i=1;i<11;++i){m=rot(m);if(ltMask(m,best))best=m;}return best;}
Mask literalMask(array<uint16_t,4>const &b){int el[32],ls[32];el[0]=0;el[1]=1;for(int j=0;j<4;++j)for(int i=0;i<(2<<j);++i)el[i+(2<<j)]=el[i]^b[j];for(int i=1;i<32;++i){assert(el[i]);ls[i]=lg[el[i]];}Mask m{};for(int i=1;i<32;++i)for(int j=i+1;j<32;++j){int k=ls[i]-ls[j];if(k<0)k+=N;put(m,orbLog[k]);}return m;}
array<int,32> elements(Row const &r){array<int,32> e{};e[1]=1;for(int j=0;j<4;++j)for(int i=0;i<(2<<j);++i)e[i+(2<<j)]=e[i]^r.basis[j];return e;}
void show(Row const &r){cerr<<" basis 1";for(int x:r.basis)cerr<<","<<x;cerr<<" ("<<r.weight<<" classes)";}
struct Task{array<int,4> p;int firstRow;};
vector<int> rowopts(int p,int piv){vector<int>r{1<<p};for(int j=p+1;j<10;++j)if(!(piv>>j&1)){int len=r.size();for(int i=0;i<len;++i)r.push_back(r[i]|(1<<j));}return r;}
void generate(string file){
 // Enumerate each normalized space by its four unique RREF quotient rows.
 vector<Task> tasks;for(int a=0;a<10;++a)for(int b=a+1;b<10;++b)for(int c=b+1;c<10;++c)for(int d=c+1;d<10;++d){int piv=(1<<a)|(1<<b)|(1<<c)|(1<<d);for(int x:rowopts(a,piv))tasks.push_back({{a,b,c,d},x});}
 cerr<<"RREF tasks "<<tasks.size()<<"\n";
 vector<vector<Row>> per(omp_get_max_threads());vector<uint64_t> seen(omp_get_max_threads());
 atomic<int> done(0);
 #pragma omp parallel for schedule(dynamic,8)
 for(int task=0;task<(int)tasks.size();++task){
  int tid=omp_get_thread_num();auto &out=per[tid];auto t=tasks[task];int piv=0;for(int p:t.p)piv|=1<<p;
  auto bs=rowopts(t.p[1],piv),cs=rowopts(t.p[2],piv),ds=rowopts(t.p[3],piv);int a=t.firstRow;
  uint64_t cnt=0;
  for(int b:bs){int v2[4]={0,a,b,a^b};for(int c:cs){int v3[8];int S=0,M=N;for(int i=0;i<4;++i){v3[i]=v2[i];v3[i+4]=v2[i]^c;S+=pairSum[v3[i]]+pairSum[v3[i+4]];M=min(M,min(pairMin[v3[i]],pairMin[v3[i+4]]));}
   for(int d:ds){int s=S,m=M;for(int i=0;i<8;++i){int z=v3[i]^d;s+=pairSum[z];m=min(m,pairMin[z]);}++cnt;
    // log(product A*) is least over the 31 normalized scalar translates
    // iff s mod N < every positive 31*log(a) mod N for a in A*.
    if(s%N>=m)continue;
    Row r{};r.basis={uint16_t(2*a),uint16_t(2*b),uint16_t(2*c),uint16_t(2*d)};r.mask=literalMask(r.basis);r.weight=pop(r.mask);out.push_back(r);
   }
  }}
  seen[tid]+=cnt;int num=++done;if(num%500==0)cerr<<"tasks "<<num<<"/"<<tasks.size()<<"\n";
 }
 uint64_t total=accumulate(seen.begin(),seen.end(),uint64_t(0));assert(total==53743987);
 vector<Row> rows;size_t sz=0;for(auto &v:per)sz+=v.size();rows.reserve(sz);for(auto &v:per){rows.insert(rows.end(),v.begin(),v.end());vector<Row>().swap(v);}assert(rows.size()==1733677);
 // Deterministic sorting by canonical Frobenius mask, then actual mask and basis.
 vector<pair<Mask,uint32_t>> order;order.reserve(rows.size());
 for(uint32_t i=0;i<rows.size();++i)order.push_back({canonical(rows[i].mask),i});
 sort(order.begin(),order.end(),[&](auto &a,auto &b){if(a.first!=b.first)return ltMask(a.first,b.first);auto &x=rows[a.second],&y=rows[b.second];if(x.mask!=y.mask)return ltMask(x.mask,y.mask);return x.basis<y.basis;});
 vector<Row> sorted;sorted.reserve(rows.size());map<int,uint64_t> hist;int families=0,distinct=0,dup=0;Mask old{},oldactual{};int famsize=0;vector<int> fsizes;
 for(auto &p:order){auto r=rows[p.second];if(families==0||p.first!=old){if(families)fsizes.push_back(famsize);++families;famsize=0;old=p.first;}++famsize;
  if(sorted.empty()||r.mask!=oldactual||famsize==1)++distinct;else ++dup;oldactual=r.mask;sorted.push_back(r);++hist[r.weight];
 }
 fsizes.push_back(famsize);map<int,int> fhist;for(int x:fsizes)++fhist[x];
 cerr<<"normalized spaces "<<total<<", scalar classes "<<sorted.size()<<", Frobenius mask families "<<families<<", distinct masks "<<distinct<<", duplicates "<<dup<<"\n";
 cerr<<"Family sizes:";for(auto [k,v]:fhist)cerr<<" "<<k<<":"<<v;cerr<<"\nHistogram:";for(auto [k,v]:hist)cerr<<" "<<k<<":"<<v;cerr<<"\n";
 assert(families==157607&&distinct==1733677&&fhist.size()==1&&fhist[11]==157607);
 ofstream out(file,ios::binary);assert(out);out.write((char*)sorted.data(),sorted.size()*sizeof(Row));assert(out);cerr<<"Wrote "<<file<<"\n";
}
vector<Row> readrows(string file){ifstream f(file,ios::binary|ios::ate);assert(f);size_t n=f.tellg();assert(n==1733677*sizeof(Row));f.seekg(0);vector<Row> r(n/sizeof(Row));f.read((char*)r.data(),n);assert(f);return r;}
void quick(string file){auto rows=readrows(file);vector<int> small;for(int i=0;i<(int)rows.size();++i)if(rows[i].weight<=111)small.push_back(i);cerr<<"small masks "<<small.size()<<"\n";int best=1000,ia=-1,ib=-1;uint64_t checks=0;
 for(int a=0;a<(int)rows.size();a+=11){if(rows[a].weight>111)continue;for(int b:small){if(b/11<a/11)continue;int p=common(rows[a].mask,rows[b].mask);++checks;if(p<best){best=p;ia=a;ib=b;cerr<<"quick best "<<best<<" at "<<a<<","<<b;show(rows[a]);show(rows[b]);cerr<<"\n";}}}
 cerr<<"quick checks "<<checks<<" best "<<best<<"\n";
}
struct Query{array<int,6> order;Mask mask;};
struct Hit{int a,b,overlap;};
// Exhaustive direct comparison; the only pruning is the monotone partial
// popcount bound. The simultaneous Frobenius action permits f_A<=f_B.
// This does not use any of the earlier posting-list group filters.
void search(string file,int threshold,bool scalar=false,bool weighted=false){
 auto rows=readrows(file);const int n=rows.size(),nf=n/11;assert(threshold>=0&&threshold<=341);
 vector<Query>qs(nf);for(int i=0;i<nf;++i){auto&m=qs[i];m.mask=rows[11*i].mask;iota(m.order.begin(),m.order.end(),0);sort(m.order.begin(),m.order.end(),[&](int a,int b){return __builtin_popcountll(m.mask[a])>__builtin_popcountll(m.mask[b]);});}
 // Families are sorted by canonical Frobenius ratio mask, with exactly 11
 // distinct members in each family, and its canonical mask first.
 for(int f=0;f<nf;++f){assert(rows[f*11].mask==canonical(rows[f*11].mask));for(int j=1;j<11;++j)assert(canonical(rows[f*11+j].mask)==rows[f*11].mask);if(f)assert(ltMask(rows[(f-1)*11].mask,rows[f*11].mask));}
 vector<array<uint8_t,ORBS>> counts;
 if(weighted){counts.resize(n);
 #pragma omp parallel for schedule(static)
 for(int i=0;i<n;++i){auto e=elements(rows[i]);auto &c=counts[i];c.fill(0);int nn=0;Mask mk{};for(int u=1;u<32;++u)for(int v=u+1;v<32;++v){if(v>=(u^v))continue;int z=lg[e[u]]-lg[e[v]];if(z<0)z+=N;int o=orbLog[z];++c[o];put(mk,o);++nn;}assert(nn==155&&mk==rows[i].mask);}
 cerr<<"Literal two-space multiplicity rows prepared "<<n<<"\n";
 }
 auto measure=[&](int i,int j){if(!weighted)return common(rows[i].mask,rows[j].mask);int s=0;for(int w=0;w<6;++w){u64 x=rows[i].mask[w]&rows[j].mask[w];while(x){int k=64*w+__builtin_ctzll(x);x&=x-1;s+=int(counts[i][k])*counts[j][k];if(s>threshold)return s;}}return s;};
 constexpr int BS=256;
 int blocks=(nf+BS-1)/BS;
 atomic<int> done(0);vector<vector<Hit>> hits(omp_get_max_threads());vector<uint64_t> checked(omp_get_max_threads());auto start=chrono::steady_clock::now();
 #pragma omp parallel for schedule(dynamic,1)
 for(int block=0;block<blocks;++block){
  int lo=block*BS,hi=min(nf,lo+BS),cnt=(hi-lo)*11,pad=(cnt+7)&~7;
  // 6*2824*8 bytes, fits private L2. Unaligned loads are safe and explicit.
  vector<u64> col(6*pad);for(int j=0;j<cnt;++j)for(int w=0;w<6;++w)col[w*pad+j]=rows[11*lo+j].mask[w];
  int tid=omp_get_thread_num();uint64_t tests=0;auto &out=hits[tid];
  for(int f=0;f<hi;++f){
   auto &a=qs[f];int begin=max(0,(f-lo)*11);tests+=cnt-begin;
   if(scalar){for(int j=begin;j<cnt;++j){int k=0;for(int w:a.order){k+=__builtin_popcountll(a.mask[w]&col[w*pad+j]);if(k>threshold)break;}if(k<=threshold){int p=measure(f*11,lo*11+j);if(p<=threshold)out.push_back({f*11,lo*11+j,p});}}continue;}
#if defined(__AVX512VPOPCNTDQ__)
   __m512i aa[6];const u64*cc[6];for(int i=0;i<6;++i){int w=a.order[i];aa[i]=_mm512_set1_epi64(a.mask[w]);cc[i]=col.data()+w*pad;}
   auto t=_mm512_set1_epi64(threshold);
   for(int j=begin&~7;j<cnt;j+=8){
    __m512i s=_mm512_add_epi64(_mm512_popcnt_epi64(_mm512_and_si512(aa[0],_mm512_loadu_si512(cc[0]+j))),_mm512_popcnt_epi64(_mm512_and_si512(aa[1],_mm512_loadu_si512(cc[1]+j))));
    __mmask8 good=_mm512_cmple_epu64_mask(s,t);
    if(!good)continue;
    for(int w=2;w<6&&good;++w){s=_mm512_add_epi64(s,_mm512_popcnt_epi64(_mm512_and_si512(aa[w],_mm512_loadu_si512(cc[w]+j))));good=_mm512_cmple_epu64_mask(s,t);}
    while(good){int k=__builtin_ctz((unsigned)good);good&=good-1;int z=j+k;if(z<begin||z>=cnt)continue;int i=lo*11+z;assert(common(rows[f*11].mask,rows[i].mask)<=threshold);int p=measure(f*11,i);if(p<=threshold)out.push_back({f*11,i,p});}
   }
#else
   for(int j=begin;j<cnt;++j){int k=0;for(int w:a.order){k+=__builtin_popcountll(a.mask[w]&col[w*pad+j]);if(k>threshold)break;}if(k<=threshold){int p=measure(f*11,lo*11+j);if(p<=threshold)out.push_back({f*11,lo*11+j,p});}}
#endif
  }
  checked[tid]+=tests;
  int d=++done;if(d%20==0||d==blocks){double sec=chrono::duration<double>(chrono::steady_clock::now()-start).count();
   #pragma omp critical
   cerr<<"pair blocks "<<d<<"/"<<blocks<<" elapsed "<<sec<<" s\n";
  }
 }
 uint64_t checks=accumulate(checked.begin(),checked.end(),uint64_t(0));assert(checks==uint64_t(11)*nf*(nf+1)/2);
 vector<Hit>all;for(auto &v:hits)all.insert(all.end(),v.begin(),v.end());sort(all.begin(),all.end(),[](auto a,auto b){return tie(a.overlap,a.a,a.b)<tie(b.overlap,b.a,b.b);});
 cerr<<"Exhaustive pair comparisons "<<checks<<", threshold "<<threshold<<", weighted "<<weighted<<", hits "<<all.size()<<"\n";
 map<int,uint64_t>hist;for(auto h:all)++hist[h.overlap];for(auto [k,v]:hist)cerr<<"Overlap "<<k<<" hits "<<v<<"\n";
 for(auto h:all){cerr<<"HIT "<<h.overlap<<" at "<<h.a<<","<<h.b;show(rows[h.a]);show(rows[h.b]);cerr<<"\n";}
 if(all.empty())cerr<<"Minimum at least "<<threshold+1<<"\n";else cerr<<"Exact minimum "<<all[0].overlap<<"\n";
}
int main(int argc,char**argv){assert(argc>=3);setup();string mode=argv[1],file=argv[2];if(mode=="generate")generate(file);else if(mode=="quick")quick(file);else if(mode=="search"||mode=="scalar"||mode=="weighted"){assert(argc>=4);search(file,atoi(argv[3]),mode=="scalar",mode=="weighted");}else {cerr<<"unknown mode\n";return 1;}}
