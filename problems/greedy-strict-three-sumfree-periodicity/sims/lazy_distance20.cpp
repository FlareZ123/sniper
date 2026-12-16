// Exact strict-three-sumfree generator using doubling and lazy forbidden distances.
// Agent 20, 2026-12-12. C++20, OpenMP optional.
#include <algorithm>
#include <bit>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <fstream>
#include <iostream>
#include <limits>
#include <numeric>
#include <stdexcept>
#include <string>
#include <vector>
#ifdef _OPENMP
#include <omp.h>
#endif
using U=uint32_t;using W=uint64_t;using Z=size_t;
constexpr U MOD=3221225473U, ROOT=5;
static inline U add(U a,U b){W t=W(a)+b;return U(t>=MOD?t-MOD:t);}
static inline U sub(U a,U b){return a>=b?a-b:U(W(a)+MOD-b);}
static inline U mul(U a,U b){return U(W(a)*b%MOD);}
static U powmod(U a,W b){U s=1;for(;b;b>>=1,a=mul(a,a))if(b&1)s=mul(s,a);return s;}
static double secs(){using namespace std::chrono;return duration<double>(steady_clock::now().time_since_epoch()).count();}
static void req(bool b,const char*s){if(!b)throw std::runtime_error(s);}
struct Bits{
 Z n;std::vector<W> w;
 explicit Bits(Z n=0):n(n),w((n+63)/64){}
 bool get(Z i)const{return i<n&&((w[i>>6]>>(i&63))&1);}
 void set(Z i){assert(i<n);w[i>>6]|=W(1)<<(i&63);}
 Z count() const {Z t=0;for(W a:w)t+=std::popcount(a);return t;}
 void shift_or(const Bits& b,Z d,Z src_end,Z dst_end){
  if(d>=dst_end||!src_end)return;
  src_end=std::min(src_end,dst_end-d);Z q=d>>6,r=d&63,m=(src_end+63)/64;
  Z e=std::min(m+(r!=0),(dst_end+63)/64-q);if(!e)return; W* t=w.data()+q;const W* s=b.w.data();
  if(!r){for(Z i=0;i<e;i++)t[i]|=s[i];}
  else{t[0]|=s[0]<<r;Z k=std::min(e,m);for(Z i=1;i<k;i++)t[i]|=(s[i]<<r)|(s[i-1]>>(64-r));if(e>m)t[m]|=s[m-1]>>(64-r);}
 }
};
// Input/output in natural coefficient order; forward transforms to bit-reversed frequency order.
// The two scalar prime/root checks plus the Lucas criterion certify MOD's primality.
struct NTT{
 Z n;std::vector<U> roots;U invn;
 explicit NTT(Z n):n(n),roots(n/2),invn(powmod(U(n),MOD-2)){
  req(n>=2&&std::has_single_bit(n)&&n<=Z(1)<<30,"bad transform size");
  req(powmod(ROOT,MOD-1)==1&&std::gcd(sub(powmod(ROOT,(MOD-1)/2),1),MOD)==1&&std::gcd(sub(powmod(ROOT,(MOD-1)/3),1),MOD)==1,"bad modulus/root");
  U r=powmod(ROOT,(MOD-1)/n);req(powmod(r,n/2)==MOD-1,"wrong root");
  roots[0]=1;for(Z i=1;i<n/2;i++)roots[i]=mul(roots[i-1],r);
 }
 void forward(std::vector<U>&a)const{
  U* A=a.data();const U* R=roots.data();
  // Flatten the butterfly grid; use a fixed number of tiles so large stages parallelize.
  for(Z h=n/2,step=1;h;h>>=1,step<<=1){
   #pragma omp parallel for schedule(static) if(n>=262144)
   for(Z t=0;t<n/2;t++){
    Z j=t&(h-1),i=((t-j)<<1)+j;U u=A[i],v=A[i+h];A[i]=add(u,v);A[i+h]=mul(sub(u,v),R[j*step]);
   }
  }
 }
 void inverse(std::vector<U>&a)const{
  U* A=a.data();const U* R=roots.data();
  for(Z h=1,step=n/2;h<n;h<<=1,step>>=1){
   #pragma omp parallel for schedule(static) if(n>=262144)
   for(Z t=0;t<n/2;t++){
    Z j=t&(h-1),i=((t-j)<<1)+j;U u=A[i],v=mul(A[i+h],j?MOD-R[n/2-j*step]:1);A[i]=add(u,v);A[i+h]=sub(u,v);
   }
  }
  #pragma omp parallel for schedule(static) if(n>=262144)
  for(Z i=0;i<n;i++)A[i]=mul(A[i],invn);
 }
};
Bits initial(Z n,U f,U g,U h){Bits A(n),P(n),T(n);Z last=0;
 for(Z i=1;i<n;i++)if(i==f||i==g||i==h||(i>h&&!T.get(i))){
  T.shift_or(P,i,2*last+1,n);P.shift_or(A,i,last+1,n>i+1?n-i-1:0);A.set(i);last=i;
 }
 return A;
}
struct Dist{Z words;U rem;};
// Exact greedy independent-set recurrence with only selected valid forbidden distances.
Bits candidate(const Bits& oldmask, const std::vector<U>& lag){Z L=oldmask.n;Bits A(L);W small=0;std::vector<Dist> big;
 for(U d:lag){if(d<64)small|=W(1)<<d;else big.push_back({d>>6,d&63});}
 for(Z q=0;q<A.w.size();q++){
  W blocked=oldmask.w[q];if(q){W prev=A.w[q-1],s=small;while(s){U d=std::countr_zero(s);s&=s-1;blocked|=prev>>(64-d);}}
  for(Dist d:big){if(q<d.words)break;Z i=q-d.words;blocked|=A.w[i]<<d.rem;if(d.rem&&i)blocked|=A.w[i-1]>>(64-d.rem);}
  W y=0;while(~blocked){U j=std::countr_zero(~blocked);W bit=W(1)<<j;y|=bit;blocked|=bit|(small<<j);}A.w[q]=y;
 }
 if(L%64)A.w.back()&=(W(1)<<(L%64))-1;
 return A;
}
// Correlation at a positive d<L, no wrap since N=2L. Exact count <=L<MOD.
void correlation(const NTT&ntt,const Bits&A,std::vector<U>&F){Z n=ntt.n,L=A.n;req(n==2*L,"bad correlation size");
 #pragma omp parallel for schedule(static) if(n>=262144)
 for(Z i=0;i<n;i++)F[i]=A.get(i);
 ntt.forward(F);
 // bit-reversed index of -k is obtained by complementing all bits below
 // the highest set bit of the bit-reversed index of k.
 F[0]=mul(F[0],F[0]);F[1]=mul(F[1],F[1]);
 for(Z b=2;b<n;b<<=1){
  #pragma omp parallel for schedule(static) if(b>=262144)
  for(Z i=b;i<b+b/2;i++){Z j=3*b-1-i;U p=mul(F[i],F[j]);F[i]=F[j]=p;}
 }
 ntt.inverse(F);
}
static void save(const Bits&A,U f,U g,U h,const std::string&file){
 std::ofstream out(file+".tmp",std::ios::binary|std::ios::trunc);req(bool(out),"open output");
 W magic=0x323041334d555346ULL,N=A.n,seed[]={f,g,h};out.write((char*)&magic,8);out.write((char*)&N,8);out.write((char*)seed,24);out.write((char*)A.w.data(),8*A.w.size());out.close();req(bool(out),"write output");req(!std::rename((file+".tmp").c_str(),file.c_str()),"rename output");
}
Bits load(const std::string&file,U f,U g,U h){std::ifstream in(file,std::ios::binary);if(!in)return Bits();W magic,N,seed[3];in.read((char*)&magic,8);in.read((char*)&N,8);in.read((char*)seed,24);req(bool(in)&&magic==0x323041334d555346ULL&&seed[0]==f&&seed[1]==g&&seed[2]==h&&N>=64&&std::has_single_bit(N),"bad checkpoint");Bits A(N);in.read((char*)A.w.data(),8*A.w.size());req(bool(in)&&in.peek()==EOF,"bad checkpoint length");return A;}
// Add selected true distances, preferring small ones and frequent conflicts.
Z learn(const Bits& pairs,const std::vector<U>& F,std::vector<U>& lag,Z batch){
 Z bad=0;std::vector<U> small;std::vector<std::pair<U,U>> top;
 // A deterministic heap of largest conflict counts, ties favor smaller d.
 auto cmp=[](auto a,auto b){return a.first>b.first||(a.first==b.first&&a.second<b.second);};
 for(Z d=1;d<pairs.n;d++)if(pairs.get(d)&&F[d]){
  ++bad;if(small.size()<batch)small.push_back(U(d));std::pair<U,U> t={F[d],U(d)};
  if(top.size()<batch){top.push_back(t);std::push_heap(top.begin(),top.end(),cmp);}else if(cmp(t,top.front())){std::pop_heap(top.begin(),top.end(),cmp);top.back()=t;std::push_heap(top.begin(),top.end(),cmp);}
 }
 if(bad){for(U d:small)lag.push_back(d);for(auto p:top)lag.push_back(p.second);std::sort(lag.begin(),lag.end());lag.erase(std::unique(lag.begin(),lag.end()),lag.end());}
 return bad;
}
Bits extend(const Bits&A,std::vector<U>&lag,Z batch=8){Z L=A.n,N=2*L;req(L>=64&&N<=Z(1)<<30,"extension size");double t=secs();
 NTT ntt(N);std::vector<U> F(N),B(N);Bits pairs(L),oldmask(L);
 #pragma omp parallel for schedule(static) if(N>=262144)
 for(Z i=0;i<L;i++)F[i]=A.get(i);
 ntt.forward(F);
 #pragma omp parallel for schedule(static) if(N>=262144)
 for(Z i=0;i<N;i++)B[i]=mul(F[i],F[i]);
 ntt.inverse(B);
 // capped distinct unordered pair counts. A*A has no wrap (degree <2L).
 #pragma omp parallel for schedule(static) if(N>=262144)
 for(Z i=0;i<N;i++){U diag=(i%2==0&&A.get(i/2));U b=B[i];if(b<diag||((b-diag)&1))std::abort();B[i]=std::min(U(2),(b-diag)/2);}
 for(Z i=1;i<L;i++)if(B[i])pairs.set(i);
 // A*cap(P2) - A*A(x^2) + A(x^3): positive iff a distinct triple.
 // Cyclic wrap of degree <3L lies below L, irrelevant to the upper half.
 ntt.forward(B);
 #pragma omp parallel for schedule(static) if(N>=262144)
 for(Z i=0;i<N;i++)B[i]=mul(F[i],sub(B[i],F[i>>1]));
 ntt.inverse(B);
 for(Z i=L;i<N;i++){U c=add(B[i],U(i%3==0&&A.get(i/3)));req(c<=2*A.n,"capped triple count outside bound");if(c)oldmask.set(i-L);}
 std::vector<U>().swap(B);
 lag.erase(std::remove_if(lag.begin(),lag.end(),[&](U d){return !pairs.get(d);}),lag.end());
 for(Z d=1;d<std::min<Z>(L,256);d++)if(pairs.get(d))lag.push_back(U(d));std::sort(lag.begin(),lag.end());lag.erase(std::unique(lag.begin(),lag.end()),lag.end());
 std::fprintf(stderr,"L=%zu oldmask=%zu/%zu oldprep=%.3fs initial_lags=%zu\n",L,oldmask.count(),L,secs()-t,lag.size());
 Bits tail;Z rounds=0;for(;;){double t1=secs();tail=candidate(oldmask,lag);double t2=secs();correlation(ntt,tail,F);Z before=lag.size(),bad=learn(pairs,F,lag,batch);
  std::fprintf(stderr,"  round=%zu count=%zu bad=%zu lags=%zu +%zu gen=%.3fs verify=%.3fs\n",++rounds,tail.count(),bad,lag.size(),lag.size()-before,t2-t1,secs()-t2);
  if(!bad)break;req(lag.size()>before,"no progress learning distances");
 }
 Bits out(N);std::copy(A.w.begin(),A.w.end(),out.w.begin());std::copy(tail.w.begin(),tail.w.end(),out.w.begin()+A.w.size());
 std::fprintf(stderr,"N=%zu exact count=%zu rounds=%zu total=%.3fs\n",N,out.count(),rounds,secs()-t);return out;
}
// Last position x with A[x] != A[x+P], exact word-wise scan.
Z last_mismatch(const Bits&A,U P){Z N=A.n,limit=N-P,q=P>>6,r=P&63;req(P&&P<N,"bad period");for(Z i=(limit+63)/64;i-->0;){W rhs=A.w[i+q]>>r;if(r&&i+q+1<A.w.size())rhs|=A.w[i+q+1]<<(64-r);W diff=A.w[i]^rhs;Z left=limit-i*64;if(left<64)diff&=(W(1)<<left)-1;if(diff)return i*64+(63-std::countl_zero(diff));}return 0;}
// All possible periods satisfying the source's six-block + 2K criterion
// are represented among the suffix Z candidates (at least three gap repeats).
// The gap mismatch gives a lower bound on the characteristic preperiod;
// only promising periods need the full exact bitset mismatch scan.
bool periods(const Bits&A){Z n=A.n;std::vector<U> a;a.reserve(A.count());for(Z w=0;w<A.w.size();w++){W v=A.w[w];while(v){U r=std::countr_zero(v);v&=v-1;a.push_back(U(w*64+r));}}if(a.size()<6)return false;
 Z m=a.size()-1;std::vector<U> z(m);auto d=[&](Z i){return a[m-i]-a[m-i-1];};Z l=0,r=0,best=0,bestz=0,bestlen=0,eligible=0;
 for(Z i=1;i<=m/3;i++){if(i<r)z[i]=std::min<Z>(r-i,z[i-l]);while(i+z[i]<m&&d(z[i])==d(i+z[i]))z[i]++;if(i+z[i]>r)l=i,r=i+z[i];if(z[i]<2*i)continue;
  U P=a.back()-a[a.size()-1-i];Z len=a.back()-a[m-i-z[i]];
  if(len>bestlen)best=i,bestz=z[i],bestlen=len;
  Z Klo=0;if(i+z[i]<m){Z u=a[m-z[i]-1],v=a[m-i-z[i]-1];Klo=std::max(v,u>=P?u-P:Z(0));}
  if(3*W(Klo)+6*W(P)>n-1)continue;++eligible;Z K=last_mismatch(A,P),Q=(n-1-K)/P;
  if(Q>=6&&(Q-6)*W(P)>=2*W(K)){
   bool nonnull=false;for(Z x=K+1;x<=K+P;++x)if(A.get(x)){nonnull=true;break;}if(!nonnull)continue;
   std::fprintf(stderr,"PERIOD CERTIFICATE: gap=%zu P=%u K=%zu Q=%zu strict lemma=PASS\n",i,P,K,Q);return true;
  }
 }
 if(best){U P=a.back()-a[a.size()-1-best];Z K=last_mismatch(A,P),Q=(n-1-K)/P;std::fprintf(stderr,"period search: longest repeated gap suffix candidate gap=%zu P=%u K=%zu Q=%zu z=%zu len=%zu; no certificate (%zu eligible)\n",best,P,K,Q,bestz,bestlen,eligible);}
 else std::fprintf(stderr,"period search: no suffix of 3 or more equal nonempty gap blocks\n");return false;
}
int main(int argc,char**argv){try{
 if(argc<6){std::fprintf(stderr,"usage: fast3 f g h log2N checkpoint.bin [log2initial=16] [batch=8]\n");return 2;}
 U f=std::stoul(argv[1]),g=std::stoul(argv[2]),h=std::stoul(argv[3]);U logn=std::stoul(argv[4]),log0=argc>6?std::stoul(argv[6]):16;Z batch=argc>7?std::stoul(argv[7]):8;req(0<f&&f<g&&g<h&&logn<=30&&log0<=logn&&log0>=6&&h<(Z(1)<<log0)&&batch,"invalid args");Z target=Z(1)<<logn;std::string file=argv[5];Bits A=load(file,f,g,h);if(!A.n){A=initial(Z(1)<<log0,f,g,h);save(A,f,g,h,file);}req(A.n<=target,"checkpoint exceeds target");std::vector<U> lag;
 for(;A.n<target;){A=extend(A,lag,batch);save(A,f,g,h,file);if(periods(A))break;}
 periods(A);std::printf("complete %u,%u,%u N=%zu count=%zu\n",f,g,h,A.n,A.count());return 0;
 }catch(const std::exception&e){std::fprintf(stderr,"error: %s\n",e.what());return 1;}}
