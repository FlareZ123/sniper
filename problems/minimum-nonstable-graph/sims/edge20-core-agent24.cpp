#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <limits>
#include <numeric>
#include <set>
#include <unordered_set>
#include <vector>
#include <gmpxx.h>
using namespace std;
constexpr int N=21;
using i64=int64_t; using i128=__int128_t; using u128=__uint128_t;
struct Poly { array<int,N+1> c{}; int d=0; bool operator==(const Poly& b)const{return d==b.d&&c==b.c;} };
struct PH {size_t operator()(const Poly&p)const{size_t h=p.d;for(int i=0;i<=p.d;i++)h=(h^(unsigned)p.c[i])*0x9e3779b185ebca87ULL;return h;}};
Poly one(){Poly p;p.c[0]=1;return p;}
Poly add(const Poly&a,const Poly&b){Poly p;p.d=max(a.d,b.d);for(int i=0;i<=p.d;i++){p.c[i]=a.c[i]+b.c[i];assert(p.c[i]>=0&&p.c[i]<=(1<<N));}return p;}
Poly mul(const Poly&a,const Poly&b){Poly p;p.d=a.d+b.d;assert(p.d<=N);for(int i=0;i<=a.d;i++)for(int j=0;j<=b.d;j++){i64 v=(i64)a.c[i]*b.c[j]+p.c[i+j];assert(v>=0&&v<=(1<<N));p.c[i+j]=(int)v;}return p;}
Poly shift(const Poly&a){Poly p;p.d=a.d+1;assert(p.d<=N);for(int i=0;i<=a.d;i++)p.c[i+1]=a.c[i];return p;}
struct Pair {Poly a,b; bool operator==(const Pair&o)const{return a==o.a&&b==o.b;}};
struct RH {size_t operator()(const Pair&t)const{return PH{}(t.a)^ (PH{}(t.b)*0xc2b2ae3d27d4eb4fULL);}};
struct State{int n;Poly a,b,t;};
vector<State> states; array<int,N+2> off{};
// Canonical multiset generation by nondecreasing state index.
void rooted(int rem,int first,const Poly&a,const Poly&b,unordered_set<Pair,RH>&out){
 if(!rem){out.insert({a,shift(b)});return;}
 for(int j=first;j<(int)states.size()&&states[j].n<=rem;j++){
  const auto&s=states[j];rooted(rem-s.n,j,mul(a,s.t),mul(b,s.a),out);
 }
}
void build(int nmax){for(int n=1;n<=nmax;n++){
 off[n]=states.size();unordered_set<Pair,RH> u; rooted(n-1,0,one(),one(),u);
 vector<Pair> v(u.begin(),u.end());sort(v.begin(),v.end(),[](auto&a,auto&b){return a.a.c<b.a.c||(a.a.c==b.a.c&&a.b.c<b.b.c);});
 for(auto&p:v)states.push_back({n,p.a,p.b,add(p.a,p.b)});
 off[n+1]=states.size();cerr<<"rooted "<<n<<" "<<v.size()<<"\n";
 }}
i64 T[N+1][N+1][N+1];
void initT(){i64 C[N+1][N+1]{};for(int n=0;n<=N;n++){C[n][0]=C[n][n]=1;for(int k=1;k<n;k++)C[n][k]=C[n-1][k-1]+C[n-1][k];}
 for(int d=0;d<=N;d++)for(int i=0;i<=d;i++)for(int j=0;j<=i;j++)for(int k=0;k<=d-i;k++)T[d][i][j+k]+=((i-j)%2?-1:1)*C[i][j]*C[d-i][k];}
u128 abs128(i128 x){return x<0?(u128)(-x):(u128)x;} u128 gcd128(u128 a,u128 b){while(b){auto r=a%b;a=b;b=r;}return a;}
uint64_t bigCalls=0,steps=0;
bool schurBig(vector<mpz_class> q){++bigCalls;while(q.size()>1){int d=q.size()-1;auto a=q.back(),b=q.front();if(abs(a)<=abs(b))return false;if(b==0){q.erase(q.begin());continue;}vector<mpz_class> p(d);mpz_class g=0;for(int i=0;i<d;i++){p[i]=a*q[i+1]-b*q[d-i-1];mpz_gcd(g.get_mpz_t(),g.get_mpz_t(),p[i].get_mpz_t());}assert(g>0);for(auto& x:p)x/=g;q=move(p);}return q[0]!=0;}
bool schur(const Poly&p){array<i64,N+1> q{};int d=p.d;for(int j=0;j<=d;j++)for(int i=0;i<=d;i++)q[j]+=(i64)p.c[i]*T[d][i][j];
 while(d){++steps; i64 a=q[d],b=q[0];assert(a!=INT64_MIN&&b!=INT64_MIN);if(llabs(a)<=llabs(b))return false;if(!b){for(int i=0;i<d;i++)q[i]=q[i+1];--d;continue;}
  array<i128,N+1> r{};u128 g=0;for(int i=0;i<d;i++){r[i]=(i128)a*q[i+1]-(i128)b*q[d-i-1];g=gcd128(g,abs128(r[i]));}assert(g);bool fit=true;for(int i=0;i<d;i++){r[i]/=(i128)g;if(abs128(r[i])>(u128)INT64_MAX)fit=false;}
  if(!fit){vector<mpz_class> z;for(int i=0;i<d;i++){u128 v=abs128(r[i]);uint64_t limbs[2]={(uint64_t)v,(uint64_t)(v>>64)};mpz_class m;mpz_import(m.get_mpz_t(),2,-1,sizeof(uint64_t),0,0,limbs);if(r[i]<0)m=-m;z.push_back(move(m));}return schurBig(move(z));}
  for(int i=0;i<d;i++)q[i]=(i64)r[i];
  --d;
 }return q[0]!=0;}
