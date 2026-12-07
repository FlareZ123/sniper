#include <bits/stdc++.h>
#include <immintrin.h>
#include <omp.h>
using namespace std;using U=uint32_t;using L=uint64_t;
inline L mul(L a,L b){return (L)_mm_cvtsi128_si64(_mm_clmulepi64_si128(_mm_cvtsi64_si128(a),_mm_cvtsi64_si128(b),0));}
int deg(L a){return a?63-__builtin_clzll(a):-1;}
L rem(L a,L b){while(a&&deg(a)>=deg(b))a^=b<<(deg(a)-deg(b));return a;}
L gcd(L a,L b){while(b){L c=rem(a,b);a=b;b=c;}return a;}
L MOD=0;
constexpr int S=5,N=10,K=4;constexpr array<U,10> P{1,2,1,4,6,11,1,107,47,275};
array<array<U,S>,1<<N> ev;vector<int> subsets[5];
struct Pattern{array<int,K>pivot;array<int,N-K>free;array<vector<int>,K>rows;};vector<Pattern>patterns;
void init(){for(int r=0;r<(1<<N);r++)for(int i=0;i<S;i++)ev[r][i]=((r>>(2*i)&1)?P[2*i]:0)^((r>>(2*i+1)&1)?P[2*i+1]:0);for(int m=0;m<(1<<S);m++)if(__builtin_popcount(m)<=K)subsets[__builtin_popcount(m)].push_back(m);for(int m=0;m<(1<<N);m++)if(__builtin_popcount(m)==K){Pattern p{};int a=0,b=0;for(int i=0;i<N;i++)if(m>>i&1)p.pivot[a++]=i;else p.free[b++]=i;for(int j=0;j<K;j++){int f=0;for(int i:p.free)if(i>p.pivot[j])f|=1<<i;for(int x=f;;x=(x-1)&f){p.rows[j].push_back(x|(1<<p.pivot[j]));if(!x)break;}}patterns.push_back(move(p));}cerr<<"pivot patterns "<<patterns.size()<<endl;}
struct Result{L visits=0,strict=0;bool bad=false;array<U,6>w{};};
inline bool good(const array<U,6>&w,U a,U b){L piv[64]={};for(U z:w){for(U r:{a,b}){L x=mul(z,r);if(MOD)x=rem(x,MOD);while(x){int j=deg(x);if(!piv[j]){piv[j]=x;break;}x^=piv[j];}if(!x)return false;}}return true;}
inline void wedge(const array<U,32>&w,array<U,32>&v,int k,int r){const auto&z=ev[r];for(int t:subsets[k]){U x=0;for(int u=t;u;u&=u-1){int j=__builtin_ctz(u);if(z[j]&&w[t^(1<<j)])x^=(U)mul(z[j],w[t^(1<<j)]);}v[t]=x;}}
struct Search{const Pattern&p;U a,b;atomic<bool>&stop;Result R;
 void go(int d,const array<U,32>&w){if(stop.load(memory_order_relaxed))return;for(int r:p.rows[d]){array<U,32>v{};wedge(w,v,d+1,r);if(d+1<K){go(d+1,v);if(stop.load(memory_order_relaxed))return;continue;}R.visits++;array<U,S>x{};bool ok=true;for(int i=0;i<S;i++)if(!(x[i]=v[31^(1<<i)])){ok=false;break;}if(!ok)continue;R.strict++;array<U,6>B;for(int i=0;i<6;i++){int j=p.free[i];B[i]=mul(x[j/2],P[j]);}if(!good(B,a,b)){R.bad=true;R.w=B;stop.store(true,memory_order_relaxed);return;}}}
};
Result test(U a,U b){atomic<bool>stop=false;Result out;
#pragma omp parallel for schedule(dynamic,1)
 for(int i=0;i<(int)patterns.size();i++){if(stop.load(memory_order_relaxed))continue;Search s{patterns[i],a,b,stop};array<U,32>w{};w[0]=1;s.go(0,w);
#pragma omp critical
 {out.visits+=s.R.visits;out.strict+=s.R.strict;if(s.R.bad){out.bad=true;out.w=s.R.w;}}}
 return out;}
L mulmod(L a,L b,L f){L x=0,top=1ull<<deg(f);while(b){if(b&1)x^=a;b>>=1;a<<=1;if(a&top)a^=f;}return x;}
bool irreducible(L f){int m=deg(f);L x=2;for(int i=1;i<=m;i++){x=mulmod(x,x,f);if(i<=m/2&&m%i==0&&gcd(x^2,f)!=1)return false;}return x==2;}
int main(int argc,char**argv){init();if(string(argv[1])=="mod"){
 int m=atoi(argv[2]);assert(m>20&&m<40);L trials=stoull(argv[3]);U a=strtoul(argv[4],nullptr,0),b=strtoul(argv[5],nullptr,0);mt19937_64 g(argc>6?strtoull(argv[6],nullptr,0):160073);for(L j=0;j<trials;j++){do{MOD=(1ull<<m)|(g()&((1ull<<m)-1))|1;}while(!irreducible(MOD));auto st=chrono::steady_clock::now();auto r=test(a,b);double sec=chrono::duration<double>(chrono::steady_clock::now()-st).count();cout<<"trial "<<j+1<<" m "<<m<<" f "<<MOD<<" pair "<<a<<","<<b<<" visits "<<r.visits<<" strict "<<r.strict<<" result "<<(r.bad?"BAD":"GOOD")<<" sec "<<sec<<endl;if(!r.bad){assert(r.visits==53743987);return 0;}}return 0;
 }if(string(argv[1])=="verify"){U a=strtoul(argv[2],nullptr,0),b=strtoul(argv[3],nullptr,0);if(argc>4){MOD=strtoull(argv[4],nullptr,0);assert(deg(MOD)>20&&irreducible(MOD));}auto r=test(a,b);cout<<"VERIFY "<<a<<","<<b<<" modulus "<<MOD<<" visits "<<r.visits<<" strict "<<r.strict<<" result "<<(r.bad?"BAD":"GOOD")<<endl;assert(!r.bad&&r.visits==53743987&&r.strict==41801427);return 0;}
 int d=atoi(argv[1]);L trials=argc>2?stoull(argv[2]):1;mt19937 g(argc>3?atoi(argv[3]):160071);U lo=1u<<d,hi=2*lo;L checked=0;for(L i=0;i<trials;i++){U a,b;if(argc>5){a=strtoul(argv[4],nullptr,0);b=strtoul(argv[5],nullptr,0);}else{do{a=1+g()%(hi-1);b=lo+g()%lo;}while(a==b||::gcd(L(a),L(b))!=1);array<U,3>x{a,b,a^b};sort(x.begin(),x.end());a=x[0];b=x[1];}auto st=chrono::steady_clock::now();auto r=test(a,b);checked++;double sec=chrono::duration<double>(chrono::steady_clock::now()-st).count();cout<<"trial "<<checked<<" pair "<<a<<","<<b<<" visits "<<r.visits<<" strict "<<r.strict<<" result "<<(r.bad?"BAD":"GOOD")<<" sec "<<sec<<endl;if(!r.bad){assert(r.visits==53743987);return 0;}}}
