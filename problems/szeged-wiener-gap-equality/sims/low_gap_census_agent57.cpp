// Independent low-gap census using exact incremental isomorphism tests.
// C++17; no graph-library representatives or external canonicalizer.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
using Mask=uint16_t;
struct G { int n=0; array<Mask,16> a{}; };
int pc(Mask x){return __builtin_popcount((unsigned)x);}
int first(Mask x){return __builtin_ctz((unsigned)x);}
Mask all(int n){return (Mask)((1u<<n)-1);}
void edge(G&g,int a,int b){g.a[a]|=(1u<<b);g.a[b]|=(1u<<a);}
G extend(const G&g,Mask s){G h=g;int n=h.n++;for(int i=0;i<n;++i)if(s>>i&1)edge(h,i,n);return h;}
bool connected(const G&g,Mask live){if(!live)return true;Mask seen=0,front=1u<<first(live);while(front){seen|=front;Mask z=front,nb=0;while(z){int i=first(z);z&=z-1;nb|=g.a[i];}front=nb&live&~seen;}return seen==live;}
bool bic(const G&g){for(int i=0;i<g.n;++i){if(pc(g.a[i])<2)return false;if(!connected(g,all(g.n)^(1u<<i)))return false;}return true;}
int gap(const G&g){int n=g.n;int d[16][16]{};int W=0,S=0;for(int a=0;a<n;++a){Mask seen=0,front=1u<<a;int k=0;while(front){seen|=front;Mask z=front,nb=0;while(z){int i=first(z);z&=z-1;d[a][i]=k;if(i>a)W+=k;nb|=g.a[i];}front=nb&all(n)&~seen;++k;}assert(seen==all(n));}for(int a=0;a<n;++a){Mask z=g.a[a]&~((1u<<(a+1))-1);while(z){int b=first(z);z&=z-1;int p=0,q=0;for(int i=0;i<n;++i){p+=d[a][i]<d[b][i];q+=d[a][i]>d[b][i];}S+=p*q;}}return S-W;}
// Degree + triangle count is an isomorphism invariant, only a bucket key.
array<int,16> colors(const G&g){array<int,16> c{};for(int i=0;i<g.n;++i){int tri=0;Mask s=g.a[i];while(s){int j=first(s);s&=s-1;tri+=pc(g.a[i]&g.a[j]);}c[i]=pc(g.a[i])*128+tri/2;}return c;}
string key(const G&g,const array<int,16>&c){auto v=c;sort(v.begin(),v.begin()+g.n);string k;for(int i=0;i<g.n;++i){k+=(char)(v[i]&255);k+=(char)(v[i]>>8);}return k;}
// Enumerate all color-preserving bijections consistent with every already
// mapped adjacency and nonadjacency. Pick smallest candidate set first.
bool iso_rec(const G&g,const G&h,const array<int,16>&c,const array<int,16>&d,array<int,16>&f,Mask done,Mask used){if(done==all(g.n))return true;int a=-1;Mask best=0;for(int i=0;i<g.n;++i)if(!(done>>i&1)){Mask cand=0;for(int j=0;j<h.n;++j)if(!(used>>j&1)&&c[i]==d[j]){bool ok=true;Mask z=done;while(z){int k=first(z);z&=z-1;if(((g.a[i]>>k)&1)!=((h.a[j]>>f[k])&1)){ok=false;break;}}if(ok)cand|=1u<<j;}if(!cand)return false;if(a<0||pc(cand)<pc(best)){a=i;best=cand;if(pc(best)==1)break;}}while(best){int b=first(best);best&=best-1;f[a]=b;if(iso_rec(g,h,c,d,f,done|(1u<<a),used|(1u<<b)))return true;}return false;}
bool iso(const G&g,const G&h){if(g.n!=h.n)return false;auto c=colors(g),d=colors(h);if(key(g,c)!=key(h,d))return false;array<int,16> f{};return iso_rec(g,h,c,d,f,0,0);}
struct Pool { vector<G> gs;unordered_map<string,vector<int>> buckets;bool insert(const G&g){auto c=colors(g);auto &B=buckets[key(g,c)];for(int idx:B){auto d=colors(gs[idx]);array<int,16> f{};if(iso_rec(g,gs[idx],c,d,f,0,0))return false;}B.push_back(gs.size());gs.push_back(g);return true;} };
G complete(int n){G g;g.n=n;for(int i=0;i<n;++i)g.a[i]=all(n)^(1u<<i);return g;}
G exceptional(int n,int t){return extend(complete(n-1),all(t));}
G cycle_family(int r,int s,int t=0,int v=0){G g;g.n=4;for(int i=0;i<4;++i)edge(g,i,(i+1)%4);int a[4]={r,s,t,v};for(int i=0;i<4;++i){Mask Q=(1u<<i)|(1u<<((i+1)%4));for(int j=0;j<a[i];++j){g=extend(g,Q);Q|=1u<<(g.n-1);}}return g;}
G second_family(int n){G g=cycle_family(n-6,0);g=extend(g,6);g=extend(g,6);return g;}
G chain_cone(const vector<int>&s){G g;g.n=1;int a=0;for(int k:s){Mask Q=1u<<a;for(int i=1;i<k;++i){g=extend(g,Q);Q|=1u<<(g.n-1);}a=g.n-1;}return extend(g,all(g.n));}
bool unexceptional(const G&g){return !iso(g,complete(g.n))&&!iso(g,exceptional(g.n,2))&&!iso(g,exceptional(g.n,g.n-2));}
bool dominated_mask(const G&g,Mask s){if(pc(s)<2)return false;Mask z=s;while(z){int i=first(z);z&=z-1;if(!(s&~(g.a[i]|(1u<<i))))return true;}return false;}
string graph6(const G&g){string s(1,char(g.n+63));int a=0,k=0;for(int j=1;j<g.n;++j)for(int i=0;i<j;++i){a=(a<<1)|((g.a[i]>>j)&1);if(++k==6){s+=char(a+63);a=k=0;}}if(k)s+=char((a<<(6-k))+63);return s;}
int main(){G one;one.n=1;Pool P;P.insert(one);for(int n=2;n<=8;++n){Pool Q;for(const G&g:P.gs)for(Mask s=1;s<=all(g.n);++s)Q.insert(extend(g,s));P=move(Q);cout<<"connected "<<n<<" "<<P.gs.size()<<endl;}
 const int expected[]={0,1,1,2,6,21,112,853,11117};assert(P.gs.size()==(size_t)expected[8]);
 Pool Q;long long trials=0,bicon=0,ret=0;for(const G&g:P.gs)for(Mask s=1;s<=all(g.n);++s){++trials;G h=extend(g,s);if(!bic(h))continue;++bicon;if(gap(h)<=21){++ret;Q.insert(h);}}P=move(Q);cout<<"n9 trials="<<trials<<" bic="<<bicon<<" accepted labelled="<<ret<<" distinct="<<P.gs.size()<<endl;
 map<int,int> hist;for(const G&g:P.gs)++hist[gap(g)];for(auto [e,k]:hist)cout<<" "<<e<<":"<<k;cout<<endl;
 // For n>=10 and eta<=2n+3, analytic nonnesting and cut exclusions
 // guarantee a dominated deletion to a noncomplete 2-connected graph,
 // with gain >=2. Complete graphs are included explicitly.
 for(int n=10;n<=13;++n){Pool R;R.insert(complete(n));long long cand=0,hits=0;for(const G&g:P.gs)for(Mask s=1;s<=all(g.n);++s)if(dominated_mask(g,s)){++cand;G h=extend(g,s);if(gap(h)<=2*n+3){++hits;R.insert(h);}}P=move(R);map<int,int> h;for(const G&g:P.gs)if(unexceptional(g))++h[gap(g)-2*n];cout<<"n"<<n<<" candidates="<<cand<<" accepted labelled="<<hits<<" distinct all="<<P.gs.size()<<" slack hist:";for(auto [e,k]:h)cout<<" "<<e<<":"<<k;cout<<endl;
  vector<G> eq;for(int r=0;r<=(n-4)/2;++r)eq.push_back(cycle_family(r,n-4-r));if(n==10){vector<vector<int>> seq={{2,2,2,2,2,2,2,2},{3,2,2,2,2,3},{2,2,2,2,2,2,3},{4,2,2,4},{3,2,2,2,4},{2,2,2,2,2,4},{3,2,2,5},{2,2,2,2,5},{2,2,2,6},{2,2,7}};for(auto &s:seq)eq.push_back(chain_cone(s));}
  int count=0;for(const G&g:P.gs)if(unexceptional(g)&&gap(g)==2*n){++count;assert(count_if(eq.begin(),eq.end(),[&](const G&f){return iso(g,f);})==1);}assert(count==(int)eq.size());assert(h.empty()||h.begin()->first>=0);if(n>=12)assert(h[1]==0);if(n>=13){assert(h[2]==1);for(const G&g:P.gs)if(unexceptional(g)&&gap(g)==2*n+2)assert(iso(g,second_family(n)));}
  if(n<=12)for(const G&g:P.gs)if(unexceptional(g)&&gap(g)>2*n)cout<<"  slack "<<gap(g)-2*n<<" graph6 "<<graph6(g)<<endl;
 }
 cout<<"PASS independent equality/near-equality census"<<endl;
}
