// Exact search for 22-link coverings whose every link contains at least two grid points.
// This is a restricted class: singleton/empty links are not represented.
#include <array>
#include <vector>
#include <numeric>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <cassert>
#include <chrono>
using namespace std; using U=uint64_t; using V=array<int,3>;
V add(V a,V b,int k=1){for(int i=0;i<3;i++)a[i]+=k*b[i];return a;}
V sub(V a,V b){return add(a,b,-1);}
V cr(V a,V b){return {a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0]};}
int dot(V a,V b){return inner_product(a.begin(),a.end(),b.begin(),0);}
bool box(V a){return all_of(a.begin(),a.end(),[](int t){return t>=0&&t<4;});}
int pc(U x){return __builtin_popcountll(x);}
int ix(V a){return 16*a[0]+4*a[1]+a[2];}
struct Edge{V a,b,d;U mask;bool before,after;int p,q;};
vector<Edge> es; vector<vector<int>> adj; vector<V> grid; int id[64][64];
void build(){
 for(int p=0;p<64;p++)grid.push_back({p/16,p/4%4,p%4});
 for(int p=0;p<64;p++)for(int q=0;q<64;q++)if(p!=q){
  V a=grid[p],b=grid[q],d=sub(b,a);
  int n=gcd(gcd(abs(d[0]),abs(d[1])),abs(d[2]));for(int&x:d)x/=n;
  U u=0;for(int i=0;i<=n;i++)u|=1ULL<<ix(add(a,d,i));
  id[p][q]=es.size();es.push_back({a,b,d,u,box(add(a,d,-1)),box(add(b,d)),p,q});
 }
 adj.resize(es.size());long long arcs=0;
 for(int i=0;i<(int)es.size();i++)for(int j=0;j<(int)es.size();j++){
  auto a=es[i],b=es[j];
  if(pc(a.mask&b.mask)>1||pc(a.mask|b.mask)<3)continue;
  V c=cr(a.d,b.d);if(c==V{0,0,0})continue;
  V w=sub(b.a,a.b);if(dot(w,c))continue;
  int k=0;while(!c[k])k++;
  int alpha=cr(w,b.d)[k],beta=cr(a.d,w)[k],den=c[k];
  if(den<0){den=-den;alpha=-alpha;beta=-beta;}
  if(alpha<0||beta<0||(a.after&&alpha>=den)||(b.before&&beta>=den))continue;
  adj[i].push_back(j);arcs++;
 }
 cerr<<"states="<<es.size()<<" arcs="<<arcs<<"\n";
 assert(es.size()==4032&&arcs==297360);
}
// Regression control: the known 22-link near-witness has 22 rich links,
// valid exact transitions, and misses precisely (2,0,0),(2,3,0).
void validate_near_witness(){
 vector<V> v={{0,3,1},{0,-1,1},{3,5,1},{3,0,1},{3,0,3},
 {0,0,3},{3,3,0},{3,0,0},{0,3,3},{3,3,3},{0,-6,0},
 {0,4,0},{3,1,3},{0,1,3},{1,3,0},{1,-1,0},{4,2,3},
 {-1,2,3},{3,2,-1},{0,-1,2},{0,3,2},{4,3,2},{1,0,2}};
 vector<int> path;U cover=0;
 for(int i=0;i<22;i++){
  V seg=sub(v[i+1],v[i]);int n=gcd(gcd(abs(seg[0]),abs(seg[1])),abs(seg[2]));
  V dir=seg;for(int&x:dir)x/=n;
  vector<pair<int,int>> pts;
  for(int p=0;p<64;p++){
   V diff=sub(grid[p],v[i]);if(cr(diff,dir)!=V{0,0,0})continue;
   int t=0;for(int k=0;k<3;k++)if(dir[k]){assert(diff[k]%dir[k]==0);t=diff[k]/dir[k];break;}
   if(t>=0&&t<=n&&add(v[i],dir,t)==grid[p])pts.push_back({t,p});
  }
  sort(pts.begin(),pts.end());assert(pts.size()>=2);
  int e=id[pts.front().second][pts.back().second];path.push_back(e);cover|=es[e].mask;
 }
 for(int i=0;i<21;i++)assert(find(adj[path[i]].begin(),adj[path[i]].end(),path[i+1])!=adj[path[i]].end());
 assert(cover==(~U(0)^((U(1)<<32)|(U(1)<<44))));
 cerr<<"known 22-link near-witness transition regression PASS (62/64)\\n";
}
bool canonical(int e){
 auto a=es[e];V s={0,1,2};
 do{for(int r=0;r<8;r++){
  V x,y;for(int i=0;i<3;i++){x[i]=a.a[s[i]];y[i]=a.b[s[i]];
   if(r>>i&1){x[i]=3-x[i];y[i]=3-y[i];}}
  if(id[ix(x)][ix(y)]<e)return false;
 }}while(next_permutation(s.begin(),s.end()));
 return true;
}
U cov[23],crossed[23][23];int delta[23],trace[23];
long long nodes=0,depth[23]={},reachprune=0;
vector<int> seen,queuev,distv;int stamp=0;chrono::steady_clock::time_point t0;
bool reach(int k,int e){
 int active[22],budget[22],na=0;
 for(int c=1;c<=k;c++){
  int b=delta[c]+3-pc(crossed[k][c]);
  if(b<0)return false;
  if(b<4){active[na]=c;budget[na++]=b;}
 }
 U potential=cov[k];stamp++;queuev={e};distv={0};seen[e]=stamp;
 for(size_t i=0;i<queuev.size();i++){
  if(distv[i]==22-k)continue;
  for(int j:adj[queuev[i]])if(seen[j]!=stamp){
   U m=es[j].mask;bool ok=true;
   for(int z=0;z<na;z++)if(pc(m&cov[active[z]]&~crossed[k][active[z]])>budget[z]){ok=false;break;}
   if(!ok)continue;
   seen[j]=stamp;potential|=m;
   if(potential==~0ULL)return true;
   queuev.push_back(j);distv.push_back(distv[i]+1);
  }
 }
 return potential==~0ULL;
}
bool dfs(int k,int e){
 nodes++;depth[k]++;
 if(k==22)return cov[k]==~0ULL;
 if((nodes&0x3ffff)==0)cerr<<"nodes="<<nodes<<" sec="
  <<chrono::duration<double>(chrono::steady_clock::now()-t0).count()
  <<" depth="<<k<<"\n";
 if(k>=7&&!reach(k,e)){reachprune++;return false;}
 for(int j:adj[e]){
  U m=es[j].mask,u=cov[k]|m;int d=pc(u)-3*(k+1);
  if(d < -3 || d > 1)continue;
  bool ok=true;
  for(int c=0;c<=k;c++)if(pc(u&~cov[c])>3*(k+1-c)+1){ok=false;break;}
  if(!ok)continue;
  for(int c=1;c<=k;c++){
   crossed[k+1][c]=crossed[k][c]|(m&cov[c]);
   if(pc(crossed[k+1][c])>delta[c]+3){ok=false;break;}
  }
  if(!ok)continue;
  crossed[k+1][k+1]=0;cov[k+1]=u;delta[k+1]=d;trace[k+1]=j;
  if(dfs(k+1,j))return true;
 }
 return false;
}
int main(){
 build();validate_near_witness();seen.resize(es.size());t0=chrono::steady_clock::now();int count=0;
 for(int e=0;e<(int)es.size();e++)if(pc(es[e].mask)>=2&&canonical(e)){
  long long n=nodes;cov[1]=es[e].mask;delta[1]=pc(cov[1])-3;
  trace[1]=e;crossed[1][1]=0;
  if(dfs(1,e)){
   cerr<<"SAT: 22-link covering with all links grid-rich\n";
   for(int i=1;i<=22;i++)cout<<es[trace[i]].p<<" "<<es[trace[i]].q<<"\n";
   return 0;
  }
  cerr<<"finish "<<++count<<" "<<nodes-n<<" nodes\n";
 }
 cerr<<"UNSAT in the all-links-grid-rich class: "<<count
     <<" symmetry starts, "<<nodes<<" nodes, "<<reachprune<<" reach prunes\n";
 for(int i=1;i<=22;i++)cerr<<i<<":"<<depth[i]<<" ";
 cerr<<endl;
 return 0;
}
