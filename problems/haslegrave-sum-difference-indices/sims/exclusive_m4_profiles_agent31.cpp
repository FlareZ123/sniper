// Necessary finite-state automaton for {0,1,4} strips over a 3-relation-free palette.
// ./profiles m4_planar_k5.txt 1 planar-survivor-ids.txt
// ./profiles m4_scalar_k5.txt 0 - [first=0] [last=all]
// Row: catalogue id, initial states, dead(1)/survives(0), steps, remaining.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;using ll=int64_t;using ull=uint64_t;using P=array<ll,5>;using State=array<int,8>;
struct Edge{int d,i;int v,u;};
struct DSU{vector<int> p;DSU(int n):p(n){iota(p.begin(),p.end(),0);}int f(int x){return p[x]==x?x:p[x]=f(p[x]);}void join(int a,int b){a=f(a);b=f(b);if(a!=b)p[b]=a;}};
struct Segment{
 int n,hole,last;vector<pair<int,int>> D;vector<Edge> e;vector<vector<pair<int,int>>> adj;vector<array<int,3>> ids;vector<int> cls;int classes;vector<vector<int>> pinlist;vector<vector<int>> neq;
 Segment(int hole,vector<pair<int,int>> D,int n):n(n),hole(hole),last(hole),D(D),adj(2*n),ids(n){for(auto[d,i]:D)last=max(last,i);for(auto&a:ids)a.fill(-1);for(int t=0;t<3;t++){int off=array<int,3>{0,1,4}[t];for(int i=0;i<n-off;i++)if(find(D.begin(),D.end(),make_pair(off,i))==D.end()){int k=e.size();e.push_back({off,i,i,n+i+off});ids[i][t]=k;adj[i].push_back({n+i+off,k});adj[n+i+off].push_back({i,k});}}
  DSU u(e.size());for(int i=0;i+5<n;i++){int a=ids[i][1],b=ids[i+1][0],c=ids[i+1][2],aa=ids[i+4][1],bb=ids[i+4][0],cc=ids[i][2];if(min({a,b,c,aa,bb,cc})>=0){u.join(a,aa);u.join(b,bb);u.join(c,cc);}}
  cls.resize(e.size());map<int,int> C;for(int k=0;k<(int)e.size();k++){int x=u.f(k);if(!C.count(x))C[x]=C.size();cls[k]=C[x];}classes=C.size();pinlist.resize(classes);neq.resize(classes);
  for(int k=0;k<(int)e.size();k++){auto [d,i,v,w]=e[k];int slot=d==0?i%3:d==1?3+i%4:7;int side=i+d<hole-5?0:i>last+5?1:-1;if(side>=0)pinlist[cls[k]].push_back(side*8+slot);}
  for(auto a:adj)for(auto [v,k]:a)for(auto [w,l]:a)if(k<l){assert(cls[k]!=cls[l]);neq[cls[k]].push_back(cls[l]);neq[cls[l]].push_back(cls[k]);}
  for(auto&v:pinlist){sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());}for(auto&v:neq){sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());}
 }
 bool verify(const P&p,const vector<int>&color)const{
  vector<ll>x(2*n);vector<bool>used(2*n);vector<int>q{0};used[0]=1;for(size_t j=0;j<q.size();j++){int v=q[j];for(auto [w,k]:adj[v]){ll z=x[v]+(v<n?p[color[cls[k]]]:-p[color[cls[k]]]);if(used[w]){if(x[w]!=z)return false;}else{used[w]=1;x[w]=z;q.push_back(w);}}}if(q.size()!=2*n)return false;
  unordered_map<ll,int> pos[2];for(int v=0;v<2*n;v++)if(!pos[v>=n].emplace(x[v],v).second)return false;
  for(int i=0;i<n;i++)for(ll c:p){auto it=pos[1].find(x[i]+c);if(it!=pos[1].end()){int j=it->second-n-i;if(j!=0&&j!=1&&j!=4)return false;if(find(D.begin(),D.end(),make_pair(j,i))!=D.end())return false;}}
  return true;
 }
 bool transition(const P&p,const State&a,const State&b)const{
  vector<int> color(classes,-1);for(int k=0;k<classes;k++)for(int s:pinlist[k]){int c=s<8?a[s]:b[s-8];if(color[k]>=0&&color[k]!=c)return false;color[k]=c;}
  for(int k=0;k<classes;k++)if(color[k]>=0)for(int j:neq[k])if(color[k]==color[j])return false;
  auto go=[&](auto&&self,int k)->bool{while(k<classes&&color[k]>=0)k++;if(k==classes)return verify(p,color);for(int c=0;c<5;c++){bool ok=true;for(int j:neq[k])if(color[j]==c){ok=false;break;}if(!ok)continue;color[k]=c;if(self(self,k+1))return true;}color[k]=-1;return false;};return go(go,0);
 }
};
State rotate(State x,int k){State y=x;for(int i=0;i<3;i++)y[i]=x[(i+k)%3];for(int i=0;i<4;i++)y[3+i]=x[3+(i+k)%4];return y;}
vector<State> profiles(const P&p){vector<State> out;for(int l=0;l<5;l++)for(int a=0;a<5;a++)for(int b=0;b<5;b++)for(int c=0;c<5;c++){
 if(a==l||b==l||c==l)continue;int used=(1<<l)|(1<<a)|(1<<b)|(1<<c);ll s=p[l]+p[a]+p[b]+p[c];for(int u=0;u<5;u++)for(int v=0;v<5;v++)for(int w=0;w<5;w++)for(int z=0;z<5;z++){if((used>>u&1)||(used>>v&1)||(used>>w&1)||(used>>z&1))continue;if(p[u]+p[v]+p[w]+p[z]!=s)continue;State x{a,b,c,u,v,w,z,l};
 vector<ll> V(26),U(26);for(int i=0;i<25;i++)V[i+1]=V[i]+p[x[3+i%4]]-p[x[(i+1)%3]];for(int i=0;i<26;i++)U[i]=V[i]+p[x[i%3]];if(set<ll>(V.begin(),V.end()).size()!=26||set<ll>(U.begin(),U.end()).size()!=26)continue;bool ok=true;for(int i=0;i<26&&ok;i++)for(int j=0;j<26;j++){ll d=U[j]-V[i];bool ed=j-i==0||j-i==1||j-i==4;if((find(p.begin(),p.end(),d)!=p.end())!=ed){ok=false;break;}}if(ok)out.push_back(x);
 }}
 set<State> full(out.begin(),out.end());vector<State> good;for(auto x:out){bool ok=true;for(int k=0;k<12;k++)if(!full.count(rotate(x,k))){ok=false;break;}if(ok)good.push_back(x);}return good;}
