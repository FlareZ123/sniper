// A19: leading-run membership quotient for reversed FIFO metered parking.
// Exact directed row extrema and exact classical prefix masses, G>=t+1.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <numeric>
#include <string>
#include <unordered_map>
#include <utility>
#include <vector>
#include <omp.h>
using namespace std;
using U=uint64_t;using V=uint16_t;using B=__uint128_t;
constexpr U CAP=8191u<<15; constexpr V TOP=65535; U grid[65536];
inline U val(V x){return grid[x];}
int N,T,L,G;bool upper;
U ways[25][25]{};unsigned ALL;
inline int pc(unsigned x){return __builtin_popcount(x);}
inline int lowbit(unsigned x){assert(x);return __builtin_ctz(x);}
string dec(B x){string s;do{s.push_back('0'+x%10);x/=10;}while(x);reverse(s.begin(),s.end());return s;}
U narrow(B x){assert(x<=UINT64_MAX);return U(x);}
inline U ex(U a,U b){return upper?max(a,b):min(a,b);}
inline U bad(){return upper?0:UINT64_MAX;}
struct Rate{U n=0,d=1;bool valid=false;void put(U a,U b){assert(b);if(!valid||(upper?B(a)*d>B(n)*b:B(a)*d<B(n)*b)){n=a;d=b;valid=true;}}};
using Word=array<uint8_t,24>;
// Base word has one high placeholder L. Its 2^h lead-membership refinements
// occupy a contiguous block, indexed by chronological high bits (oldest bit 0).
U rankbase(const Word&w,int len,unsigned rem,int total){
 U z=0,m=1;int k=pc(rem);
 for(int i=0;i<len;i++){
  int y=w[i],q=total-i-1;
  if(k)z+=m*U(y==L?k:pc(rem&((1u<<y)-1)))*ways[k-1][q];
  if(y==L)m*=2;else{assert(rem&(1u<<y));rem^=1u<<y;k--;}
 }return z;
}
struct Task{Word w{};unsigned rem;int h,len;};
template<class F>void descend(Task&a,int end,F&f){
 if(a.len==end){f(a);return;}
 int i=a.len++;unsigned holes=a.rem;
 while(holes){int y=lowbit(holes);holes&=holes-1;a.w[i]=y;a.rem^=1u<<y;descend(a,end,f);a.rem^=1u<<y;}
 a.w[i]=L;a.h++;descend(a,end,f);a.h--;a.len--;
}
vector<Task> tasks(int len){Task a{};a.rem=ALL;vector<Task>v;auto f=[&](const Task&z){v.push_back(z);};descend(a,min(3,len),f);return v;}
void setup(){for(unsigned i=0;i<65536;i++)grid[i]=U(4096+i%4096)<<(i/4096);ALL=(1u<<L)-1;for(int k=0;k<=L;k++)ways[k][0]=1;for(int d=1;d<=T;d++)for(int k=0;k<=L;k++)ways[k][d]=narrow(B(2)*ways[k][d-1]+(k?B(k)*ways[k-1][d-1]:0));}
// Exact prefix mass. In the high block, the first final vacancy r stays vacant
// throughout the prefix. The r leading positions and the right tail therefore
// form independent local classical parking processes. Only the leading block
// contributes a run extension to the last available low site.
vector<unordered_map<U,U>> bank;
U leadmass(int r,U sig){
 int f[24][24];for(int j=0;j<=r;j++)for(int x=0;x<=r;x++)f[j][x]=1;
 // Product of spill factors (distance+run) associated with each stage.
 // Use uint64 for the factor, since several low marks can share a stage.
 U mul[24][24];for(int j=0;j<=r;j++)for(int x=0;x<=r;x++)mul[j][x]=1;
 for(int d=1;d<=L;d++){int j=(sig>>(4*(d-1)))&15;if(j){assert(j<=r);for(int x=0;x<=r;x++)mul[j][x]*=U(d+x);}}
 unsigned full=(1u<<r)-1;vector<U>a(full+1);a[0]=1;
 for(unsigned m=0;m<full;m++)if(a[m]){
  unsigned holes=full^m;int j=pc(m)+1;
  while(holes){int y=lowbit(holes);holes&=holes-1;unsigned v=m|(1u<<y),z=full^v;int run=z?lowbit(z):r;int gap=(holes?lowbit(holes):r)-y;
   a[v]=narrow(B(a[v])+B(a[m])*gap*mul[j][run]);}
 }return a[full];
}
void prepare_bank(){bank.resize(T+1);for(int r=0;r<=T;r++){
 auto rec=[&](auto&&self,int d0,int j0,int k,U sig)->void{
  assert(bank[r].emplace(sig,leadmass(r,sig)).second);
  if(k==min(L,T-r))return;
  for(int d=d0;d<=L;d++)for(int j=j0;j<=r;j++)self(self,d+1,j,k+1,sig|(U(j)<<(4*(d-1))));
 };rec(rec,1,1,0,0);
 }size_t z=0;for(auto&m:bank)z+=m.size();cerr<<"prefix_bank="<<z<<"\n";
}
U classical(int n,int b){if(!b)return 1;assert(b<=n);B z=n-b+1;for(int j=1;j<b;j++)z*=n+1;return narrow(z);}
// Streaming prefix masses. For each rank, deliver exact mass to a caller.
struct Prefix{
 Prefix(){prepare_bank();}
 template<class F> void enumerate(const F&fn)const{
  auto work=tasks(T);
  #pragma omp parallel
  {
   auto leaf=[&](const Task&a){
    unsigned holes=ALL;int h=0,k=0,dist[24],stage[24];U scalar=1;
    for(int i=0;i<T;i++){
     int y=a.w[i];if(y==L){h++;continue;}
     assert(holes&(1u<<y));holes^=1u<<y;unsigned next=holes&(~0u<<y);int d=(next?lowbit(next):L)-y;
     if(!next&&h){dist[k]=d;stage[k++]=h;}else scalar*=d;
    }
    assert(h==a.h);U base=rankbase(a.w,T,ALL,T);
    for(unsigned m=0;m<(1u<<h);m++){
     int r=pc(m);U s=0,p=scalar;
     for(int i=0;i<k;i++){int j=pc(m&((1u<<stage[i])-1));if(j)s|=U(j)<<(4*(dist[i]-1));else p*=dist[i];}
     U v=narrow(B(p)*bank[r].at(s)*classical(G-r-1,h-r));assert(v);fn(base+m,v);
    }
   };
   #pragma omp for schedule(dynamic,1)
   for(size_t j=0;j<work.size();j++){Task a=work[j];descend(a,T,leaf);}
  }
 }
 B dot(const vector<V>&a)const{
  B sum[64]={},mass[64]={};
  enumerate([&](U i,U m){int j=omp_get_thread_num();assert(j<64);sum[j]+=B(val(a[i]))*m;mass[j]+=m;});
  B z=0,m=0;for(int j=0;j<64;j++){z+=sum[j];m+=mass[j];}assert(m==classical(N,T));return z;
 }
};
struct Stats{Rate rate;V mn=TOP,mx=0;U count=0;};
V quant(U raw,U d){U z=(raw+(upper?d-1:0))/d;assert(z<=CAP&&z>=4096);unsigned e=max(0,63-__builtin_clzll(z)-12);U m=(z+(upper?((U(1)<<e)-1):0))>>e;if(m==8192){m=4096;e++;}assert(e<16&&m>=4096&&m<8192);V x=V(e*4096+m-4096);assert(upper?val(x)*d>=raw:val(x)*d<=raw);return x;}
Stats apply(const vector<V>&a,vector<V>&b,U d,bool dorate){
 auto work=tasks(T-1);Stats result;
 #pragma omp parallel
 {
  Stats st;vector<U>base(1u<<(T-1)),last(base.size());
  auto put=[&](U i,U raw){V v=quant(raw,d);b[i]=v;st.mn=min(st.mn,v);st.mx=max(st.mx,v);st.count++;if(dorate)st.rate.put(raw,val(a[i]));};
  auto leaf=[&](const Task&w){
   int h=w.h;unsigned lim=1u<<h,full=lim-1;int ys[24],gap[24],k=0;U ins[24],pre[24];
   U start=rankbase(w.w,T-1,ALL,T);unsigned holes=w.rem;
   while(holes){int y=lowbit(holes);holes&=holes-1;ys[k]=y;gap[k]=(holes?lowbit(holes):L)-y;ins[k]=start+U(k)*lim;
    pre[k]=U(y)*ways[L-1][T-1]+rankbase(w.w,T-1,ALL^(1u<<y),T-1);k++;}
   U hp=start+U(k)*lim,op=U(L)*(L?ways[L-1][T-1]:0)+2*rankbase(w.w,T-1,ALL,T-1);
   const V*HQ=a.data()+hp,*HP=HQ+lim;
   for(unsigned p=0;p<lim;p++){
    U z=0;for(int j=0;j<k;j++)z+=U(gap[j])*val(a[ins[j]+p]);base[p]=z;last[p]=k?val(a[ins[k-1]+p]):0;
    int r=pc(p);U lo=bad(),ta=bad();unsigned missing=full^p;
    // Extending the leading run: V is the subset of former tail ages
    // now before the first vacancy. Old low: k=|V|. Old tail: the
    // common-completion next-hole length ranges |V|..h+1-r.
    for(unsigned v=missing;;v=(v-1)&missing){
     int e=pc(v),emax=h+1-r;U x=val(HP[p|v]),y=val(HQ[p]);
     lo=ex(lo,U(e+1)*x+U(G-r-e-1)*y);
     ta=ex(ta,U(emax+1)*x+U(G-r-emax-1)*y);
     if(!v)break;
    }
    if(h+1<G-1)ta=ex(ta,lo);
    put(op+2*p,base[p]+U(r)*last[p]+ta); // oldest tail
    for(int j=0;j<k;j++){
     int64_t delta=int64_t(j?val(a[ins[j-1]+p]):0)-val(a[ins[j]+p]);
     int64_t raw=int64_t(base[p]+U(r)*last[p]+lo)+int64_t(gap[j]+(j==k-1?r:0))*delta;
     assert(raw>0);put(pre[j]+p,U(raw)); // oldest low singleton
    }
   }
   // Oldest leading occupant: its site is unknown, but the survivors
   // before it are exactly an arbitrary subset S of the old lead mask.
   // Every arrival branch has the SAME S; high arrivals all become tail.
   for(unsigned p=0;p<lim;p++){
    int r=pc(p)+1;U z=bad();
    for(unsigned s=p;;s=(s-1)&p){z=ex(z,base[s]+U(r)*last[s]+U(G-r)*val(HQ[s]));if(!s)break;}
    put(op+2*p+1,z);
   }
  };
  #pragma omp for schedule(dynamic,1)
  for(size_t j=0;j<work.size();j++){Task w=work[j];descend(w,T-1,leaf);}
  #pragma omp critical
  {result.count+=st.count;result.mn=min(result.mn,st.mn);result.mx=max(result.mx,st.mx);if(st.rate.valid)result.rate.put(st.rate.n,st.rate.d);}
 }
 assert(result.count==a.size());return result;
}
// Independent literal queues. No use of the leading-run row formulas above.
struct Literal{vector<int>q;unsigned occupied;U i,mass;};
U project(const vector<int>&q){Word w{};unsigned m=0;for(int y:q)m|=1u<<y;int r=0;while(m&(1u<<(L+r)))r++;
 unsigned p=0;int h=0;for(int i=0;i<T;i++){int y=q[i];w[i]=min(y,L);if(y>=L){if(y<L+r)p|=1u<<h;h++;}}return rankbase(w,T,ALL,T)+p;}
