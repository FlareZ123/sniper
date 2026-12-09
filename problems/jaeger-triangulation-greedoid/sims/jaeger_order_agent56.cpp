// Independent exhaustive small-order census. C++17, integer arithmetic.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <cstring>
#include <functional>
#include <iostream>
#include <numeric>
#include <set>
#include <string>
#include <unordered_set>
#include <vector>
using namespace std;
using Mask=uint32_t;
inline int pc(Mask x){return __builtin_popcount(x);}
inline int bit(Mask x){return __builtin_ctz(x);}
struct Edge{int u,v;};
struct Graph{
 int n; vector<Edge>E; int m()const{return E.size();} int rank()const{return m()-n+1;}
 vector<vector<int>> inc()const{vector<vector<int>>R(n);for(int i=0;i<m();++i){R[E[i].u].push_back(2*i);R[E[i].v].push_back(2*i+1);}return R;}
};
struct DSU{int p[16]; DSU(int n){iota(p,p+n,0);} int root(int i){while(i!=p[i])i=p[i];return i;} bool join(int i,int j){i=root(i);j=root(j);if(i==j)return false;p[i]=j;return true;}};
vector<Mask> trees(const Graph&g){vector<Mask>T;Mask all=(1u<<g.m())-1;for(Mask b=0;b<=all;++b)if(pc(b)==g.rank()){DSU d(g.n);bool ok=true;for(Mask x=all^b;x;x&=x-1){auto [u,v]=g.E[bit(x)];if(!d.join(u,v)){ok=false;break;}}if(ok)T.push_back(b);}return T;}
vector<Mask> orientations(const Graph&g,Mask b){vector<vector<int>>adj(g.n);for(int i=0;i<g.m();i++)if(!(b>>i&1)){auto [u,v]=g.E[i];adj[u].push_back(v);adj[v].push_back(u);}vector<pair<int,int>>ord={{0,-1}};for(size_t i=0;i<ord.size();++i){auto[u,p]=ord[i];for(int v:adj[u])if(v!=p)ord.emplace_back(v,u);}assert(ord.size()==size_t(g.n));vector<Mask>out;for(Mask x=0;x<(1u<<(g.n-1));x++){int h[16]={0};for(int i=1;i<g.n;i++){auto[u,p]=ord[i];h[u]=h[p]+((x>>(i-1)&1)?1:-1);}Mask o=0;bool ok=true;for(int i=0;i<g.m();i++){auto[u,v]=g.E[i];int d=h[v]-h[u];if(d!=1&&d!=-1){ok=false;break;}if(d==-1)o|=1u<<i;}if(ok)out.push_back(o);}return out;}
bool compatible(const Graph&g,Mask orient,Mask b,Mask c){DSU d(g.n);for(int i=0;i<g.m();i++)if(!((b|c)>>i&1)){auto[u,v]=g.E[i];d.join(u,v);}Mask adj[16]={0};for(Mask x=b^c;x;x&=x-1){int i=bit(x);auto[u,v]=g.E[i];if(((orient^b)>>i)&1)swap(u,v);u=d.root(u);v=d.root(v);if(u==v)return false;adj[u]|=1u<<v;}for(int k=0;k<g.n;k++)for(int i=0;i<g.n;i++)if(adj[i]>>k&1)adj[i]|=adj[k];for(int i=0;i<g.n;i++)if(adj[i]>>i&1)return false;return true;}
struct Greed{
 int m,r; vector<Mask>B,states; vector<uint8_t> mandatory; uint64_t nodes=0; vector<Mask> witness;
 Greed(int m_,const vector<Mask>&B_):m(m_),r(pc(B_[0])),B(B_),mandatory(1u<<m_,0){mandatory[0]=1;vector<uint8_t>in(1u<<m,0);in[0]=1;for(Mask b:B){mandatory[b]=1;for(Mask s=b;s;s=(s-1)&b)in[s]=1;}for(Mask s=0;s<(1u<<m);s++)if(in[s])states.push_back(s);sort(states.begin(),states.end(),[](Mask x,Mask y){if(pc(x)!=pc(y))return pc(x)>pc(y);return x<y;});}
 static bool child(Mask s,const vector<uint8_t>&a){for(Mask x=s;x;x&=x-1)if(a[s^(x&-x)])return true;return false;}
 static bool aug(Mask x,Mask y,const vector<uint8_t>&a){for(Mask z=x&~y;z;z&=z-1)if(a[y|(z&-z)])return true;return false;}
 bool prune(vector<uint8_t>&a){bool changed=true;while(changed){changed=false;for(Mask s:states)if(s&&a[s]){bool ok=child(s,a);if(ok&&pc(s)<r){for(Mask b:B)if(!aug(b,s,a)){ok=false;break;}}if(!ok){if(mandatory[s])return false;a[s]=0;changed=true;}}}return true;}
 bool solve(vector<uint8_t> a){++nodes;if(!prune(a))return false;Mask bx=0,by=0;bool conflict=false;for(Mask x:states)if(a[x]&&!mandatory[x]){for(Mask y:states)if(a[y]&&y&&pc(x)>pc(y)&&!aug(x,y,a)){bx=x;by=y;conflict=true;break;}if(conflict)break;}if(!conflict){witness.clear();for(Mask s:states)if(a[s])witness.push_back(s);return true;}assert(!mandatory[bx]&&!mandatory[by]);a[bx]=0;if(solve(a))return true;a[bx]=1;a[by]=0;return solve(move(a));}
 bool run(){vector<uint8_t>a(1u<<m,0);for(Mask s:states)a[s]=1;bool ok=solve(move(a));if(ok){vector<uint8_t> f(1u<<m,0);for(Mask s:witness)f[s]=1;for(Mask b:B)assert(f[b]);for(Mask x:witness){assert(!x||child(x,f));for(Mask y:witness)if(pc(x)>pc(y))assert(aug(x,y,f));}}return ok;}
};
string key(const vector<int>&F){string k;k.reserve(2*F.size());for(int i:F){k.push_back(char(i&255));k.push_back(char(i>>8));}return k;}
void printMask(Mask b){cout<<'[';bool first=true;for(;b;b&=b-1){if(!first)cout<<',';first=false;cout<<bit(b);}cout<<']';}
void printGraph(const Graph&g){cout<<"E=";for(auto[u,v]:g.E)cout<<'('<<u<<','<<v<<')';cout<<'\n';}
struct Stats{uint64_t configs=0,nontri=0,uniqueBad=0,greedNodes=0,ribbons=0;};
struct Scan{
 Graph g;vector<Mask>T,O;vector<vector<vector<uint16_t>>> allowed;vector<vector<uint8_t>>bad;
 vector<vector<int>>R;vector<int>next;unordered_set<string>rejected;Stats st;bool stop=true;bool found=false;int maxRibbons=-1;uint64_t progress=0;
 Scan(Graph g_):g(move(g_)),T(trees(g)),R(g.inc()),next(2*g.m()){
  assert(!T.empty());O=orientations(g,T[0]);assert(T.size()<65536);const int m=g.m(),nt=T.size(),no=O.size();
  allowed.resize(nt);for(int t=0;t<nt;t++){allowed[t].resize(1u<<g.rank());
   Mask b=T[t];for(int j=0;j<no;j++){unsigned k=compress(O[j]&b,b);allowed[t][k].push_back(j);}}
  bad.resize(no,vector<uint8_t>(size_t(nt)*nt));for(int j=0;j<no;j++)for(int t=0;t<nt;t++)for(int u=t+1;u<nt;u++)bad[j][size_t(t)*nt+u]=!compatible(g,O[j],T[t],T[u]);
 }
 static unsigned compress(Mask x,Mask b){unsigned k=0,i=0;for(;b;b&=b-1,++i)if(x&(b&-b))k|=1u<<i;return k;}
 void witness(int j,int start,const vector<int>&f,const Greed&G){cout<<"FOUND n="<<g.n<<" m="<<g.m()<<" rank="<<g.rank()<<"\n";printGraph(g);cout<<"orient=";printMask(O[j]);cout<<"\nR=";for(auto&r:R){cout<<'[';for(int x:r)cout<<x/2<<',';cout<<']';}cout<<" startInc="<<start<<"\nB=";for(int t:f)printMask(T[t]);cout<<"\nF=";for(Mask s:G.witness)printMask(s);cout<<"\n";for(int t:f)for(int u:f)if(t<u&&bad[j][size_t(t)*T.size()+u]){cout<<"bad pair=";printMask(T[t]);printMask(T[u]);cout<<'\n';return;}}
 void one(){
  ++st.ribbons;const int m=g.m(),ni=2*m,nt=T.size(),no=O.size();for(auto&r:R)for(size_t k=0;k<r.size();k++)next[r[k]]=r[(k+1)%r.size()];
  vector<vector<int>>F(no*ni);for(int t=0;t<nt;t++){
   Mask b=T[t],seen=0,req=0;int seq[64],j=0;Mask incseen=0;
   for(int k=0;k<ni;k++){assert(!(incseen>>j&1));incseen|=1u<<j;seq[k]=j;int e=j/2;if(b>>e&1){if(!(seen>>e&1)){seen|=1u<<e;if(j&1)req|=1u<<e;}j=next[j];}else j=next[j^1];}
   assert(j==0&&seen==b);unsigned idx=compress(req,b);for(int k=0;k<ni;k++){j=seq[k];for(int o:allowed[t][idx])F[o*ni+j].push_back(t);int e=j/2;if(b>>e&1)idx^=1u<<pc(b&((1u<<e)-1));}
  }
  for(int o=0;o<no;o++)for(int j=0;j<ni;j++){const auto&f=F[o*ni+j];assert(!f.empty());++st.configs;bool nontri=false;for(size_t i=0;i<f.size()&&!nontri;i++)for(size_t k=i+1;k<f.size();k++)if(bad[o][size_t(f[i])*nt+f[k]]){nontri=true;break;}if(!nontri)continue;++st.nontri;string k=key(f);if(rejected.count(k))continue;++st.uniqueBad;vector<Mask>B;for(int t:f)B.push_back(T[t]);Greed G(m,B);bool yes=G.run();st.greedNodes+=G.nodes;if(yes){found=true;witness(o,j,f,G);if(stop)return;}else rejected.insert(move(k));}
  if(st.ribbons%500==0){cerr<<"  ribbons "<<st.ribbons<<" configs "<<st.configs<<" nontri "<<st.nontri<<" unique "<<st.uniqueBad<<" nodes "<<st.greedNodes<<'\n';}
 }
 void rec(int i){if(found&&stop)return;if(maxRibbons>=0&&st.ribbons>=uint64_t(maxRibbons))return;if(i==g.n){one();return;}auto&r=R[i];do{rec(i+1);if(found&&stop)return;if(maxRibbons>=0&&st.ribbons>=uint64_t(maxRibbons))return;}while(next_permutation(r.begin()+1,r.end()));}
 void run(){rec(0);cout<<"STATS n="<<g.n<<" m="<<g.m()<<" trees="<<T.size()<<" orientations="<<O.size()<<" ribbons="<<st.ribbons<<" configs="<<st.configs<<" nontri="<<st.nontri<<" uniqueBad="<<st.uniqueBad<<" nodes="<<st.greedNodes<<" found="<<found<<'\n';}
};
vector<Graph> graphs(int n,int m){vector<Graph>out;for(int a=1;a<=n/2;a++){int b=n-a;if(a*b<m)continue;for(Mask z=0;z<(1u<<(a*b));++z)if(pc(z)==m){Graph g{n,{}};vector<int>row(a),col(b),deg(n);for(Mask q=z;q;q&=q-1){int i=bit(q),u=i/b,v=i%b;row[u]|=1<<v;col[v]|=1<<u;deg[u]++;deg[a+v]++;g.E.push_back({u,a+v});}if(*min_element(deg.begin(),deg.end())<2||!is_sorted(row.begin(),row.end())||!is_sorted(col.begin(),col.end()))continue;if(trees(g).empty())continue;out.push_back(move(g));}}return out;}
int main(int argc,char**argv){int n=argc>1?atoi(argv[1]):7;assert(n>=3&&n<=8);int m0=argc>2?atoi(argv[2]):n+2,m1=argc>3?atoi(argv[3]):n*n/4;int graphidx=argc>4?atoi(argv[4]):-1;int maxR=argc>5?atoi(argv[5]):-1;for(int m=m0;m<=m1;m++){auto gs=graphs(n,m);cout<<"ORDER "<<n<<" SIZE "<<m<<" graphs "<<gs.size()<<'\n';for(int i=0;i<int(gs.size());i++){if(graphidx>=0&&i!=graphidx)continue;cout<<"graph "<<i<<'\n';printGraph(gs[i]);Scan s(gs[i]);s.maxRibbons=maxR;s.run();if(s.found)return 0;}}}
