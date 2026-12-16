#include <bits/stdc++.h>
using namespace std;
constexpr int q=17,P=18,INF=17,V=48,MAXE=792;
int inv[17],br[P][P],cr[P][P][P][P];
using Mask=uint32_t;using Bits=bitset<MAXE>;
struct Pt{int r,s;array<int,4> v;};struct Chord{Pt a,b;int i,j;};
Pt pt(int r,int s){array<int,2>x=(r==INF?array<int,2>{0,1}:array<int,2>{1,r}),y=(s==INF?array<int,2>{0,1}:array<int,2>{1,s});return {r,s,{x[0]*y[0]%q,x[0]*y[1]%q,x[1]*y[0]%q,x[1]*y[1]%q}};}
int mod(int x){x%=q;return x<0?x+q:x;}
void init(){for(int a=1;a<q;a++)for(int b=1;b<q;b++)if(a*b%q==1)inv[a]=b;for(int a=0;a<P;a++)for(int b=0;b<P;b++)br[a][b]=a==INF?(b==INF?0:q-1):b==INF?1:mod(b-a);for(int a=0;a<P;a++)for(int b=0;b<P;b++)for(int c=0;c<P;c++)for(int d=0;d<P;d++){int den=br[a][d]*br[b][c]%q;cr[a][b][c][d]=den?br[a][c]*br[b][d]%q*inv[den]%q:-1;}}
int pmap(int x,int a,int b,int c){ // a->infty,b->0,c->1
 int den=br[x][a]*br[c][b]%q;if(!den)return INF;return br[x][b]*br[c][a]%q*inv[den]%q;
}
vector<int> masklist(Mask m){vector<int>v;for(int i=0;i<P;i++)if(m>>i&1)v.push_back(i);return v;}
Mask canon(Mask m){auto v=masklist(m);Mask best=(1u<<P)-1;for(int a:v)for(int b:v)if(b!=a)for(int c:v)if(c!=a&&c!=b){Mask z=0;for(int x:v)z|=1u<<pmap(x,a,b,c);best=min(best,z);}return best;}
vector<Mask> reps(int n){set<Mask> s;for(Mask m=0;m<(1u<<P);m++)if(__builtin_popcount(m)==n)s.insert(canon(m));return {s.begin(),s.end()};}
int d3(int a,int b,int c,int d,int e,int f,int g,int h,int i){return a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g);}
bool skew(const Chord&A,const Chord&B){const auto&a=A.a.v;const auto&b=A.b.v;const auto&c=B.a.v;const auto&d=B.b.v;int z=a[0]*d3(b[1],b[2],b[3],c[1],c[2],c[3],d[1],d[2],d[3])-a[1]*d3(b[0],b[2],b[3],c[0],c[2],c[3],d[0],d[2],d[3])+a[2]*d3(b[0],b[1],b[3],c[0],c[1],c[3],d[0],d[1],d[3])-a[3]*d3(b[0],b[1],b[2],c[0],c[1],c[2],d[0],d[1],d[2]);return z%q!=0;}
bool meetCross(const Chord&A,const Chord&B){return cr[A.a.r][A.b.r][B.a.r][B.b.r]==cr[A.a.s][A.b.s][B.a.s][B.b.s];}
struct BC{Chord l;Bits T;array<Bits,16> plane;};
vector<Chord> tc;vector<BC> bc;vector<vector<int>> adj;vector<Bits> tAdj;array<Bits,V> vertexMask;long long dfsNodes=0,matchNodes=0,coverNodes=0;
bool cover(const vector<int>& ids){
 vector<const Bits*> cols;for(auto &m:vertexMask)cols.push_back(&m);for(int i:ids)for(auto &m:bc[i].plane)cols.push_back(&m);
 vector<int> all(cols.size());iota(all.begin(),all.end(),0);Bits allEdges;allEdges.set();
 function<bool(const Bits&,const vector<int>&)> dfs=[&](const Bits& cand,const vector<int>& left){++coverNodes;
  if(left.empty())return true;int best=-1,n=MAXE+1;Bits opts;for(int c:left){Bits b=cand&*cols[c];int k=b.count();if(k<n){n=k;best=c;opts=b;if(!n)return false;if(n==1)break;}}
  for(int e=opts._Find_first();e<MAXE;e=opts._Find_next(e)){vector<int> next;for(int c:left)if(!(*cols[c])[e])next.push_back(c);if(dfs(cand&tAdj[e],next))return true;}return false;
 };return dfs(allEdges,all);
}
bool clique8(Bits cand,int need){if(!need)return true;if((int)cand.count()<need)return false;++matchNodes;
 while((int)cand.count()>=need){int i=cand._Find_first();cand.reset(i);if(clique8(cand&tAdj[i],need-1))return true;}return false;}
