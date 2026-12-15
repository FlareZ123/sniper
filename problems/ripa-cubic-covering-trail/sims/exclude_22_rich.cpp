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
U cov[23],crossed[23][23],runMask[23],componentUnion[23];int delta[23],trace[23],lowCount[23],highRuns[23],runLength[23],closedRunDeficit[23],closedOverlap[23],lastHigh[23],lastSize[23];
long long nodes=0,depth[23]={},reachprune=0;
vector<long long> seen;vector<int> queuev,distv;long long stamp=0;chrono::steady_clock::time_point t0;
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
 if(k==22){
  if(cov[k]!=~0ULL)return false;
  int sep=lowCount[k]+1-highRuns[k];
  int runDef=lastHigh[k]?3*runLength[k]+1-pc(runMask[k]):0;
  int overlap=closedOverlap[k]+(lastHigh[k]?pc(runMask[k]&componentUnion[k]):0);
  assert(sep+closedRunDeficit[k]+runDef+overlap==3);
  return true;
 }
 if((nodes&0x3ffff)==0)cerr<<"nodes="<<nodes<<" sec="
  <<chrono::duration<double>(chrono::steady_clock::now()-t0).count()
  <<" depth="<<k<<"\n";
 if(k>=7&&!reach(k,e)){reachprune++;return false;}
 for(int j:adj[e]){
  U m=es[j].mask,u=cov[k]|m;int d=pc(u)-3*(k+1);
  if(d < -3 || d > 1)continue;
  bool ok=true;
  for(int c=1;c<=k;c++){
   crossed[k+1][c]=crossed[k][c]|(m&cov[c]);
   if(pc(crossed[k+1][c])>delta[c]+3){ok=false;break;}
  }
  if(!ok)continue;
  // Exact union of links c+1,...,k+1 is the new coverage outside C_c
  // together with points of C_c hit by that subchain.
  for(int c=0;c<=k;c++){
   U block=(u&~cov[c])|(c==0?U(0):crossed[k+1][c]);
   if(pc(block)>3*(k+1-c)+1){ok=false;break;}
  }
  if(!ok)continue;
  crossed[k+1][k+1]=0;cov[k+1]=u;delta[k+1]=d;trace[k+1]=j;
  // Exact three-unit deficit accounting: separator defect + high-run
  // capacity defects + component overlap equals 3 for a full covering.
  lowCount[k+1]=lowCount[k];highRuns[k+1]=highRuns[k];
  runLength[k+1]=runLength[k];runMask[k+1]=runMask[k];lastSize[k+1]=lastSize[k];
  componentUnion[k+1]=componentUnion[k];closedRunDeficit[k+1]=closedRunDeficit[k];
  closedOverlap[k+1]=closedOverlap[k];lastHigh[k+1]=lastHigh[k];
  if(pc(m)>=3){
   lastSize[k+1]=pc(m);
   if(lastHigh[k]){runLength[k+1]++;runMask[k+1]|=m;}
   else{highRuns[k+1]++;runLength[k+1]=1;runMask[k+1]=m;lastHigh[k+1]=1;}
  }else{
   if(lastHigh[k]){
    closedRunDeficit[k+1]+=3*runLength[k]+1-pc(runMask[k]);
    closedOverlap[k+1]+=pc(runMask[k]&componentUnion[k]);
    componentUnion[k+1]|=runMask[k];
   }
   runLength[k+1]=0;runMask[k+1]=0;lastHigh[k+1]=0;lastSize[k+1]=2;lowCount[k+1]++;
   closedOverlap[k+1]+=pc(m&componentUnion[k+1]);
   componentUnion[k+1]|=m;
  }
  int sep=lowCount[k+1]+1-highRuns[k+1];
  int sepMin=max(0,sep-(lastHigh[k+1]?0:1));
  int runDef=lastHigh[k+1]?3*runLength[k+1]+1-pc(runMask[k+1]):0;
  // By the exact two-link capacity cut, a new high link adds at most 3
  // points after a 4-point link; after a 3-point link it can add at most 4,
  // but then it is a 4-point link, so the active run deficit drops at most once.
  int runDefMin=max(0,runDef-(lastHigh[k+1]&&lastSize[k+1]==3?1:0));
  int overlapMin=closedOverlap[k+1]+(lastHigh[k+1]?pc(runMask[k+1]&componentUnion[k+1]):0);
  if(sepMin+closedRunDeficit[k+1]+runDefMin+overlapMin>3)continue;
  if(dfs(k+1,j))return true;
 }
 return false;
}
int main(){
 build();validate_near_witness();seen.resize(es.size());t0=chrono::steady_clock::now();int count=0;
 for(int e=0;e<(int)es.size();e++)if(pc(es[e].mask)>=2&&canonical(e)){
  long long n=nodes;cov[1]=es[e].mask;delta[1]=pc(cov[1])-3;
  trace[1]=e;crossed[1][1]=0;lastSize[1]=pc(cov[1]);lowCount[1]=pc(cov[1])==2;highRuns[1]=pc(cov[1])>=3;runLength[1]=pc(cov[1])>=3?1:0;runMask[1]=pc(cov[1])>=3?cov[1]:0;lastHigh[1]=pc(cov[1])>=3;componentUnion[1]=pc(cov[1])==2?cov[1]:0;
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
