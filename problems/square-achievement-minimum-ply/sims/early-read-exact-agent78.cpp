#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <unordered_map>
#include <vector>
using namespace std;
using W=uint64_t;
W bit(int i){return 1ULL<<i;}int low(W x){return countr_zero(x);}bool single(W x){return x&&!(x&(x-1));}
W mix(W x){x^=x>>30;x*=0xbf58476d1ce4e5b9ull;x^=x>>27;x*=0x94d049bb133111ebull;return x^(x>>31);}
struct Pair{int k=0;array<array<int,2>,2> other;};
struct XT{W win=0;array<W,37> next{};};
struct OT{int threat=-1;array<bool,400> next{};};
struct Key{W x,o;bool operator==(const Key&)const=default;};
struct Hash{size_t operator()(const Key&k)const{return mix(k.x)^rotl(mix(k.o),13);}};
struct G{
 int n,N;vector<int>P,ord;array<int,400> pos;vector<Pair> pairs;vector<W> sq; vector<pair<W,int>> outside; bool strong;
 unordered_map<Key,bool,Hash> memo;uint64_t calls=0,hits=0;
 G(int n,bool strong=false):n(n),N(n*n),pairs(N*N),strong(strong){assert(n<=20);pos.fill(-1);for(int i=0;i<9;i++)for(int j=0;j<9;j++)if((i>=2&&i<=6&&j>=2&&j<=6)||((i==0||i==8)&&j>=2&&j<=6&&j%2==0)||((j==0||j==8)&&i>=2&&i<=6&&i%2==0)){pos[i*n+j]=P.size();P.push_back(i*n+j);}assert(P.size()==37);
 for(int i=0;i<n;i++)for(int j=0;j<n;j++)for(int d=1;i+d<n&&j+d<n;d++){array<int,4>a{i*n+j,(i+d)*n+j,i*n+j+d,(i+d)*n+j+d};W s=0;bool all=true;for(int u:a){if(pos[u]<0)all=false;else s|=bit(pos[u]);}if(all)sq.push_back(s);else {W w=0;int q=-1,k=0;for(int u:a){if(pos[u]>=0){w|=bit(pos[u]);k++;}else q=u;}if(k==3)outside.push_back({w,q});}
 for(int u=0;u<4;u++)for(int v=0;v<4;v++)if(u!=v){array<int,2> r;int k=0;for(int w=0;w<4;w++)if(w!=u&&w!=v)r[k++]=a[w];auto &p=pairs[a[u]*N+a[v]];assert(p.k<2);p.other[p.k++]=r;}}
 for(int i=0;i<37;i++)ord.push_back(i);stable_sort(ord.begin(),ord.end(),[&](int a,int b){int x=0,y=0;for(W s:sq){x+=!!(s&bit(a));y+=!!(s&bit(b));}return x>y;});}
 W enc(const array<int,7>&o,int k){W a=0;for(int i=0;i<k;i++)a|=W(o[i])<<(9*i);return a;}
 array<int,7> add(const array<int,7>&o,int k,int q){auto b=o;int i=k;while(i>0&&b[i-1]>q){b[i]=b[i-1];--i;}b[i]=q;return b;}
 XT xt(W x,W o){XT t;for(W s:sq){if(s&o)continue;W z=s&~x;int p=popcount(z);if(p==1)t.win|=z;else if(p==2){int a=low(z),b=low(z&(z-1));t.next[a]|=bit(b);t.next[b]|=bit(a);}}return t;}
 OT ot(W x,const array<int,7>&o,int k){OT t;array<bool,400> xm{},om{};for(int i=0;i<k;i++)om[o[i]]=true;for(W z=x;z;z&=z-1)xm[P[low(z)]]=true;
 for(int i=0;i<k;i++)for(int j=0;j<i;j++){auto&p=pairs[o[i]*N+o[j]];for(int v=0;v<p.k;v++){auto[a,b]=p.other[v];if(xm[a]||xm[b])continue;if(om[a]&&om[b]){t.threat=-2;return t;}if(om[a]||om[b]){int q=om[a]?b:a;if(t.threat>=0&&t.threat!=q){t.threat=-2;return t;}t.threat=q;}else t.next[a]=t.next[b]=true;}}
 return t;}
 bool guard(W y,const array<int,7>&o,int k){if(!strong)return true;for(auto [s,q]:outside)if((y&s)==s&&find(o.begin(),o.begin()+k,q)==o.begin()+k)return false;return true;}
 bool win(W x,const array<int,7>&o,int k,int r){++calls;assert(popcount(x)==k);W op=0;for(int i=0;i<k;i++)if(pos[o[i]]>=0)op|=bit(pos[o[i]]);auto t=xt(x,op);if(t.win)return true;if(r<=1)return false;auto u=ot(x,o,k);if(u.threat==-2)return false;W legal=((1ULL<<37)-1)&~(x|op);if(u.threat>=0){if(pos[u.threat]<0)return false;legal&=bit(pos[u.threat]);}if(!legal)return false;Key key{x,enc(o,k)};if(auto it=memo.find(key);it!=memo.end()){++hits;return it->second;}auto finish=[&](bool a){if(memo.size()<2000000)memo.emplace(key,a);return a;};
 for(int c:ord)if((legal&bit(c))&&guard(x|bit(c),o,k)){W z=t.next[c];if(z&&!single(z))return finish(true);}if(r==2)return finish(false);
 for(int c:ord)if((legal&bit(c))&&guard(x|bit(c),o,k)&&single(t.next[c])){int d=P[low(t.next[c])];if(win(x|bit(c),add(o,k,d),k+1,r-1))return finish(true);}
 for(int c:ord)if((legal&bit(c))&&guard(x|bit(c),o,k)&&!t.next[c]){W y=x|bit(c);array<bool,400> occ{};for(int i=0;i<k;i++)occ[o[i]]=true;for(W z=y;z;z&=z-1)occ[P[low(z)]]=true;auto nx=xt(y,op);bool ok=true;
 for(int pass=0;pass<3&&ok;pass++)for(int d=0;d<N;d++)if(!occ[d]){int p=u.next[d]?0:(pos[d]>=0&&nx.next[pos[d]])?1:2;if(p==pass&&!win(y,add(o,k,d),k+1,r-1)){ok=false;break;}}if(ok)return finish(true);}
 return finish(false);}
};


