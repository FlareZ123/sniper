// Exact, memory-efficient quotient cover for MO 516491.
// Input rows: u, certified current index, forced prime bound (from spectral_period57.py).
// g++ -O3 -march=native -std=c++17 quotient-bitcover57.cpp -o quotient-bitcover57
#include <bits/stdc++.h>
using namespace std; using ll=long long; using ull=unsigned long long; using i128=__int128_t;
const int N=16;
ll gcdx(ll a,ll b,ll &x,ll &y){if(!b){x=a>=0?1:-1;y=0;return abs(a);}ll x1,y1,g=gcdx(b,a%b,x1,y1);x=y1;y=x1-(a/b)*y1;return g;}
ll mod(ll x,ll m){x%=m;return x<0?x+m:x;}
vector<int> factors(int n){vector<int> f;for(int p=2;p*p<=n;p++)if(n%p==0){f.push_back(p);while(n%p==0)n/=p;}if(n>1)f.push_back(n);return f;}
int powmod(int x,int a,int m){ll r=1;for(;a;a>>=1,x=(ll)x*x%m)if(a&1)r=r*x%m;return r;}
vector<int> primes_to(int B){vector<bool>a(B+1,true);vector<int>p;for(int i=2;i<=B;i++)if(a[i]){p.push_back(i);if((ll)i*i<=B)for(int j=i*i;j<=B;j+=i)a[j]=false;}return p;}
struct C{int p,pe,m; vector<int> lg;};
struct UnitGroup{
 ll u;vector<C> c;int n;vector<int> ms,mods;
 explicit UnitGroup(ll uu):u(uu){ll z=u;for(int p=3;z>1;p+=2){if((ll)p*p>z)p=z; if(z%p)continue;int pe=1;while(z%p==0){z/=p;assert(pe<=INT_MAX/p);pe*=p;}int m=pe-pe/p;auto fs=factors(m);int gen=2;for(;gen<pe;gen++){if(gen%p==0)continue;bool ok=true;for(int l:fs)if(powmod(gen,m/l,pe)==1){ok=false;break;}if(ok)break;}assert(gen<pe);vector<int> lg(pe,-1);int x=1;for(int j=0;j<m;j++){assert(lg[x]<0);lg[x]=j;x=(ll)x*gen%pe;}assert(x==1);c.push_back({p,pe,m,move(lg)});ms.push_back(m);mods.push_back(pe);}n=c.size();assert(n<N);}
 vector<ll> log(ll x)const{vector<ll> v;for(auto &a:c){int y=a.lg[x%a.pe];assert(y>=0);v.push_back(y);}return v;}
};
struct Lattice{
 int n; vector<int> ms; ll B[N][N]{};
 explicit Lattice(vector<int> m):n(m.size()),ms(move(m)){for(int i=0;i<n;i++)B[i][i]=ms[i];}
 void add(vector<ll> v){for(int i=0;i<n;i++)v[i]=mod(v[i],ms[i]);for(int i=0;i<n;i++){ll b=v[i];if(!b)continue;ll a=B[i][i],x,y,g=gcdx(a,b,x,y);for(int j=i;j<n;j++){ll z=B[i][j],w=v[j];B[i][j]=x*z+y*w;v[j]=-(b/g)*z+(a/g)*w;}assert(B[i][i]==g&&v[i]==0);}for(ll x:v)assert(!x);for(int i=n-2;i>=0;i--)for(int j=i+1;j<n;j++){ll q=(B[i][j]-mod(B[i][j],B[j][j]))/B[j][j];for(int k=j;k<n;k++)B[i][k]-=q*B[j][k];}}
 ll index()const{ll h=1;for(int i=0;i<n;i++){assert(B[i][i]>0&&h<=LLONG_MAX/B[i][i]);h*=B[i][i];}return h;}
};
// Canonical triangular reduction in the quotient lattice. Precompute the
// correction from each possible local log and keep later coordinates modulo
// their original cyclic orders, so all arithmetic is on small nonnegative ints.
struct Quotient{
 const UnitGroup &g;const Lattice &L;int n;ll h;int piv[N]{},m[N]{};int dep[N][N]{},nd[N]{};vector<int> dig[N];vector<array<unsigned short,N>> cor[N];
 explicit Quotient(UnitGroup const& gg,Lattice const& ll):g(gg),L(ll),n(g.n),h(L.index()){
  for(int i=0;i<n;i++){piv[i]=L.B[i][i];m[i]=g.ms[i];assert(piv[i]>0&&m[i]<=65535);}
  for(int i=0;i<n;i++){for(int j=i+1;j<n;j++)if(L.B[i][j])dep[i][nd[i]++]=j;dig[i].resize(m[i]);cor[i].resize(m[i]);for(int v=0;v<m[i];v++){dig[i][v]=v%piv[i];int q=v/piv[i];for(int k=0;k<nd[i];k++){int j=dep[i][k];cor[i][v][j]=mod(-q*L.B[i][j],m[j]);}}}
 }
 inline ll id_logs(int *v)const{ll id=0;for(int i=0;i<n;i++){int a=v[i];id=id*piv[i]+dig[i][a];auto &r=cor[i][a];for(int k=0;k<nd[i];k++){int j=dep[i][k],z=v[j]+r[j];v[j]=z>=m[j]?z-m[j]:z;}}return id;}
 inline ll id(ll x)const{int v[N];for(int i=0;i<n;i++){v[i]=g.c[i].lg[x%g.c[i].pe];if(v[i]<0)return -1;}return id_logs(v);}
};
// Specialized CRT quotient by <2> with precomputed one-coordinate transitions.
// t is the canonical simultaneous shift already fixed on earlier components.
struct FastH{
 struct S{int pe,m,g,n,step,ordBefore;vector<uint32_t> tab;};
 vector<S> ss;ll h=1;bool supported=true;
 explicit FastH(const UnitGroup &gg){vector<C> cs=gg.c;
  // Greedy large-order first minimizes expensive early shift states and makes
  // as many later coordinates as possible pure digit lookups.
  sort(cs.begin(),cs.end(),[](C const&a,C const&b){return a.m/gcd(a.m,a.lg[2%a.pe])>b.m/gcd(b.m,b.lg[2%b.pe]);});
  int step=1;for(auto &c:cs){int a=c.lg[2%c.pe],b=(ll)a*step%c.m,d=gcd(c.m,b),n=c.m/d;ll x,y;ll z=gcdx(b/d,n,x,y);assert(z==1||n==1);int inv=n==1?0:mod(x,n);assert((ll)step*n<65536&&d<65536);S s{c.pe,c.m,d,n,step,step,{}};
   // Only t mod m matters, not the full t. Pack digit and j in 16 bits each.
   s.tab.resize((size_t)c.m*c.pe,UINT32_MAX);
   for(int t=0;t<c.m;t++)for(int r=0;r<c.pe;r++)if(c.lg[r]>=0){int v=mod(c.lg[r]-(ll)a*t,c.m),digit=v%d,j=(ll)((v-digit)/d)*inv%n;s.tab[t*c.pe+r]=(digit<<16)|j;}
   ss.push_back(move(s));step*=n;h*=d;
  }
 }
 inline ll id(ll x)const{int t=0;ll id=0;for(auto &s:ss){uint32_t e=s.tab[(t%s.m)*s.pe+x%s.pe];if(e==UINT32_MAX)return -1;id=id*s.g+(e>>16);t+=s.step*(e&65535);}return id;}
};
struct Cover{ll cnt,scans,last;bool full;};
template<class Q> Cover cover(Q const&q,ll u,ll cap){
 ll h=q.h;assert(h>0);vector<ull> bits((h+63)/64);ll cnt=0,scans=0,last=0,limit=min(u/2,cap);for(ll x=1;x<=limit;x+=2){ll a=q.id(x);if(a<0)continue;scans++;assert(a<h);ull mask=1ULL<<(a&63);if(!(bits[a>>6]&mask)){bits[a>>6]|=mask;if(++cnt==h){last=x;break;}}}return {cnt,scans,last,cnt==h};
}
struct R{ll u,h,scans,last;int rounds;bool pass;};
R solve(ll u,ll expect,int forced,ll cap,int primecap){UnitGroup g(u);Lattice L(g.ms);auto ps=primes_to(primecap);for(int p:ps)if(p<=forced&&u%p)L.add(g.log(p));ll h=L.index();assert(h==expect);ll orig=h,total=0,last=0;int rounds=0;while(h>1){rounds++;Cover r;
  if(forced<3||all_of(ps.begin(),ps.end(),[&](int p){return p==2||p>forced||u%p==0;})) {FastH q(g);assert(q.h==h);r=cover(q,u,cap);}else{Quotient q(g,L);r=cover(q,u,cap);}
  total+=r.scans;last=max(last,r.last);if(!r.full)return {u,orig,total,last,rounds,false};
  ll B=min<ll>(primecap,4*u/r.last);for(int p:ps)if(p>forced&&p<=B&&u%p)L.add(g.log(p));ll nh=L.index();if(nh==h)return {u,orig,total,last,rounds,false};h=nh;forced=B;
 }return {u,orig,total,last,rounds,true};}
int main(int argc,char**argv){ll cap=argc>1?atoll(argv[1]):10000000000LL;int primecap=argc>2?atoi(argv[2]):1000;int shard=argc>3?atoi(argv[3]):0,shards=argc>4?atoi(argv[4]):1;assert(cap>0&&primecap>=2&&shard>=0&&shard<shards);ll u,h;int b;vector<tuple<ll,ll,int>> rows;while(cin>>u>>h>>b)rows.emplace_back(u,h,b);sort(rows.begin(),rows.end(),[](auto&a,auto&b){return get<1>(a)>get<1>(b);});ll count=0,pass=0,scans=0,last=0;for(int i=0;i<(int)rows.size();i++)if(i%shards==shard){tie(u,h,b)=rows[i];auto r=solve(u,h,b,cap,primecap);count++;pass+=r.pass;scans+=r.scans;last=max(last,r.last);cout<<(r.pass?"PASS":"FAIL")<<" "<<r.u<<" "<<r.h<<" "<<r.scans<<" "<<r.last<<" "<<r.rounds<<endl;}cerr<<"TOTAL "<<count<<" PASS "<<pass<<" scans "<<scans<<" maxlast "<<last<<endl;return pass!=count;}