vector<Literal> literal(const Prefix&P){
 vector<Literal>rows;vector<int>q;vector<U>mass(ways[L][T]);
 auto rec=[&](auto&&self,unsigned m,U wt)->void{
  if(int(q.size())==T){U i=project(q);rows.push_back({q,m,i,wt});mass[i]+=wt;return;}
  unsigned holes=((1u<<N)-1)^m;while(holes){int y=lowbit(holes);holes&=holes-1;int d=(holes?lowbit(holes):N)-y;q.push_back(y);self(self,m|(1u<<y),wt*d);q.pop_back();}
 };rec(rec,0,1);P.enumerate([&](U i,U m){assert(mass[i]==m);});return rows;
}
void check(const vector<Literal>&rows,const vector<V>&a,const vector<V>&b,U d,const Stats&st){
 vector<U>raw(a.size(),bad());for(auto&r:rows){U z=0;for(int x=0;x<N;x++){int y=x;while(y>=0&&(r.occupied&(1u<<y)))y--;if(y<0)continue;auto q=r.q;rotate(q.begin(),q.begin()+1,q.end());q.back()=y;z+=val(a[project(q)]);}raw[r.i]=ex(raw[r.i],z);}
 Rate rr;for(size_t i=0;i<a.size();i++){assert(raw[i]!=bad());assert(b[i]==quant(raw[i],d));rr.put(raw[i],val(a[i]));}if(st.rate.valid)assert(B(rr.n)*st.rate.d==B(st.rate.n)*rr.d);
}
int main(int argc,char**argv){
 // n t L upper horizons threads [rateEvery=1] [randomOracle=0]
 assert(argc>=7);N=atoi(argv[1]);T=atoi(argv[2]);L=atoi(argv[3]);G=N-L;upper=atoi(argv[4]);int H=atoi(argv[5]);omp_set_num_threads(atoi(argv[6]));int rateEvery=argc>7?atoi(argv[7]):1;bool rnd=argc>8&&atoi(argv[8]);
 assert(N<=24&&T>=1&&T<=12&&L>=0&&L<=15&&G>=T+1&&H>0&&rateEvery>0&&(!rnd||N<=8));setup();cout<<"META n="<<N<<" t="<<T<<" L="<<L<<" upper="<<upper<<" states="<<ways[L][T]<<" cap="<<CAP<<"\n"<<flush;
 Prefix P;vector<V>a(ways[L][T],TOP),b(a.size());vector<Literal>rows;if(N<=8)rows=literal(P);
 if(rnd){U s=1234567;for(V&x:a){s=s*6364136223846793005ull+1;x=quant(CAP/4+(s>>33)% (CAP/2),1);}}
 U mx=val(*max_element(a.begin(),a.end()));double start=omp_get_wtime();
 for(int h=0;h<H;h++){
  U d=(U(N)*mx+CAP-1)/CAP;B dot=(h<35||h%5==0||h==H-1||!rows.empty())?P.dot(a):0;auto st=apply(a,b,d,h%rateEvery==0||!rows.empty());
  if(!rows.empty())check(rows,a,b,d,st);
  cout<<"ROW "<<h<<' '<<d<<' '<<dec(dot)<<' '<<st.rate.n<<' '<<st.rate.d<<' '<<val(st.mn)<<' '<<val(st.mx)<<" sec="<<omp_get_wtime()-start<<"\n"<<flush;
  a.swap(b);mx=val(st.mx);
 }
 if(!rows.empty())cout<<"LITERAL_ORACLE PASS queues="<<rows.size()<<" rounds="<<H<<"\n";
}