struct Result{int count;bool exhausted;vector<int> bad;uint64_t tests,calls;};
Result classify(G&g,int a,int b,int cutoff,bool nearOnly=false){
 int N=g.N;vector<bool> bad(N),done(N*N);bad[b]=true;int count=1;uint64_t tests=0;
 auto target=[&](int z){return !nearOnly||max(z/g.n,z%g.n)<17;};assert(target(b));
 W x=bit(g.pos[a])|bit(g.pos[b]);g.memo.clear();g.calls=g.hits=0;
 vector<int> order;auto& pair=g.pairs[a*N+b];for(int k=0;k<pair.k;k++)for(int c:pair.other[k])order.push_back(c);
 // Prefer central O2 and all P cells, then the remaining inner and exterior.
 for(int c:g.P)if(find(order.begin(),order.end(),c)==order.end())order.push_back(c);
 for(int i=0;i<9;i++)for(int j=0;j<9;j++){int c=i*g.n+j;if(find(order.begin(),order.end(),c)==order.end())order.push_back(c);}
 for(int c=0;c<N;c++)if(find(order.begin(),order.end(),c)==order.end())order.push_back(c);
 auto result=[&](bool ex){vector<int> B;for(int z=0;z<N;z++)if(bad[z]&&target(z))B.push_back(z);return Result{count,ex,B,tests,g.calls};};
 for(int c:order)if(c!=a&&c!=b)for(int z:order)if(z!=a&&z!=b&&z!=c&&!((bad[z]||!target(z))&&(bad[c]||!target(c)))&&!done[c*N+z]){
  done[c*N+z]=done[z*N+c]=true;++tests;array<int,7>o{};o[0]=min(c,z);o[1]=max(c,z);
  if(!g.win(x,o,2,5)){if(!bad[c]){bad[c]=true;count+=target(c);}if(!bad[z]){bad[z]=true;count+=target(z);}if(count>cutoff)return result(false);}
 }
 return result(true);
}

