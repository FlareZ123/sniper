#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using namespace std;
constexpr int V=243;
using P=array<uint8_t,V>;
array<array<int,10>,V>N;
array<array<int,11>,V>A;
array<array<uint8_t,V>,V>adj{};
array<array<int,5>,V>dig;
int pows[5]={1,3,9,27,81};
uint8_t trans[3][8][256];
int mask(int m,int a){return m==1?(1<<a):m==2?(7^(1<<a)):m==3?7:0;}
void init(){for(int v=0;v<V;++v){int j=0;A[v][0]=v;adj[v][v]=3;for(int i=0;i<5;++i){int a=v/pows[i]%3;dig[v][i]=a;for(int b=0;b<3;++b)if(a!=b){int u=v+(b-a)*pows[i];N[v][j]=u;A[v][++j]=u;adj[v][u]=1;}}}for(int m=1;m<=2;++m)for(int d=1;d<8;++d)for(int r=0;r<256;++r){int t=0;for(int b=0;b<8;++b)if(r&(1<<b))for(int a=0;a<3;++a)if(d&(1<<a))t|=1<<(b|mask(m,a));trans[m][d][r]=t;}}
array<int,V> slacks(const P&m){array<int,V>s;for(int v=0;v<V;++v){s[v]=3*m[v]-3;for(int u:N[v])s[v]+=m[u];}return s;}
array<int,15> margins(const P&m){array<int,15>g{};for(int v=0;v<V;++v)if(m[v])for(int j=0;j<5;++j)g[3*j+dig[v][j]]+=m[v];return g;}
bool relaxed(const P&m){if(accumulate(m.begin(),m.end(),0)!=72||*max_element(m.begin(),m.end())>3)return false;auto s=slacks(m);auto g=margins(m);return *min_element(s.begin(),s.end())>=0&&*min_element(g.begin(),g.end())>=22;}
int project(int x,int j){int p=1;while(j--)p*=3;return x%p+x/(3*p)*p;}
string key(const P&m){return string((const char*)m.data(),V);}
vector<P> seeds(const vector<vector<int>>&near){vector<P>r;unordered_set<string>seen;auto add=[&](P&m){if(relaxed(m)&&seen.insert(key(m)).second)r.push_back(m);};for(auto&C:near)for(int j=0;j<6;++j){P m{};for(int x:C)++m[project(x,j)];add(m);}int extra[]={603,-1,327,96};for(int k=0;k<4;++k)if(extra[k]>=0)for(int j=0;j<6;++j){P m{};for(int x:near[k])++m[project(x,j)];++m[project(extra[k],j)];for(int v=0;v<V;++v)if(m[v]){--m[v];add(m);++m[v];}}return r;}
vector<pair<int,int>>moves(const P&m){auto s=slacks(m);auto g=margins(m);vector<pair<int,int>>r;for(int v=0;v<V;++v)if(m[v]&&s[v]>=2){vector<int>bad;for(int w:N[v])if(!s[w])bad.push_back(w);auto test=[&](int u){if(u==v||m[u]==3)return;for(int w:bad)if(!adj[w][u])return;for(int j=0;j<5;++j)if(g[3*j+dig[v][j]]==22&&dig[v][j]!=dig[u][j])return;r.emplace_back(v,u);};if(s[v]==2){for(int u:N[v])test(u);}else if(!bad.empty()){for(int u:A[bad[0]])test(u);}else for(int u=0;u<V;++u)test(u);}return r;}
struct DSU{array<int,V>p;DSU(){iota(p.begin(),p.end(),0);}int f(int x){while(p[x]!=x)x=p[x]=p[p[x]];return x;}bool join(int a,int b){a=f(a);b=f(b);if(a==b)return false;p[a]=b;return true;}};
bool tight(const P&m){DSU d;vector<array<int,3>>tr;for(int w=0;w<V;++w)if(!m[w]){int sum=0;vector<int>a;for(int v:N[w])if(m[v]){sum+=m[v];a.push_back(v);}if(sum!=3)continue;if(a.size()==2)d.join(a[0],a[1]);else if(a.size()==3)tr.push_back({a[0],a[1],a[2]});}for(;;){unordered_map<int,int>pairs;bool change=false;for(auto a:tr){for(int&v:a)v=d.f(v);sort(a.begin(),a.end());if(a[0]==a[1]||a[1]==a[2])return false;for(int j=0;j<3;++j){int k=a[(j+1)%3],l=a[(j+2)%3];if(k>l)swap(k,l);int id=k*V+l;auto it=pairs.find(id);if(it==pairs.end())pairs.emplace(id,a[j]);else if(d.join(a[j],it->second)){change=true;break;}}if(change)break;}if(!change)return true;}}
struct Solver{const P&m;vector<vector<int>>C;array<vector<int>,V>by;P sol{};long long nodes=0,limit;Solver(const P&mm,long long lim=100000):m(mm),limit(lim){for(int w=0;w<V;++w)if(!m[w]){vector<int>vs;bool full=false;for(int v:N[w]){if(m[v]==3)full=true;else if(m[v])vs.push_back(v);}if(!full){int k=C.size();for(int v:vs)by[v].push_back(k);C.push_back(move(vs));}}}
 bool poss(const vector<int>&vs,const P&d,int skip=-1,int fixed=0){int r=1<<fixed;for(int v:vs)if(v!=skip){r=trans[m[v]][d[v]][r];if(!r)return false;}return r&128;}
 int dfs(P d){if(++nodes>limit)return -1;vector<int>q(C.size());iota(q.begin(),q.end(),0);vector<uint8_t>in(C.size(),1);for(size_t i=0;i<q.size();++i){int k=q[i];in[k]=0;auto&vs=C[k];if(!poss(vs,d))return 0;for(int v:vs)if(d[v]&(d[v]-1)){for(int a=0;a<3;++a)if((d[v]&(1<<a))&&!poss(vs,d,v,mask(m[v],a))){d[v]^=1<<a;assert(d[v]);for(int j:by[v])if(!in[j]){in[j]=1;q.push_back(j);}}}}
 int best=-1,bscore=-1;P a{};bool failed=false;for(int v=0;v<V;++v)if(m[v])a[v]=m[v]==3?7:mask(m[v],__builtin_ctz((int)d[v]));for(auto&vs:C){int u=0;for(int v:vs)u|=a[v];if(u==7)continue;failed=true;for(int v:vs)if(d[v]&(d[v]-1)){int score=10000*(3-__builtin_popcount(d[v]))+by[v].size();if(score>bscore){bscore=score;best=v;}}}if(!failed){sol=a;return 1;}assert(best>=0);for(int k=0;k<3;++k)if(d[best]&(1<<k)){P e=d;e[best]=1<<k;int r=dfs(e);if(r!=0)return r;}return 0;}
 int run(){P d{};int anchor=-1;for(int v=0;v<V;++v)if(m[v]&&m[v]<3){d[v]=7;if(anchor<0&&!by[v].empty())anchor=v;}if(anchor>=0)d[anchor]=1;return dfs(d);}
};
void verify(const P&m,const P&b){vector<int>C;for(int v=0;v<V;++v){assert(__builtin_popcount(b[v])==m[v]);for(int a=0;a<3;++a)if(b[v]&(1<<a))C.push_back(v+V*a);}assert(C.size()==72);array<bool,729>covered{};for(int x:C){covered[x]=true;for(int p=1;p<729;p*=3){int a=x/p%3;for(int c=0;c<3;++c)covered[x+(c-a)*p]=true;}}assert(all_of(covered.begin(),covered.end(),[](bool x){return x;}));cout<<"COVER";for(int x:C)cout<<' '<<x;cout<<endl;}
int main(int argc,char**argv){init();int depth=argc>1?stoi(argv[1]):2;long long cap=argc>2?stoll(argv[2]):10000000;vector<vector<int>>near(4,vector<int>(72));for(auto&C:near)for(int&x:C)if(!(cin>>x))return 2;auto front=seeds(near);unordered_set<string>seen;for(auto&m:front)seen.insert(key(m));for(int d=0;d<=depth;++d){cerr<<"layer "<<d<<" size "<<front.size()<<endl;vector<P>next;long long quick=0,exact=0,unknown=0,nodes=0,processed=0;for(auto&m:front){++processed;if(!tight(m))++quick;else{Solver s(m);int r=s.run();nodes+=s.nodes;++exact;if(r==1){verify(m,s.sol);return 0;}if(r<0)++unknown;}if(d<depth)for(auto[v,u]:moves(m)){P n=m;--n[v];++n[u];auto k=key(n);if(seen.size()<(size_t)cap&&seen.insert(k).second)next.push_back(n);}if(processed%10000==0)cerr<<" progress "<<processed<<"/"<<front.size()<<" tight_rej "<<quick<<" exact "<<exact<<" next "<<next.size()<<endl;}cout<<"depth="<<d<<" n="<<front.size()<<" tight_rej="<<quick<<" exact="<<exact<<" unknown="<<unknown<<" nodes="<<nodes<<" next="<<next.size()<<endl;front.swap(next);}return 0;}