bool relfree3(const P&p){set<ll> s;for(int i=0;i<5;i++)for(int j=i;j<5;j++)for(int k=j;k<5;k++)if(!s.insert(p[i]+p[j]+p[k]).second)return false;return true;}
bool relfree4(const P&p){set<ll> s;for(int i=0;i<5;i++)for(int j=i;j<5;j++)for(int k=j;k<5;k++)for(int l=k;l<5;l++)if(!s.insert(p[i]+p[j]+p[k]+p[l]).second)return false;return true;}
struct Symbol{int phase;vector<pair<int,int>> holes;};
bool shortbasis(vector<pair<int,int>> holes){int n=24;using U=__uint128_t;vector<vector<pair<int,int>>> adj(2*n);int m=0;for(int d:{0,1,4})for(int i=0;i<n-d;i++)if(find(holes.begin(),holes.end(),make_pair(d,i-8))==holes.end()){adj[i].push_back({n+i+d,m});adj[n+i+d].push_back({i,m++});}uint64_t seen=1;vector<int> bfs{0};for(int j=0;j<(int)bfs.size();j++)for(auto [v,k]:adj[bfs[j]])if(!(seen>>v&1)){seen|=1ULL<<v;bfs.push_back(v);}if(bfs.size()!=2*n)return false;vector<U> piv(m);int rank=0;auto insert=[&](U a){for(int i=m-1;i>=0;i--)if(a>>i&1){if(!piv[i]){piv[i]=a;rank++;return;}a^=piv[i];}};auto go=[&](auto&&self,int r,int v,int len,ull used,U a)->void{for(auto [u,k]:adj[v]){if(u==r&&len>=3)insert(a^((U)1<<k));else if(u>r&&!(used>>u&1)&&len<9)self(self,r,u,len+1,used|1ULL<<u,a^((U)1<<k));}};for(int r=0;r<2*n;r++)go(go,r,r,0,1ULL<<r,0);return rank==m-2*n+1;}
vector<Symbol> word(){return {
 {0,{{4,0}}},{1,{{4,0}}},{0,{{4,0}}},{0,{{0,0}}},{6,{{4,0}}},{0,{{1,0}}},{2,{{4,0}}},{0,{{1,0}}},{0,{{4,0}}},{2,{{4,0}}},{0,{{4,0}}},{1,{{4,0}}},{4,{{4,0}}},{11,{{4,0}}},{1,{{4,0}}},{0,{{4,0}}},{2,{{4,0}}},{0,{{0,0}}},{1,{{0,0}}},{2,{{4,0}}},{0,{{0,0}}},{0,{{4,0}}},{0,{{0,0}}},{2,{{1,0},{1,3}}},{1,{{0,0},{0,1}}},{0,{{1,0},{1,1}}},{1,{{0,0},{1,2}}},{11,{{4,0},{0,6}}},
 {0,{{1,0},{1,5}}},{0,{{4,0},{1,6}}},{1,{{4,0},{0,6}}},{0,{{1,0},{0,3}}},{0,{{1,0},{1,5}}},{0,{{1,0}}},{1,{{4,0},{0,6}}},{0,{{1,0},{1,2}}},{1,{{0,0},{1,2}}},{0,{{1,0},{1,1}}},{1,{{0,0},{0,2}}},{0,{{1,0},{1,2}}},{0,{{0,0},{0,2}}},{2,{{0,0},{1,1}}},{0,{{1,0},{1,2}}},{6,{{1,0},{0,3}}},{3,{{0,0},{1,1}}},{3,{{0,0},{0,1}}},{2,{{1,0},{1,2}}}
};}
vector<P> readp(bool planar,const string&path){ifstream f(path);assert(f);vector<P> out;while(true){P p{};ll a,b;if(!(f>>a))break;if(planar){f>>b;assert(abs(a)<=50&&abs(b)<=50);p[0]=a+100000*b;}else p[0]=a;for(int i=1;i<5;i++){f>>a;if(planar){f>>b;assert(abs(a)<=50&&abs(b)<=50);p[i]=a+100000*b;}else p[i]=a;}assert(set<ll>(p.begin(),p.end()).size()==5);out.push_back(p);}return out;}
int main(int argc,char**argv){auto syms=word();assert(syms.size()==47);for(auto s:syms)assert(shortbasis(s.holes));int pos=-6,holes=0;for(auto s:syms){pos+=126;pos+=(s.phase-pos%12+12)%12;holes+=s.holes.size();}assert(pos+126==6296&&holes==70);
 auto ps=readp(atoi(argv[2]),argv[1]);vector<int> ids;if(string(argv[3])=="-"){int lo=argc>4?atoi(argv[4]):0,hi=argc>5?atoi(argv[5]):ps.size();for(int i=lo;i<min(hi,(int)ps.size());i++)ids.push_back(i);}else{ifstream f(argv[3]);assert(f);int i;while(f>>i)ids.push_back(i);}
 int total=0,kill=0,no4=0;for(int i:ids){P p=ps.at(i);if(!relfree3(p))continue;total++;if(relfree4(p)){no4++;kill++;cout<<i<<" 0 1 0 0\n";continue;}auto st=profiles(p);vector<State> cur=st;int step=0;
 for(auto sym:syms){if(cur.empty())break;auto D=sym.holes;for(auto&[d,j]:D)j+=24;Segment g(24,D,66);vector<State> nxt;for(auto b:st){for(auto a:cur){if(g.transition(p,rotate(a,sym.phase),rotate(b,sym.phase))){nxt.push_back(b);break;}}}cur=move(nxt);step++;}
 bool dead=cur.empty();kill+=dead;cout<<i<<" "<<st.size()<<" "<<dead<<" "<<step<<" "<<cur.size()<<endl;if(total%1000==0)cerr<<total<<" killed "<<kill<<endl;}
 cerr<<"FINAL "<<total<<" killed "<<kill<<" no mass-four "<<no4<<endl;
}