bool needed(int i,int j,int n){
 const int mask[9]={178,372,252,511,495,116,250,309,50};
 if(i<9&&j<9)return (mask[i]>>j)&1;
 return ((i==3||i==4)&&j>=9)||((j==4||j==5)&&i>=9&&i<n-1)||(j>=9&&i==j-1)||(i==0&&j==9)||(i==9&&j==0);
}
void checkset(G&g,const Result&r,bool nearOnly=false){assert(r.exhausted);for(int z=0;z<g.N;z++){bool in=find(r.bad.begin(),r.bad.end(),z)!=r.bad.end();bool want=needed(z/g.n,z%g.n,g.n)&&(!nearOnly||max(z/g.n,z%g.n)<17);assert(in==want);}}
void roots(int n){G g(n,false);int a=4*n+4,b=2*n+6;W x=bit(g.pos[a])|bit(g.pos[b]);for(int j=17;j<n;j++){int c=2*n+4,z=j*n+j;array<int,7>o{};o[0]=c;o[1]=z;g.memo.clear();g.calls=g.hits=0;assert(!g.win(x,o,2,5));cout<<"extra diagonal trap B"<<n<<" z="<<j<<","<<j<<" calls="<<g.calls<<endl;}}
int main(int argc,char**argv){
 assert(argc==2);int n=atoi(argv[1]);
 if(n==0){G g(17,false);for(auto [i,j]:{pair{2,2},pair{2,6},pair{3,3},pair{5,5},pair{6,6}}){auto r=classify(g,4*17+4,i*17+j,92);assert(r.count>=93);cout<<"B17 diagonal lower "<<i<<","<<j<<" count="<<r.count<<" calls="<<r.calls<<endl;}roots(18);roots(19);return 0;}
 assert(n>=9&&n<=20);int a=4*n+4,b=3*n+5;
 if(n==20){G g(n,false);auto r=classify(g,a,b,92,true);assert(r.exhausted&&r.count==92);checkset(g,r,true);cout<<"B20 weak near exact 92 calls="<<r.calls<<endl;return 0;}
 int want=n==9?46:n==10?54:5*n+5;
 vector<int> expected;if(n==9)expected={2*n+4,4*n+6};else if(n==10)expected={3*n+3};else if(n==11)expected={3*n+3,b};else expected={b};
 if(n<=17){G g(n,false);vector<int> menu;for(int u:g.P)if(u!=a&&u/n<=u%n){auto r=classify(g,a,u,want);assert(r.count>=want);if(r.count==want){assert(r.exhausted);menu.push_back(u);if(u==b&&n>=11)checkset(g,r);}cout<<"B"<<n<<" weak b="<<u/n<<","<<u%n<<" bad="<<r.count<<" exact="<<r.exhausted<<" calls="<<r.calls<<endl;}sort(menu.begin(),menu.end());sort(expected.begin(),expected.end());assert(menu==expected);}
 else {G g(n,false);auto r=classify(g,a,b,want);assert(r.exhausted&&r.count==want);checkset(g,r);cout<<"B"<<n<<" weak fixed unit diagonal exact "<<r.count<<endl;}
 G g(n,true);for(int u:expected){auto r=classify(g,a,u,want);assert(r.exhausted&&r.count==want);if(u==b&&n>=11)checkset(g,r);cout<<"B"<<n<<" strong b="<<u/n<<","<<u%n<<" bad="<<r.count<<" calls="<<r.calls<<endl;}cout<<"PASS B"<<n<<" minimum "<<want<<endl;
}
