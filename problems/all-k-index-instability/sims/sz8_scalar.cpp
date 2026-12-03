#include "sz8.hpp"
#include <atomic>
#include <mutex>
#include <thread>
#include <map>
using ll=long long;
using i128=__int128_t;
struct Pair {int x,y;};
vector<Pair> pairs(const Sz8&g){
 vector<int>cl(g.n,-1);vector<Pair>out;
 for(int x=1;x<g.n;x++)if(cl[x]<0){
  vector<int>C;for(int z=0;z<g.n;z++){int a=g.mul(g.mul(g.iv[z],x),z);cl[a]=x;if(a==x)C.push_back(z);}
  vector<char>seen(g.n);seen[0]=seen[x]=1;int count=0;
  for(int y=1;y<g.n;y++)if(!seen[y]){
   for(int z:C)seen[g.mul(g.mul(g.iv[z],y),z)]=1;
   array<int,65>q;int n=1;q[0]=0;array<bool,65>b{};b[0]=true;
   for(int j=0;j<n;j++)for(int a:{x,y}){int w=g.G[a][q[j]];if(!b[w])b[w]=true,q[n++]=w;}
   if(n==65)out.push_back({x,y}),count++;
  }
  cerr<<"class "<<x<<" ord "<<g.orders[x]<<" centralizer "<<C.size()<<" transitive pair reps "<<count<<'\n';
 }
 return out;
}
vector<int> mod2labels(const Sz8&g,int x,int y){
 array<__uint128_t,65>rows{};for(int i=0;i<65;i++)rows[i]=((__uint128_t)1<<i)^((__uint128_t)1<<g.G[x][i])^((__uint128_t)1<<g.G[y][i]);
 vector<int>piv,free;int r=0;for(int j=0;j<65;j++){
  int k=r;while(k<65&&!(rows[k]>>j&1))k++;
  if(k==65){free.push_back(j);continue;}
  swap(rows[r],rows[k]);for(int i=0;i<65;i++)if(i!=r&&(rows[i]>>j&1))rows[i]^=rows[r];piv.push_back(j);r++;
 }
 array<__uint128_t,65>label{};
 for(int j:free){label[j]|=(__uint128_t)1<<j;for(int i=0;i<r;i++)if(rows[i]>>j&1)label[piv[i]]|=(__uint128_t)1<<j;}
 map<__uint128_t,int>ids;vector<int>ret;for(auto a:label){if(!ids.count(a))ids[a]=ids.size();ret.push_back(ids[a]);}return ret;
}
template<ll P> ll pw(ll a,ll b){ll r=1;while(b){if(b&1)r=r*a%P;a=a*a%P;b>>=1;}return r;}
struct Result {ll det; array<ll,65>adj;vector<int>labels;};
template<ll P> Result solve(const Sz8&g,int x,int y,int col=0){
 ll a[65][66]{};for(int i=0;i<65;i++){a[i][i]++;a[i][g.G[x][i]]++;a[i][g.G[y][i]]++;a[i][65]=(i==col);}
 int rank=0;ll det=1;vector<int>pivot,fre;
 for(int j=0;j<65;j++){
  int k=rank;while(k<65&&!a[k][j])k++;
  if(k==65){fre.push_back(j);continue;}
  if(k!=rank){for(int l=0;l<=65;l++)swap(a[k][l],a[rank][l]);det=P-det;}
  ll v=a[rank][j],inv=pw<P>(v,P-2);det=det*v%P;
  for(int l=j;l<=65;l++)a[rank][l]=a[rank][l]*inv%P;
  for(int i=rank+1;i<65;i++)if(a[i][j]){ll f=P-a[i][j];a[i][j]=0;for(int l=j+1;l<=65;l++)a[i][l]=(a[i][l]+f*a[rank][l])%P;}
  pivot.push_back(j);rank++;
 }
 Result o{};if(rank==65){o.det=det;array<ll,65>v{};for(int i=64;i>=0;i--){ll s=a[i][65];for(int j=i+1;j<65;j++)s=(s+(P-a[i][j])*v[j])%P;v[i]=s;o.adj[i]=s*det%P;}return o;}
 vector<vector<ll>>lab(65,vector<ll>(fre.size()));for(size_t k=0;k<fre.size();k++){lab[fre[k]][k]=1;for(int i=rank-1;i>=0;i--){ll s=0;for(int j=pivot[i]+1;j<65;j++)s=(s+(P-a[i][j])*lab[j][k])%P;lab[pivot[i]][k]=s;}}
 map<vector<ll>,int>ids;for(auto v:lab)if(!ids.count(v))ids[v]=ids.size();o.labels.resize(130);
 for(int i=0;i<65;i++){o.labels[i]=ids[lab[i]];auto v=lab[i];for(auto&c:v)if(c)c=P-c;auto it=ids.find(v);o.labels[i+65]=it==ids.end()?-1:it->second;}
 return o;
}
ll mod(ll a,ll m){a%=m;return a<0?a+m:a;}
ll inverse(ll a,ll m){ll r0=m,r1=a,s0=0,s1=1;while(r1){ll q=r0/r1;ll t=r0-q*r1;r0=r1;r1=t;t=s0-q*s1;s0=s1;s1=t;}assert(r0==1);return mod(s0,m);}
ll crt(ll a,ll b,ll p,ll q){ll k=mod((ll)((i128)(b-a)*inverse(p%q,q)%q),q);ll x=a+p*k;ll m=p*q;if(x>m/2)x-=m;return x;}
vector<int> possible(const Sz8&g,const vector<int>&lab,const vector<int>&target,const vector<int>*old=nullptr){
 int i0=0,n0=66;
 for(int i=0;i<65;i++){int n=count(lab.begin(),lab.end(),target[i]);if(!n)return {};if(n<n0)n0=n,i0=i;}
 vector<int>ret;auto test=[&](int z){if(z==0||lab[g.G[z][i0]]!=target[i0])return;for(int i=0;i<65;i++)if(lab[g.G[z][i]]!=target[i])return;ret.push_back(z);};
 if(old){for(int z:*old)test(z);}else{for(int z=1;z<g.n;z++)test(z);}return ret;
}
vector<int> possible_adj(const Sz8&g,const array<ll,65>&adj,ll D,const vector<int>*old=nullptr){
 ll d=llabs(D);assert(d%3==0&&d>0);ll goal=mod((ll)((i128)448*(D/3)%d),d);vector<int>lab(65),target(65);map<ll,int>ids;
 for(int i=0;i<65;i++){ll v=mod(adj[i],d);if(!ids.count(v))ids[v]=ids.size();lab[i]=ids[v];}
 for(int i=0;i<65;i++){ll v=mod(goal-adj[i],d);auto it=ids.find(v);if(it==ids.end())return {};target[i]=it->second;}
 return possible(g,lab,target,old);
}
struct WorkerStats{int mod2=0,adj=0,singular=0,other=0,zero=0;};
constexpr ll p1=1000000007,p2=1000000009,p3=998244353;
vector<int> filter(const Sz8&g,int x,int y,WorkerStats&st){
 auto l2=mod2labels(g,x,y);vector<int>zs;bool restricted=false;
 if(*max_element(l2.begin(),l2.end())>0){zs=possible(g,l2,l2);if(zs.empty()){st.mod2++;return {};}restricted=true;}
 auto a=solve<p1>(g,x,y),b=solve<p2>(g,x,y);ll D=0;array<ll,65>ad{};
 if(a.det==0&&b.det==0){
  st.zero++;
  for(auto*o:{&a,&b}){vector<int>l(o->labels.begin(),o->labels.begin()+65),t(o->labels.begin()+65,o->labels.end());zs=possible(g,l,t,restricted?&zs:nullptr);restricted=true;if(zs.empty()){st.singular++;return {};}}
  return zs;
 }
 ll pa=p1,pb=p2;
 if(!a.det){a=solve<p3>(g,x,y);pa=p3;}if(!b.det){b=solve<p3>(g,x,y);pb=p3;}assert(a.det&&b.det);
 D=crt(a.det,b.det,pa,pb);assert(D!=0&&llabs(D)<90000000000000000LL&&D%3==0);
 for(int i=0;i<65;i++)ad[i]=crt(a.adj[i],b.adj[i],pa,pb);
 zs=possible_adj(g,ad,D,restricted?&zs:nullptr);if(zs.empty()){st.adj++;return {};}
 for(int col=1;col<65;col++){
  auto aa=pa==p1?solve<p1>(g,x,y,col):solve<p3>(g,x,y,col);
  auto bb=pb==p2?solve<p2>(g,x,y,col):solve<p3>(g,x,y,col);
  assert(aa.det==a.det&&bb.det==b.det);
  for(int i=0;i<65;i++)ad[i]=crt(aa.adj[i],bb.adj[i],pa,pb);
  zs=possible_adj(g,ad,D,&zs);if(zs.empty()){st.other++;return {};}
 }
 return zs;
}
// A M = d*448 J - r I with d mod 3 = r*2 mod 3.
// This includes r=1 single hole, r=2 coincident projected holes.
bool scalar(const Sz8&g,int x,int y,int r){
 if(r==1){auto l=mod2labels(g,x,y);if(*max_element(l.begin(),l.end())>0)return false;}
 auto a=solve<p1>(g,x,y),b=solve<p2>(g,x,y);ll pa=p1,pb=p2;
 if(!a.det||!b.det){ // any odd characteristic singularity is impossible for scalar holes
  return false;
 }
 ll D=crt(a.det,b.det,pa,pb);assert(D!=0&&llabs(D)<90000000000000000LL&&D%3==0);ll m=llabs(D),goal=mod((ll)((i128)(2*r%3)*448*(D/3)%m),m);
 for(int col=0;col<65;col++){
  if(col){a=solve<p1>(g,x,y,col);b=solve<p2>(g,x,y,col);assert(a.det&&b.det);}
  for(int i=0;i<65;i++){ll v=crt(a.adj[i],b.adj[i],pa,pb);if(mod(r*v,m)!=goal)return false;}
 }
 return true;
}
int main(int argc,char**argv){Sz8 g;auto ps=pairs(g);assert(ps.size()==28602);int r=argc>1?atoi(argv[1]):1;assert(r==1||r==2);atomic<int>next(0),surv(0);mutex m;vector<thread>th;for(int t=0;t<4;t++)th.emplace_back([&]{for(;;){int j=next++;if(j>=(int)ps.size())break;auto[x,y]=ps[j];if(scalar(g,x,y,r)){lock_guard<mutex>L(m);cout<<j<<' '<<x<<' '<<y<<" 1 0\n";surv++;}}});for(auto&t:th)t.join();cerr<<"END tested "<<ps.size()<<" r "<<r<<" survivors "<<surv<<'\n';}
