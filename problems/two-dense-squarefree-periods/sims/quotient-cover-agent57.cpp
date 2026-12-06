// Exact CRT quotient/coverage certificate for MO 516491, Agent57.
// g++ -std=c++17 -O3 -march=native quotient-cover-agent57.cpp -o quotient-cover-agent57
// args: prime bound (3..23), scan cap, start inclusive, end exclusive.
#include <bits/stdc++.h>
using namespace std; using ll=long long;
ll inv(ll a,ll m){if(m==1)return 0;for(ll j=1;j<m;j++)if(a*j%m==1)return j;abort();}
struct C{int p,pe,m,a,g,iv,n;vector<int> lg;};
struct Quot{
 vector<C> cs; ll u=1,ord=1,nq=1;
 Quot(vector<pair<int,int>> const& pe){for(auto [p,e]:pe){if(!e)continue;int mod=1;for(int j=0;j<e;j++)mod*=p;int m=mod-mod/p;int gen=2;for(;gen<mod;gen++){if(gen%p==0)continue;int x=1,j=0;do{x=x*gen%mod;j++;}while(x!=1);if(j==m)break;}assert(gen<mod);vector<int> logs(mod,-1);int x=1;for(int j=0;j<m;j++){logs[x]=j;x=x*gen%mod;}int a=logs[2%mod];ll b=(a*ord)%m;int g=gcd((ll)m,b),n=m/g;int iv=inv(b/g,n);cs.push_back({p,mod,m,a,g,iv,n,move(logs)});u*=mod;nq*=g;ord*=n;}}
 ll id(ll x)const{ll t=0,step=1,idx=0;for(auto &c:cs){int l=c.lg[x%c.pe];if(l<0)return -1;int v=(l-c.a*(t%c.m))%c.m;if(v<0)v+=c.m;int r=v%c.g;idx=idx*c.g+r;int j=((v-r)/c.g*c.iv)%c.n;t+=step*j;step*=c.n;}return idx;}
};
vector<int> primes;
void init(int maxp){vector<bool> a(maxp+1,true);for(int i=2;i<=maxp;i++)if(a[i]){primes.push_back(i);if((ll)i*i<=maxp)for(int j=i*i;j<=maxp;j+=i)a[j]=false;}}
int firstfactor(ll x){for(int p:primes){if((ll)p*p>x)return 0;if(x%p==0)return p;}return 0;}
// Full-rank test modulo each prime divisor of |G|.
bool generates(Quot const& q, vector<int> const& gs){
 vector<int> pp;
 for(auto& c:q.cs){int m=c.m;for(int p=2;p<=m;p++)if(m%p==0){pp.push_back(p);while(m%p==0)m/=p;}}
 sort(pp.begin(),pp.end());pp.erase(unique(pp.begin(),pp.end()),pp.end());
 for(int p:pp){vector<int> ix;for(int i=0;i<(int)q.cs.size();i++)if(q.cs[i].m%p==0)ix.push_back(i);int k=ix.size();vector<vector<int>> basis(k);int rank=0;
  for(int g:gs){vector<int> v(k);for(int j=0;j<k;j++){auto&c=q.cs[ix[j]];v[j]=c.lg[g%c.pe]%p;assert(v[j]>=0);}
   for(int j=0;j<k;j++)if(v[j]){if(basis[j].empty()){int a=inv(v[j],p);for(int z=j;z<k;z++)v[z]=v[z]*a%p;basis[j]=v;rank++;break;}int a=v[j];for(int z=j;z<k;z++)v[z]=(v[z]-a*basis[j][z]%p+p)%p;}
  }if(rank<k)return false;
 }return true;
}
struct Res{ll u,q,cnt,scan,last;int pass;};
struct DSU{vector<int> p,sz;int n;DSU(int k):p(k),sz(k,1),n(k){iota(p.begin(),p.end(),0);}int root(int x){while(x!=p[x]){p[x]=p[p[x]];x=p[x];}return x;}void unite(int x,int y){x=root(x);y=root(y);if(x==y)return;if(sz[x]<sz[y])swap(x,y);p[y]=x;sz[x]+=sz[y];n--;}};
Res solve(vector<pair<int,int>> const& pe,ll maxscan){Quot q(pe);if(q.nq==1)return{q.u,1,1,0,1,0};vector<ll> rep(q.nq);ll cnt=0,scans=0,last=0;ll lim=min(q.u/2,maxscan);for(ll x=1;x<=lim;x+=2){auto a=q.id(x);if(a<0)continue;scans++;if(!rep[a]){rep[a]=x;if(++cnt==q.nq){last=x;break;}}}if(cnt!=q.nq)return{q.u,q.nq,cnt,scans,last,-1};
 vector<int> gs{2};DSU uf(q.nq);size_t pos=0;int rounds=0;ll rho=last;
 while(uf.n>1){rounds++;ll B=4*q.u/rho;vector<int> add;
  for(;pos<primes.size()&&primes[pos]<=B;pos++){int p=primes[pos];if(p==2||q.u%p==0)continue;gs.push_back(p);add.push_back(p);}if(generates(q,gs))return{q.u,q.nq,q.nq,scans,last,rounds};
  int before=uf.n;
  for(int p:add)for(int i=0;i<q.nq;i++)uf.unite(i,q.id((__int128)rep[i]*p%q.u));
  if(uf.n==before)break;
  vector<ll> small(q.nq);for(int i=0;i<q.nq;i++){int j=uf.root(i);if(!small[j]||rep[i]<small[j])small[j]=rep[i];}rho=*max_element(small.begin(),small.end());
 }
 return{q.u,q.nq,uf.n==1?q.nq:q.nq-uf.n+1,scans,last,rounds};}