struct Counter{int n;int minAlpha;int maxAlpha;uint64_t generated=0,checked=0;unordered_set<Poly,PH> seen;array<uint64_t,N+1> bydeg{};Counter(int n_,int lo,int hi):n(n_),minAlpha(lo),maxAlpha(hi){};
 void submit(const Poly&p){++generated;assert(p.c[0]==1&&p.c[1]==n);if(p.d<minAlpha||p.d>maxAlpha)return;if(!seen.insert(p).second)return;++checked;++bydeg[p.d];if(!schur(p)){cerr<<"FAIL n="<<n<<" d="<<p.d<<" p=";for(int i=0;i<=p.d;i++)cerr<<p.c[i]<<",";cerr<<"\n";abort();}}
 void report(const char* type){cout<<type<<" n="<<n<<" generated="<<generated<<" distinct="<<checked<<" degrees=";for(int d=minAlpha;d<=maxAlpha;d++)cout<<d<<":"<<bydeg[d]<<",";cout<<" bigCalls="<<bigCalls<<" steps="<<steps<<" PASS\n"<<flush;}
};
void centroid(int rem,int first,int maxsize,const Poly&a,const Poly&b,Counter& out){if(!rem){out.submit(add(a,shift(b)));return;}for(int j=first;j<(int)states.size()&&states[j].n<=min(rem,maxsize);j++){const auto&s=states[j];centroid(rem-s.n,j,maxsize,mul(a,s.t),mul(b,s.a),out);}}
// Cycle closure conditioned on the first site's occupancy. A path state is (end0,end1), independently for each first-state.
struct Path{Poly z0,z1,o0,o1;};
Poly zero(){return Poly{};} // zero polynomial represented by d=0,c[0]=0; multiplication may retain degree but callers avoid zero paths in completed sum.
Path append(const Path&p,const State&s){return {mul(add(p.z0,p.z1),s.a),mul(p.z0,s.b),mul(add(p.o0,p.o1),s.a),mul(p.o0,s.b)};}
// Start at a largest index. All rotations have such a representative. Keep both orientations; when the largest occurs multiple times duplicates are harmless.
void cycleRec(int rem,int depth,int cap,const Path&p,Counter&out){if(!rem){if(depth>=3){Poly f=add(add(p.z0,p.z1),p.o0);while(f.d>0&&f.c[f.d]==0)--f.d;out.submit(f);}return;}
 if(depth+rem<3)return;
 for(int j=0;j<=cap&&states[j].n<=rem;j++)cycleRec(rem-states[j].n,depth+1,cap,append(p,states[j]),out);
}
void cycle(int n,Counter&out){for(int j=0;j<(int)states.size()&&states[j].n<=n-2;j++){
 const auto&s=states[j];cycleRec(n-s.n,1,j,{s.a,zero(),zero(),s.b},out);
 }}
Poly literal(initializer_list<int> cs){Poly p; p.d=(int)cs.size()-1; copy(cs.begin(),cs.end(),p.c.begin());return p;}
void controls(){assert(schur(literal({1,1})));assert(schur(literal({1,2,2})));assert(!schur(literal({1,0,1})));assert(!schur(literal({1,0,0,1})));assert(!schur(literal({1,15,84,236,373,360,241,124,45,10,1})));bigCalls=steps=0;}
int main(int argc,char**argv){assert(argc>=3);int n=atoi(argv[1]);string kind=argv[2];assert(n>=3&&n<=N);int lo=argc>3?atoi(argv[3]):9,hi=argc>4?atoi(argv[4]):n-6;assert(lo<=hi&&hi<=n);initT();controls();build(kind=="tree"?n/2:n-2);Counter out(n,lo,hi);if(kind=="tree")centroid(n-1,0,n/2,one(),one(),out);else if(kind=="cycle")cycle(n,out);else abort();out.report(kind.c_str());}