bool go(Mask rm,Mask sm){auto R=masklist(rm),S=masklist(sm),r=masklist(((1u<<P)-1)^rm),s=masklist(((1u<<P)-1)^sm);assert(R.size()==6&&S.size()==4&&r.size()==12&&s.size()==14);tc.clear();bc.clear();for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int a=0;a<12;a++)for(int b=0;b<12;b++)if(a!=b)tc.push_back({pt(r[a],S[i]),pt(r[b],S[j]),12*i+a,12*j+b});assert(tc.size()==MAXE);
 for(auto &v:vertexMask)v.reset();for(int i=0;i<MAXE;i++){vertexMask[tc[i].i].set(i);vertexMask[tc[i].j].set(i);}tAdj.assign(MAXE,{});for(int i=0;i<MAXE;i++)for(int j=i+1;j<MAXE;j++)if(skew(tc[i],tc[j])){tAdj[i].set(j);tAdj[j].set(i);}
 for(int i=0;i<6;i++)for(int j=i+1;j<6;j++)for(int a:s)for(int b:s)if(a!=b){Chord l{pt(R[i],a),pt(R[j],b),0,0};
 int pc[17]={};for(int x:r)for(int y:S){
 int dx=br[x][R[i]],dy=br[y][a];assert(dx&&dy);int X=br[x][R[j]]*inv[dx]%q,Y=br[y][b]*inv[dy]%q;assert(X&&Y);pc[Y*inv[X]%q]++;}bool ok=true;for(int c=1;c<q;c++)if(pc[c]<2)ok=false;if(!ok)continue;Bits T;array<Bits,16> planes;for(int k=0;k<MAXE;k++)if(!skew(tc[k],l)){T.set(k);assert(meetCross(tc[k],l));int X=br[tc[k].a.r][R[j]]*inv[br[tc[k].a.r][R[i]]]%q,Y=br[tc[k].a.s][b]*inv[br[tc[k].a.s][a]]%q;int c=Y*inv[X]%q;assert(c);planes[c-1].set(k);}if(T.count()<16)continue;bc.push_back({l,T,planes});}
 int n=bc.size();adj.assign(n,{});long long raw=0,edges=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){auto b=bc[i].T&bc[j].T;if(b.count()<8)continue;raw++;if(!skew(bc[i].l,bc[j].l))continue;uint64_t vv=0;for(int k=b._Find_first();k<MAXE;k=b._Find_next(k)){vv|=1ull<<tc[k].i;vv|=1ull<<tc[k].j;}if(__builtin_popcountll(vv)<16)continue;if(!clique8(b,8))continue;if(!cover({i,j}))continue;adj[i].push_back(j);adj[j].push_back(i);edges++;}
 vector<int> core(n);iota(core.begin(),core.end(),0);vector<char> alive(n,1);vector<int>deg(n);queue<int>q0;for(int i=0;i<n;i++){deg[i]=adj[i].size();if(deg[i]<6)q0.push(i);}while(!q0.empty()){int i=q0.front();q0.pop();if(!alive[i])continue;alive[i]=0;for(int j:adj[i])if(alive[j]&&--deg[j]<6)q0.push(j);}vector<int> cand;for(int i=0;i<n;i++)if(alive[i])cand.push_back(i);vector<int> path;long long nodes0=dfsNodes;function<bool(vector<int>&,int)> dfs=[&](vector<int>&c,int need){++dfsNodes;if(!need)return true;if((int)c.size()<need)return false;for(int k=0;k+need<=(int)c.size();k++){int i=c[k];vector<int>d;set_intersection(c.begin()+k+1,c.end(),adj[i].begin(),adj[i].end(),back_inserter(d));path.push_back(i);if((path.size()<3||cover(path))&&dfs(d,need-1))return true;path.pop_back();}return false;};bool yes=dfs(cand,7);cerr<<"R="<<rm<<" S="<<sm<<" bc="<<n<<" raw="<<raw<<" edges="<<edges<<" core="<<cand.size()<<" nodes="<<dfsNodes-nodes0<<" clique7="<<yes<<" matchnodes="<<matchNodes<<" covernodes="<<coverNodes<<"\n";if(yes){cout<<"SURVIVOR R "<<rm<<" S "<<sm<<"\n";for(int i:path)cout<<bc[i].l.a.r<<" "<<bc[i].l.a.s<<" "<<bc[i].l.b.r<<" "<<bc[i].l.b.s<<"\n";cout.flush();}return yes;}
int main(){init();auto R=reps(6),S=reps(4);assert(R.size()==10&&S.size()==3);int cases=0,survivors=0;for(auto r:R)for(auto s:S){survivors+=go(r,s);cases++;}cout<<"CASES "<<cases<<" SURVIVORS "<<survivors<<" DFS "<<dfsNodes<<" MATCH "<<matchNodes<<" COVER "<<coverNodes<<"\n";return survivors?1:0;}
