#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
constexpr int Z=8,N=11,FULL=(1<<14)-1;
using U=array<int,Z>;
using Hist=array<U,N>;
int pc(int x){return __builtin_popcount((unsigned)x);}
int C2(int x){return x*(x-1)/2;}
struct Profile {array<int,N> u{};int c=0;};
vector<Profile> profiles(int h,int L,int r,int z){
 vector<Profile> out;int p=h+r,total=L-r;if(total<0)return out;vector<int> part;
 function<void(int,int)> rec=[&](int left,int hi){
  if(!left){Profile a;for(int j=0;j<p;j++)a.u[j]=1+(j<(int)part.size()?part[j]:0);a.c=C2(p)-C2(h);for(int i=0;i<(int)part.size();i++)for(int j=i+1;j<(int)part.size();j++)a.c+=min(part[i],part[j]);if(z||a.u[0]<=3)out.push_back(a);return;}
  for(int k=min(left,hi);k>=1;k--){part.push_back(k);rec(left-k,k);part.pop_back();}
 };rec(total,total);return out;
}
struct Row {int mask,res;U u;int supp;};
struct Slot {int z,r;};
struct Interval {int lo=20,hi=-1;bool ok()const{return lo<=hi;}void add(int a,int b){lo=min(lo,a);hi=max(hi,b);}};
struct Graph {int lo[Z][N]{},hi[Z][N]{};int fixed[Z]{};};
Graph basegraph(){
 Graph g;for(int z=0;z<Z;z++)for(int r=0;r<N;r++)for(int t=r;t<N;t++){
  int w=r==t?r-1:r+t-5;if(r==t){if(w<0)g.fixed[z]|=1<<r;continue;}
  if(w<0){g.lo[z][r]++;g.lo[z][t]++;}if(w<=0){g.hi[z][r]++;g.hi[z][t]++;}
 }return g;
}
struct Defect {int z,r,t,w;};
void flip(Graph&g,const Defect&a){int z=a.z,r=a.r,t=a.t;if(r==t){g.fixed[z]^=1<<r;return;}int d=a.w>0?1:-1;g.lo[z][r]+=d;g.lo[z][t]+=d;g.hi[z][r]+=d;g.hi[z][t]+=d;}
vector<Graph> graphs[3][8]; // cost and maximum star rank-zero mixed value
void initgraphs(){
 vector<Defect> d;for(int z=0;z<Z;z++)for(int r=0;r<N;r++)for(int t=r;t<N;t++){int w=r==t?r-1:r+t-5;if(w&&abs(w)<=2)d.push_back({z,r,t,w});}
 auto emit=[&](const Graph&g,int cost){int mx=6-g.lo[0][0]-(g.fixed[0]&1);for(int u=0;u<=min(7,mx);u++)graphs[cost][u].push_back(g);};
 Graph g=basegraph();emit(g,0);for(int i=0;i<(int)d.size();i++){auto a=d[i];flip(g,a);emit(g,abs(a.w));if(abs(a.w)==1)for(int j=i+1;j<(int)d.size();j++)if(abs(d[j].w)==1){flip(g,d[j]);emit(g,2);flip(g,d[j]);}flip(g,a);}
}
struct Search {
 int idx,rescue;U s,h,L;vector<pair<int,int>> off;vector<int> bysrc[Z];
 vector<Row> rows;array<int,1<<14> rowid;
 vector<Profile> opt[Z];Profile p[Z];int need[Z][6]{};
 vector<int> candidates[N];vector<Slot> labels;vector<int> order;
 int ownrow[N],ownz[N],ownrank[N],loopmask[1<<14]{};
 int suffixmin[Z+1]{},suffixmax[Z+1]{};
 Graph g;Interval no[Z][6],tight[Z][6];
 vector<int> eligible;
 uint64_t profilecount=0,scenarios=0,nodes=0,tailnodes=0,leaves=0,matchfails=0,pairfails=0;
 set<Hist> survivors;
 Search(int i,U ss,int rr):idx(i),rescue(rr),s(ss){
  rowid.fill(-1);for(int z=0;z<Z;z++){h[z]=12-pc(s[z]);L[z]=0;}
  for(int b=0;b<Z;b++)for(int z=0;z<Z;z++)if(z!=b&&(s[b]>>z&1)){bysrc[b].push_back(off.size());off.emplace_back(b,z);L[z]++;}
  assert(off.size()==14);for(int z=0;z<Z;z++)opt[z]=profiles(h[z],L[z],z==rescue,z);
 }
 void genrows(int b,int mask,U u,int own){
  if(b==Z){int rmask=0,supp=0;for(int z=0;z<Z;z++)if(u[z]){supp|=1<<z;if(!(own>>z&1))rmask|=1<<z;}
   if(rmask&~(1<<rescue))return;rowid[mask]=rows.size();rows.push_back({mask,bool(rmask),u,supp});return;}
  U v=u;v[b]++;genrows(b+1,mask,v,own|(1<<b));for(int j:bysrc[b]){v=u;v[off[j].second]++;genrows(b+1,mask|(1<<j),v,own);}
 }
 // Intersect all coordinate degree intervals with the B comparisons and the row total.
 // Optionally return a safe coordinatewise projection (union over possible star values).
 bool feasible(const Row&a,int z,int r,const Interval (*bound)[6],Interval* out=nullptr){
  if(!a.u[z]||a.u[z]!=p[z].u[r])return false;
  U lo=a.u,hi=a.u;
  for(int w=0;w<Z;w++){
   if(w==z){lo[w]+=g.lo[w][r]+1;hi[w]+=g.hi[w][r]+1;}
   else{auto v=bound[w][a.u[w]];if(!v.ok())return false;lo[w]+=v.lo;hi[w]+=v.hi;}
  }
  bool any=false;
  for(int st=lo[0];st<=min(6,hi[0]);st++){
   if(st+pc(a.supp&s[0]&~1)>9)continue;
   U up=hi;up[0]=st;int sl=st,sh=st;bool ok=true;
   for(int w=1;w<Z;w++){
    int q=9-st-pc(a.supp&s[w]&~1&~(1<<w));if(q<0){ok=false;break;}
    if(q<h[w])up[w]=min(up[w],q);if(up[w]<lo[w]){ok=false;break;}sl+=lo[w];sh+=up[w];
   }
   if(ok&&sl<=19&&19<=sh){any=true;if(!out)return true;out[0].add(st-a.u[0],st-a.u[0]);for(int w=1;w<Z;w++)out[w].add(max(lo[w],19-(sh-up[w]))-a.u[w],min(up[w],19-(sl-lo[w]))-a.u[w]);}
  }return any;
 }
 void makebounds(Interval (*bound)[6],int selected){
  for(int z=0;z<Z;z++){for(int k=0;k<6;k++)bound[z][k]={};for(int r=0;r<N;r++)if(!(g.fixed[z]>>r&1)&&!(r==1&&(selected>>z&1))){int u=p[z].u[r];if(!u){if(!g.lo[z][r])bound[z][0].add(0,0);}else bound[z][u].add(g.lo[z][r],g.hi[z][r]);}}
 }
 struct Cand {int i;U lower,upper;U ranks;};
 vector<Cand> opts[N];vector<int> pre[N+Z];vector<Slot> allLabels;int chosen[N],defcount=0;
 Interval picked[N][Z];
 bool addrow(const Row&a,int sign){
  if(sign<0)for(int z=0;z<Z;z++)if(!need[z][a.u[z]])return false;
  for(int z=0;z<Z;z++)need[z][a.u[z]]+=sign;return true;
 }
 bool finalcheck(int selected){
  Hist uu;for(int x=0;x<N;x++)uu[x]=rows[ownrow[x]].u;sort(uu.begin(),uu.end());survivors.insert(uu);leaves++;return true;
 }
 // Maintain a matching of all chosen physical rows into each color's ranks.
 // This is a necessary projection; future rows are deliberately not fixed.
 bool matchadd(int depth,const Cand&candidate,int (*match)[N]){
  for(int z=0;z<Z;z++){
   auto mask=[&](int x){return x==depth?candidate.ranks[z]:opts[order[x]][chosen[x]].ranks[z];};
   auto aug=[&](auto&&self,int x,int&seen)->bool{for(int m=mask(x)&~seen;m;m&=m-1){int r=__builtin_ctz((unsigned)m);if(seen>>r&1)continue;seen|=1<<r;if(match[z][r]<0||self(self,match[z][r],seen)){match[z][r]=x;return true;}}return false;};
   int seen=0;if(!aug(aug,depth,seen)){matchfails++;return false;}
  }return true;
 }
 bool compatible(const U&lo,int depth){
  for(int x=0;x<depth;x++){int v=0;const U&other=opts[order[x]][chosen[x]].lower;for(int z=0;z<Z;z++)v+=min(lo[z],other[z]);if(v>9){pairfails++;return false;}}return true;
 }
 void dfs(int depth,int rest,int res,int defaults,int selected,const int (*oldmatch)[N]){
  nodes++;if(depth==N){if(!rest&&res==1)finalcheck(selected);return;}
  int l=order[depth];auto lab=allLabels[l];ownz[depth]=lab.z;ownrank[depth]=lab.r;
  for(int k=0;k<(int)opts[l].size();k++){auto&a=opts[l][k];const Row&x=rows[a.i];
   if((x.mask&rest)!=x.mask||res+x.res>1||!compatible(a.lower,depth)||!addrow(x,-1))continue;
   int match[Z][N];for(int z=0;z<Z;z++)copy(oldmatch[z],oldmatch[z]+N,match[z]);
   if(!matchadd(depth,a,match)){addrow(x,1);continue;}
   ownrow[depth]=a.i;chosen[depth]=k;
   dfs(depth+1,rest^x.mask,res+x.res,defaults+(x.u==U{1,1,1,1,1,1,1,1}),selected,match);addrow(x,1);
  }
 }
 void subset(int sel){
  tailnodes++;makebounds(tight,sel);allLabels=labels;vector<int> source;for(int l=0;l<(int)labels.size();l++)source.push_back(l);
  for(int z=0;z<Z;z++)if(sel>>z&1){allLabels.push_back({z,1});source.push_back(labels.size()+z);}assert(allLabels.size()==N);
  order.clear();for(int l=0;l<N;l++){
   auto lab=allLabels[l];opts[l].clear();order.push_back(l);
   for(int i:pre[source[l]]){auto&a=rows[i];Interval bounds[Z];if(!feasible(a,lab.z,lab.r,tight,bounds))continue;Cand c{ i,a.u,a.u,U{} };bool ok=true;for(int z=0;z<Z;z++){
    c.lower[z]+=bounds[z].lo;c.upper[z]+=bounds[z].hi;
    if(z==lab.z)c.ranks[z]=1<<lab.r;else for(int r=0;r<N;r++)if(!(g.fixed[z]>>r&1)&&!(r==1&&(sel>>z&1))&&p[z].u[r]==a.u[z]&&g.lo[z][r]<=bounds[z].hi&&bounds[z].lo<=g.hi[z][r])c.ranks[z]|=1<<r;
    if(!c.ranks[z]){ok=false;break;}}
   if(ok)opts[l].push_back(c);}
   if(opts[l].empty())return;
  }
  sort(order.begin(),order.end(),[&](int a,int b){return opts[a].size()<opts[b].size();});
  // Each pair of loop labels must admit at least one pair of compatible rows.
  for(int q=0;q<N;q++)for(int t=q+1;t<N;t++){
   auto&a=opts[order[q]];auto&b=opts[order[t]];bool ok=false;
   for(auto&x:a){for(auto&y:b){if(rows[x.i].mask&rows[y.i].mask)continue;int v=0;for(int z=0;z<Z;z++)v+=min(x.lower[z],y.lower[z]);if(v<=9){ok=true;break;}}if(ok)break;}
   if(!ok)return;
  }
  int match[Z][N];for(int z=0;z<Z;z++)fill(match[z],match[z]+N,-1);dfs(0,FULL,0,0,sel,match);
 }
 void scenario(const Graph&gg){
  scenarios++;g=gg;makebounds(no,0);labels.clear();for(int z=0;z<Z;z++)for(int m=g.fixed[z];m;m&=m-1)labels.push_back({z,__builtin_ctz((unsigned)m)});
  assert(labels.size()>=6&&labels.size()<=10);for(int l=0;l<(int)labels.size()+Z;l++)pre[l].clear();
  for(int i:eligible){const Row&a=rows[i];int forced=0;for(int z=0;z<Z;z++)if(!no[z][a.u[z]].ok())forced|=1<<z;if(pc(forced)>1)continue;
   for(int l=0;l<(int)labels.size();l++){auto b=labels[l];if(!(forced&~(1<<b.z))&&feasible(a,b.z,b.r,no))pre[l].push_back(i);}
   if(!forced)for(int z=0;z<Z;z++)if(feasible(a,z,1,no))pre[labels.size()+z].push_back(i);
  }
  for(int l=0;l<(int)labels.size();l++)if(pre[l].empty())return;
  int avail=0,k=N-labels.size();for(int z=0;z<Z;z++)if(!pre[labels.size()+z].empty())avail|=1<<z;if(pc(avail)<k)return;
  for(int sel=avail;sel;sel=(sel-1)&avail)if(pc(sel)==k)subset(sel);
 }
 void testprofile(){
  profilecount++;for(int z=0;z<Z;z++){fill(need[z],need[z]+6,0);for(int v:p[z].u)need[z][v]++;}
  eligible.clear();fill(loopmask,loopmask+(1<<14),0);
  for(int i=0;i<(int)rows.size();i++){bool ok=true;for(int z=0;z<Z;z++)if(!need[z][rows[i].u[z]]){ok=false;break;}if(ok)eligible.push_back(i);}
  using State=array<array<int,N>,Z>;set<State> seen;
  function<void(int)> visit=[&](int cost){
   State state;for(int z=0;z<Z;z++)state[z]=p[z].u;if(!seen.insert(state).second)return;
   // Each adjacent descending swap adds its positive difference to the total inversion cost.
   // Every target of inversion cost <=2 can be reached by reversing its bubble sort.
   for(int a=0;a+cost<=2;a++)for(auto&gg:graphs[a][p[0].u[0]]){
    bool ok=true;for(int z=0;z<Z&&ok;z++)for(int r=0;r<N;r++){
     int minD=gg.lo[z][r]+(gg.fixed[z]>>r&1);
     if((!p[z].u[r]&&minD)||(z==0&&p[z].u[r]+minD>6)){ok=false;break;}
    }if(ok)scenario(gg);
   }
   for(int z=0;z<Z;z++)for(int r=0;r+1<N;r++){
    int d=p[z].u[r]-p[z].u[r+1];if(d<=0||cost+d>2)continue;
    swap(p[z].u[r],p[z].u[r+1]);visit(cost+d);swap(p[z].u[r],p[z].u[r+1]);
   }
  };visit(0);
 }
 void choose(int z,int c){if(z==Z){if(c==10)testprofile();return;}if(c+suffixmin[z]>10||c+suffixmax[z]<10)return;for(auto&a:opt[z]){p[z]=a;choose(z+1,c+a.c);}}
 void solve(){
  for(int z=0;z<Z;z++)if(opt[z].empty())return;
  for(int z=Z-1;z>=0;z--){int mi=100,ma=0;for(auto&a:opt[z]){mi=min(mi,a.c);ma=max(ma,a.c);}suffixmin[z]=suffixmin[z+1]+mi;suffixmax[z]=suffixmax[z+1]+ma;}
  if(suffixmin[0]>10||suffixmax[0]<10)return;
  genrows(0,0,U{},0);choose(0,0);
 }
};
int main(int argc,char**argv){initgraphs();int i=0,tested=0,surv=0;U s;while(cin>>s[0]){for(int j=1;j<Z;j++)cin>>s[j];if(argc>1&&i<stoi(argv[1])){i++;continue;}if(argc>2&&i>=stoi(argv[2]))break;
 U h,L{};for(int z=0;z<Z;z++){h[z]=12-pc(s[z]);for(int b=0;b<Z;b++)if(b!=z&&s[b]>>z&1)L[z]++;}int maxNo=0;for(int z=0;z<Z;z++)maxNo+=C2(L[z]);assert(maxNo<=9);
 set<Hist> all;for(int r=0;r<Z;r++)if(h[r]<11&&L[r]){int mx=h[r]+C2(L[r]-1);for(int z=0;z<Z;z++)if(z!=r)mx+=C2(L[z]);if(mx<10)continue;
  Search a(i,s,r);a.solve();tested++;surv+=!a.survivors.empty();cout<<i<<' '<<r<<' '<<a.survivors.size()<<' '<<a.profilecount<<' '<<a.scenarios<<' '<<a.nodes<<' '<<a.tailnodes<<' '<<a.leaves<<' '<<a.matchfails<<' '<<a.pairfails<<endl;
  all.insert(a.survivors.begin(),a.survivors.end());
 }
 if(!all.empty()){cerr<<"SURV "<<i<<' '<<all.size()<<'\n';for(auto&u:all){cout<<"PATTERN "<<i;for(int x:s)cout<<' '<<x;for(auto&v:u)for(int x:v)cout<<' '<<x;cout<<'\n';}}
 i++;if(i%25==0)cerr<<"at "<<i<<" tested "<<tested<<" survive "<<surv<<'\n';}cerr<<"FINAL "<<tested<<' '<<surv<<'\n';}