Res solve_composite(vector<pair<int,int>> const& pe,ll maxscan){Quot q(pe); if(q.nq==1)return{q.u,1,1,0,1,0};vector<unsigned char> clean(q.nq);clean[q.id(1)]=1;ll cnt=1,scan=0,last=0,lim=min(4*q.u,maxscan);int passes=0;bool changed=true;while(changed&&cnt<q.nq){passes++;changed=false;for(ll x=9;x<=lim;x+=2){bool unit=true;for(auto &c:q.cs)if(x%c.p==0){unit=false;break;}if(!unit)continue;int p=firstfactor(x);if(!p)continue;ll a=q.id(x),b=q.id(p),c=q.id(x/p);assert(a>=0&&b>=0&&c>=0);scan++;auto mark=[&](ll j){if(!clean[j]){clean[j]=1;cnt++;changed=true;}};if(clean[a]){mark(b);mark(c);}else if(clean[b]&&clean[c])mark(a);if(cnt==q.nq){last=x;break;}}}return{q.u,q.nq,cnt,scan,last,passes};}
int main(int argc,char**argv){int bound=argc>1?atoi(argv[1]):19;ll maxscan=argc>2?atoll(argv[2]):200000000;assert(bound>=3&&bound<=23&&maxscan>=1000&&maxscan<=1000000000);init(sqrt(maxscan)+2);vector<int> ps;for(int p:primes)if(p>=3&&p<=bound)ps.push_back(p);vector<int> es;for(int p:ps){int w=1,xw=2%p,ordp=1;while(xw!=1){xw=xw*2%p;ordp++;}int xx=1;for(int j=0;j<ordp;j++)xx=xx*2%(p*p);assert(xx!=1);int e=w;for(int r:ps)if(r!=p){int j=1,x=2%r;while(x!=1){x=x*2%r;j++;}int v=0;while(j%p==0){j/=p;v++;}e=max(e,1+v);}es.push_back(e);}vector<vector<pair<int,int>>> cases;vector<pair<int,int>> a;function<void(int)> rec=[&](int i){if(i==(int)ps.size()){cases.push_back(a);return;}for(int e=0;e<=es[i];e++){a.push_back({ps[i],e});rec(i+1);a.pop_back();}};rec(0);auto mod=[](auto &v){ll u=1;for(auto [p,e]:v)while(e--)u*=p;return u;};sort(cases.begin(),cases.end(),[&](auto &a,auto &b){return mod(a)<mod(b);});int lo=argc>3?atoi(argv[3]):0,hi=argc>4?atoi(argv[4]):cases.size();assert(lo>=0&&lo<=hi&&hi<=(int)cases.size());ll count=0,maxq=0,scans=0,last=0,cs=0,clast=0;int cf=0;int maxrounds=0,fail=0;for(int i=lo;i<hi;i++){auto &v=cases[i];auto r=solve(v,maxscan);if(r.cnt!=r.q){auto t=solve_composite(v,maxscan);cf++;cs+=t.scan;clast=max(clast,t.last);if(t.cnt==t.q)r.cnt=r.q;}count++;maxq=max(maxq,r.q);scans+=r.scan;last=max(last,r.last);maxrounds=max(maxrounds,r.pass);if(r.cnt!=r.q){fail++;cout<<"FAIL "<<r.u<<" "<<r.cnt<<"/"<<r.q<<endl;}if(count%100==0||i==hi-1)cerr<<i+1<<"/"<<cases.size()<<" u="<<r.u<<" q="<<r.q<<" last="<<r.last<<" scans="<<scans<<" fail="<<fail<<endl;}cout<<"bound="<<bound<<" cases="<<count<<" maxq="<<maxq<<" scans="<<scans<<" maxlast="<<last<<" compositefallback="<<cf<<" compositescans="<<cs<<" compositelast="<<clast<<" maxrounds="<<maxrounds<<" fail="<<fail<<endl;return fail!=0;}
