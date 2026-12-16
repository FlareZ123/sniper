// Exact compressed-series finite subdivision certificates.
// Builds on the independent scalar/census code; all pruning is integer-certified.
#define main scalar_main
#include "CorankCoreScalar11.cpp"
#undef main
#include <map>
#include <set>
using Poly=vector<i64>;
struct Term{u64 key;i64 c;};
static constexpr unsigned EX_BITS=16;
static constexpr u64 EX_MASK=(1u<<EX_BITS)-1;
static constexpr unsigned PS=60;
static constexpr u64 PScale=(1ULL<<PS);
static constexpr int MAXEXP=512;
struct PC {int n,d;array<u64,MAXEXP+1> w;u128 tail_limit;PC(int N,int D,int an,int ad):n(N),d(D){
 cpp_int x=PScale,y=1;for(int e=0;e<=MAXEXP;e++){w[e]=((x+y-1)/y).convert_to<u64>();x*=d;y*=n;}
 tail_limit=u128(PScale)*an/(2*ad);
 assert(cpp_int(1<<8)*powi(3,MAXM)*PScale < (cpp_int(1)<<128));
}};
static inline int exponent(const Term& t){return t.key&EX_MASK;}
static inline uint32_t maskof(const Term& t){return t.key>>EX_BITS;}
static inline u64 mag(i64 c){return c<0?u64(-c):u64(c);}
using Coeff=array<int32_t,9>;
struct ResidScratch{vector<uint16_t> cnt;vector<Coeff> coeff;vector<uint8_t> lo,hi;};
static vector<Term> polynomial(const Code& c,ResidScratch& b){
 int m=c.m,k=c.k;size_t N=1u<<m;b.cnt.assign(N,0);b.coeff.resize(N);
 for(auto x:c.cycles)b.cnt[x]=1;
 for(size_t step=1;step<N;step*=2)for(size_t i=0;i<N;i+=2*step){uint16_t*a=b.cnt.data()+i;
  #pragma omp simd
  for(size_t j=0;j<step;j++)a[step+j]+=a[j];
 }
 Coeff binom[257]{};for(int d=0;d<=k;d++){int x=1;for(int j=0;j<=d;j++){binom[1<<d][j]=x;x=x*(d-j)/(j+1);}}
 for(size_t i=0;i<N;i++){assert(b.cnt[i]>0&&(b.cnt[i]&(b.cnt[i]-1))==0);b.coeff[i]=binom[b.cnt[i]];}
 // Each intermediate coefficient <= 2^m binom(k,floor(k/2)) <= 2^21*70.
 static_assert((1LL<<MAXM)*70<INT32_MAX);
 for(size_t step=1;step<N;step*=2)for(size_t i=0;i<N;i+=2*step){
  Coeff* a=b.coeff.data()+i;
  #pragma omp simd collapse(2)
  for(size_t j=0;j<step;j++)for(int l=0;l<9;l++)a[step+j][l]-=a[j][l];
 }
 int h=m/2;uint32_t cut=(1u<<h)-1;b.lo.resize(1u<<h);b.hi.resize(1u<<(m-h));b.lo[0]=b.hi[0]=0;
 for(uint32_t s=1;s<b.lo.size();s++)b.lo[s]=b.lo[s&(s-1)]+c.weight[low(s)];
 for(uint32_t s=1;s<b.hi.size();s++)b.hi[s]=b.hi[s&(s-1)]+c.weight[h+low(s)];
 vector<Term> T;assert(b.coeff[0][0]==1);
 for(uint32_t s=1;s<N;s++){
  int len=b.lo[s&cut]+b.hi[s>>h];int d=low(b.cnt[s]);
  for(int j=k;j>=0;j--)if(auto v=b.coeff[s][j];v){
   assert(len>j);assert(((d+j)%2==0)==(v>0)); // independently confirm sign lemma
   T.push_back({(u64(s)<<EX_BITS)|u64(len-j),v});
  }
 }
 assert(is_sorted(T.begin(),T.end(),[](auto a,auto b){return a.key<b.key;}));return T;
}
static u128 norm(const vector<Term>& T,const PC& p,uint32_t bit=0,int delta=0){
 u128 sum=0;for(auto t:T){int e=exponent(t)+((maskof(t)&bit)?delta:0);assert(e<=MAXEXP);sum+=u128(mag(t.c))*p.w[e];}return sum;
}
static vector<Term> assign(const vector<Term>& T,uint32_t bit,int d,int x){
 u64 bk=u64(bit)<<EX_BITS;int sgn=x%2?-1:1;vector<Term> out;out.reserve(T.size());size_t i=0,j=0;
 auto seek0=[&]{while(i<T.size()&&(T[i].key&bk))i++;};auto seek1=[&]{while(j<T.size()&&!(T[j].key&bk))j++;};seek0();seek1();
 while(i<T.size()||j<T.size()){
  u64 a=i<T.size()?T[i].key:UINT64_MAX,b=j<T.size()?(T[j].key^bk)+d:UINT64_MAX;
  assert(b==UINT64_MAX||(b>>EX_BITS)==(T[j].key^bk)>>EX_BITS);
  if(a<b){out.push_back(T[i++]);seek0();}else if(b<a){out.push_back({b,sgn*T[j++].c});seek1();}else{auto c=T[i++].c+sgn*T[j++].c;if(c)out.push_back({a,c});seek0();seek1();}
 }
 return out;
}
static cpp_int gcd_big(cpp_int a,cpp_int b){if(a<0)a=-a;if(b<0)b=-b;while(b!=0){cpp_int r=a%b;a=b;b=r;}return a;}
static int schur(const Poly& p,int N,int D){
 int deg=(int)p.size()-1;vector<cpp_int> a(deg+1);cpp_int d=1,n=powi(N,deg);for(int i=0;i<=deg;i++){a[i]=p[i]*n*d;d*=D;if(i<deg)n/=N;}
 while(a.size()>1){auto first=a.front(),last=a.back();cpp_int af=abs(first),al=abs(last);if(al>=af)return al>af?-1:0;size_t d=a.size()-1;vector<cpp_int>b(d);cpp_int g=0;
  for(size_t i=0;i<d;i++){b[i]=first*a[i]-last*a[d-i];g=gcd_big(g,b[i]);}
  assert(g>0);for(auto& x:b)x/=g;a=move(b);
 }
 return a.front()!=0?1:0;
}
struct Result{size_t visits=0,prunes=0,leaves=0;int maxL=0;set<Poly> exceptions;vector<pair<vector<int>,Poly>> bad;};
static Result certify(const Code& c,const PC& p,ResidScratch& b,bool allowK4=false){
 auto T=polynomial(c,b);Result res;res.visits=1;
 if(norm(T,p)<PScale){res.prunes=1;return res;}
 int m=c.m;
 // Exact histogram of tail coefficients at minimum lengths.
 array<array<u64,2*MAXM+1>,MAXM> hist{};
 for(auto t:T){int exp=exponent(t);for(uint32_t s=maskof(t);s;s&=s-1)hist[low(s)][exp]+=mag(t.c);}
 vector<int>L(m),order(m),lens(m);vector<u128> w(m);iota(order.begin(),order.end(),0);
 for(int j=0;j<m;j++){
  auto eval=[&](int d){u128 sum=0;for(int e=1;e<=2*MAXM;e++)sum+=u128(hist[j][e])*p.w[e+d];return sum;};
  w[j]=eval(0);int delta=0;while(eval(delta)>=p.tail_limit){delta++;assert(delta+2*MAXM<=MAXEXP);}L[j]=c.weight[j]+delta;res.maxL=max(res.maxL,L[j]);
  // If even minimum is long, the entire core is safely deleted by tail.
  if(delta==0){res.prunes++;return res;}
 }
 // Maximum possible exponent under all bounded lengths (strictly below L).
 int maxexp=accumulate(L.begin(),L.end(),0)-m;assert(maxexp<=MAXEXP);
 sort(order.begin(),order.end(),[&](int a,int b){return w[a]!=w[b]?w[a]>w[b]:a<b;});
 auto recurse=[&](auto&& rec,int ix,const vector<Term>& terms)->void{
  res.visits++;
  if(ix==m){
   res.leaves++;Poly f(1,1);if(!terms.empty())f.resize(exponent(terms.back())+1);
   for(auto t:terms){assert(maskof(t)==0&&exponent(t)>0);f[exponent(t)]=t.c;}
   while(f.size()>1&&!f.back())f.pop_back();res.exceptions.insert(f);
   if(schur(f,p.n,p.d)!=1){if(!(allowK4&&all_of(lens.begin(),lens.end(),[](int l){return l==1;})))res.bad.emplace_back(lens,f);}
   return;
  }
  int j=order[ix];uint32_t bit=1u<<j;
  for(int x=c.weight[j];x<L[j];x++){
   int d=x-c.weight[j];if(norm(terms,p,bit,d)<PScale){res.prunes++;break;}
   lens[j]=x;auto q=assign(terms,bit,d,x);if(norm(q,p)<PScale){res.prunes++;continue;}
   rec(rec,ix+1,q);
  }
 };
 // Count root once; recursion counts the actual root.
 res.visits=0;recurse(recurse,0,T);return res;
}
static void print_poly(ostream& o,const Poly& p){o<<"[";for(size_t i=0;i<p.size();i++){if(i)o<<",";o<<p[i];}o<<"]";}
int main(int argc,char**argv){
 assert(argc>=7);int k=stoi(argv[1]),N=stoi(argv[2]),D=stoi(argv[3]),an=stoi(argv[4]),ad=stoi(argv[5]);string f=argv[6];PC p(N,D,an,ad);
 vector<pair<size_t,string>> cores;size_t id;string s;ifstream input(f);while(input>>id>>s)cores.emplace_back(id,s);assert(!cores.empty());
 size_t first=argc>7?stoull(argv[7]):0,last=argc>8?stoull(argv[8]):cores.size();assert(first<last&&last<=cores.size());
 size_t done=0,visits=0,prunes=0,leaves=0,bad=0;int maxL=0;set<Poly> exc;auto t0=chrono::steady_clock::now();
 #pragma omp parallel
 {
  ResidScratch b;
  #pragma omp for schedule(dynamic,8)
  for(size_t i=first;i<last;i++){
   auto [cid,s]=cores[i];auto c=cycle_code(s);assert(c.k==k);bool K4=k==3&&s=="E111111";
   auto res=certify(c,p,b,K4);
   #pragma omp critical
   {
    done++;visits+=res.visits;prunes+=res.prunes;leaves+=res.leaves;bad+=res.bad.size();maxL=max(maxL,res.maxL);exc.merge(res.exceptions);
    for(auto& [lens,poly]:res.bad){cerr<<"BAD "<<cid<<" "<<s<<" lengths ";for(int l:lens)cerr<<l<<",";cerr<<" poly ";print_poly(cerr,poly);cerr<<endl;}
    if(done%1000==0||done==last-first)cerr<<"PROGRESS "<<done<<"/"<<(last-first)<<" nodes "<<visits<<" leaves "<<leaves<<" bad "<<bad<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-t0).count()<<endl;
   }
  }
 }
 cerr<<"RESULT rank "<<k<<" start "<<first<<" end "<<last<<" cores "<<done<<" nodes "<<visits<<" prunes "<<prunes<<" leaves "<<leaves<<" exceptions "<<exc.size()<<" maxL "<<maxL<<" bad "<<bad<<endl;
 cout<<"EXCEPTIONS "<<k<<" [";bool comma=false;for(auto& v:exc){if(comma)cout<<",";comma=true;print_poly(cout,v);}cout<<"]"<<endl;
 return bad?1:0;
}
