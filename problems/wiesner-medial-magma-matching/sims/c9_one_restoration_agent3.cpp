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
  if(!left){Profile a;for(int j=0;j<p;j++)a.u[j]=1+(j<(int)part.size()?part[j]:0);a.c=C2(p)-C2(h);for(int i=0;i<(int)part.size();i++)for(int j=i+1;j<(int)part.size();j++)a.c+=min(part[i],part[j]);if(z||a.u[0]<=2)out.push_back(a);return;}
  for(int k=min(left,hi);k>=1;k--){part.push_back(k);rec(left-k,k);part.pop_back();}
 };rec(total,total);return out;
}
struct Row {int mask,res;U u;int supp;};
struct Slot {int z,r;};
struct Interval {int lo=20,hi=-1;bool ok()const{return lo<=hi;}void add(int a,int b){lo=min(lo,a);hi=max(hi,b);}};
struct Graph {int lo[Z][N]{},hi[Z][N]{};int fixed[Z]{};};
struct Local {array<int,N> lo{},hi{};int fixed=0,cost=0;};
vector<Local> localgraphs[4];
void initgraphs(){
 Local g;vector<array<int,3>> slots;
 for(int r=0;r<N;r++)for(int t=r;t<N;t++){
  int w=r==t?r-1:r+t-5;if(w&&abs(w)<=3)slots.push_back({r,t,w});
  if(r==t){if(w<0)g.fixed|=1<<r;continue;}
  if(w<0){g.lo[r]++;g.lo[t]++;}if(w<=0){g.hi[r]++;g.hi[t]++;}
 }
 auto flip=[&](const array<int,3>&a,int sign){int r=a[0],t=a[1],w=a[2];if(r==t){g.fixed^=1<<r;return;}int d=(w>0?1:-1)*sign;g.lo[r]+=d;g.lo[t]+=d;g.hi[r]+=d;g.hi[t]+=d;};
 function<void(int,int)> rec=[&](int first,int cost){g.cost=cost;localgraphs[cost].push_back(g);for(int i=first;i<(int)slots.size();i++){auto a=slots[i];if(cost+abs(a[2])>3)continue;flip(a,1);rec(i+1,cost+abs(a[2]));flip(a,-1);}};rec(0,0);
}
struct LOpt {Local graph;array<int,N> u;int cost,restoreRank;};
vector<LOpt> localopts(Profile base,int z,bool restored){
 vector<LOpt> out;int p=0;for(int u:base.u)p+=u>0;
 int lower=(restored?p-5+(z==0):0)+(z==0?base.u[0]-1:0);
 if(lower>3)return out;
 set<array<int,N>> seen;
 function<void(int)> visit=[&](int B){
  if(!seen.insert(base.u).second)return;
  for(int A=0;A+B<=3;A++)if(A+B>=lower)for(const auto&gg:localgraphs[A]){
   bool ok=true;int mandatoryZero=0,possibleZero=0;
   for(int r=0;r<N;r++){
    int lo=gg.lo[r]+(gg.fixed>>r&1),hi=gg.hi[r]+(gg.fixed>>r&1)+(r==1);
    if(z==0&&base.u[r]+lo>6){ok=false;break;}
    if(!base.u[r]){if(lo)mandatoryZero|=1<<r;if(hi)possibleZero|=1<<r;}
   }if(!ok)continue;
   if(!restored){if(!mandatoryZero)out.push_back({gg,base.u,A+B,-1});}
   else if(pc(mandatoryZero)<=1)for(int m=possibleZero;m;m&=m-1){int r=__builtin_ctz((unsigned)m);if(mandatoryZero&~(1<<r))continue;out.push_back({gg,base.u,A+B,r});}
  }
  for(int r=0;r+1<N;r++){int d=base.u[r]-base.u[r+1];if(d<=0||B+d>3)continue;swap(base.u[r],base.u[r+1]);visit(B+d);swap(base.u[r],base.u[r+1]);}
 };visit(0);return out;
}
struct Search {
 int idx,rescue;U s,h,L;vector<pair<int,int>> off;vector<int> bysrc[Z];
 vector<Row> rows;array<int,1<<14> rowid;
 vector<Profile> opt[Z];Profile p[Z];int need[Z][6]{};
 vector<int> candidates[N];vector<Slot> labels;vector<int> order;
 int ownrow[N],ownz[N],ownrank[N],loopmask[1<<14]{};
 int suffixmin[Z+1]{},suffixmax[Z+1]{};
 Graph g;Interval no[Z][6],tight[Z][6],restoreNo,restoreTight;int rc=-1,rr=-1;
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
   if(rmask&~(rescue<0?0:(1<<rescue)))return;rowid[mask]=rows.size();rows.push_back({mask,bool(rmask),u,supp});return;}
  U v=u;v[b]++;genrows(b+1,mask,v,own|(1<<b));for(int j:bysrc[b]){v=u;v[off[j].second]++;genrows(b+1,mask|(1<<j),v,own);}
 }
 // Intersect all coordinate degree intervals with the B comparisons and the row total.
 // Optionally return a safe coordinatewise projection (union over possible star values).
 bool feasible(const Row&a,int z,int r,const Interval (*bound)[6],Interval* out=nullptr,int flag=0){
  if(a.u[z]!=p[z].u[r]||(flag&&a.u[rc]))return false;
  if(z==rc&&((r==rr)!=bool(flag)))return false;
  if(!a.u[z]&&!(flag&&z==rc&&r==rr))return false;
  int supp=a.supp|(flag?(1<<rc):0);
  U lo=a.u,hi=a.u;
  for(int w=0;w<Z;w++){
   if(w==z){lo[w]+=g.lo[w][r]+1;hi[w]+=g.hi[w][r]+1;}
   else{auto v=(flag&&w==rc)?(bound==no?restoreNo:restoreTight):bound[w][a.u[w]];if(!v.ok())return false;lo[w]+=v.lo;hi[w]+=v.hi;}
  }
  bool any=false;
  for(int st=lo[0];st<=min(6,hi[0]);st++){
   if(st+pc(supp&s[0]&~1)>9)continue;
   U up=hi;up[0]=st;int sl=st,sh=st;bool ok=true;
   for(int w=1;w<Z;w++){
    int q=9-st-pc(supp&s[w]&~1&~(1<<w));if(q<0){ok=false;break;}
    if(q<h[w])up[w]=min(up[w],q);if(up[w]<lo[w]){ok=false;break;}sl+=lo[w];sh+=up[w];
   }
   if(ok&&sl<=19&&19<=sh){any=true;if(!out)return true;out[0].add(st-a.u[0],st-a.u[0]);for(int w=1;w<Z;w++)out[w].add(max(lo[w],19-(sh-up[w]))-a.u[w],min(up[w],19-(sl-lo[w]))-a.u[w]);}
  }return any;
 }
 void makebounds(Interval (*bound)[6],int selected){
  auto&extra=bound==no?restoreNo:restoreTight;extra={};
  for(int z=0;z<Z;z++){for(int k=0;k<6;k++)bound[z][k]={};for(int r=0;r<N;r++)if(!(g.fixed[z]>>r&1)&&!(r==1&&(selected>>z&1))){
   int u=p[z].u[r];if(z==rc&&r==rr){if(g.hi[z][r]>=1)extra.add(max(1,g.lo[z][r]),g.hi[z][r]);continue;}
   if(!u){if(!g.lo[z][r])bound[z][0].add(0,0);}else bound[z][u].add(g.lo[z][r],g.hi[z][r]);
  }}
 }
 struct Cand {int i,flag;U lower,upper;U ranks;};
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
 void dfs(int depth,int rest,int res,int restored,int selected,const int (*oldmatch)[N]){
  nodes++;if(depth==N){if(!rest&&res==(rescue>=0)&&restored==1)finalcheck(selected);return;}
  int l=order[depth];auto lab=allLabels[l];ownz[depth]=lab.z;ownrank[depth]=lab.r;
  for(int k=0;k<(int)opts[l].size();k++){auto&a=opts[l][k];const Row&x=rows[a.i];
   if((x.mask&rest)!=x.mask||res+x.res>(rescue>=0)||restored+a.flag>1||!compatible(a.lower,depth)||!addrow(x,-1))continue;
   int match[Z][N];for(int z=0;z<Z;z++)copy(oldmatch[z],oldmatch[z]+N,match[z]);
   if(!matchadd(depth,a,match)){addrow(x,1);continue;}
   ownrow[depth]=a.i;chosen[depth]=k;
   dfs(depth+1,rest^x.mask,res+x.res,restored+a.flag,selected,match);addrow(x,1);
  }
 }
 void subset(int sel){
  tailnodes++;makebounds(tight,sel);allLabels=labels;vector<int> source;for(int l=0;l<(int)labels.size();l++)source.push_back(l);
  for(int z=0;z<Z;z++)if(sel>>z&1){allLabels.push_back({z,1});source.push_back(labels.size()+z);}assert(allLabels.size()==N);
  order.clear();for(int l=0;l<N;l++){
   auto lab=allLabels[l];opts[l].clear();order.push_back(l);
   for(int v:pre[source[l]]){int i=v/2,flag=v%2;auto&a=rows[i];Interval bounds[Z];if(!feasible(a,lab.z,lab.r,tight,bounds,flag))continue;Cand c{ i,flag,a.u,a.u,U{} };bool ok=true;for(int z=0;z<Z;z++){
    c.lower[z]+=bounds[z].lo;c.upper[z]+=bounds[z].hi;
    if(z==lab.z)c.ranks[z]=1<<lab.r;else for(int r=0;r<N;r++)if(!(g.fixed[z]>>r&1)&&!(r==1&&(sel>>z&1))&&p[z].u[r]==a.u[z]&&(z!=rc||((r==rr)==bool(flag)))&&g.lo[z][r]<=bounds[z].hi&&bounds[z].lo<=g.hi[z][r])c.ranks[z]|=1<<r;
    if(!c.ranks[z]){ok=false;break;}}
   if(ok)opts[l].push_back(c);}
   if(opts[l].empty())return;
  }
  sort(order.begin(),order.end(),[&](int a,int b){return opts[a].size()<opts[b].size();});
  // Each pair of loop labels must admit at least one pair of compatible rows.
  for(int q=0;q<N;q++)for(int t=q+1;t<N;t++){
   auto&a=opts[order[q]];auto&b=opts[order[t]];bool ok=false;
   for(auto&x:a){for(auto&y:b){if((rows[x.i].mask&rows[y.i].mask)||(x.flag&&y.flag))continue;int v=0;for(int z=0;z<Z;z++)v+=min(x.lower[z],y.lower[z]);if(v<=9){ok=true;break;}}if(ok)break;}
   if(!ok)return;
  }
  int match[Z][N];for(int z=0;z<Z;z++)fill(match[z],match[z]+N,-1);dfs(0,FULL,0,0,sel,match);
 }
 void scenario(const Graph&gg){
  scenarios++;g=gg;makebounds(no,0);labels.clear();for(int z=0;z<Z;z++)for(int m=g.fixed[z];m;m&=m-1)labels.push_back({z,__builtin_ctz((unsigned)m)});
  assert(labels.size()>=5&&labels.size()<=11);for(int l=0;l<(int)labels.size()+Z;l++)pre[l].clear();
  for(int i:eligible){const Row&a=rows[i];for(int flag=0;flag<=1;flag++){
   if(flag&&a.u[rc])continue;
   int forced=0;for(int z=0;z<Z;z++){auto v=(flag&&z==rc)?restoreNo:no[z][a.u[z]];if(!v.ok())forced|=1<<z;}if(pc(forced)>1)continue;
   for(int l=0;l<(int)labels.size();l++){auto b=labels[l];if(!(forced&~(1<<b.z))&&feasible(a,b.z,b.r,no,nullptr,flag))pre[l].push_back(2*i+flag);}
   // A selected rank-one loop is optional, so it may be a restoration rank even if its no-loop interval is empty.
   for(int z=0;z<Z;z++)if(!(forced&~(1<<z))&&feasible(a,z,1,no,nullptr,flag))pre[labels.size()+z].push_back(2*i+flag);
  }}
  for(int l=0;l<(int)labels.size();l++)if(pre[l].empty())return;
  int avail=0,k=N-labels.size();for(int z=0;z<Z;z++)if(!pre[labels.size()+z].empty())avail|=1<<z;if(pc(avail)<k)return;
  for(int sel=avail;;sel=(sel-1)&avail){if(pc(sel)==k)subset(sel);if(!sel)break;}
 }
 void testprofile(){
  profilecount++;for(int z=0;z<Z;z++){fill(need[z],need[z]+6,0);for(int v:p[z].u)need[z][v]++;}
  eligible.clear();fill(loopmask,loopmask+(1<<14),0);
  for(int i=0;i<(int)rows.size();i++){bool ok=true;for(int z=0;z<Z;z++)if(!need[z][rows[i].u[z]]){ok=false;break;}if(ok)eligible.push_back(i);}
  // Every genuine restoration spends its local rank budget. Generate each color separately,
  // then combine only options whose total cost is at most three.
  array<Profile,Z> original;copy(p,p+Z,original.begin());int sigma=p[0].u[0]-1;
  for(rc=0;rc<Z;rc++){
   int pp=0;for(int u:original[rc].u)pp+=u>0;
   if(pp-5+(rc==0)+sigma>3||pp==N)continue;
   vector<LOpt> opt[Z];int mincost[Z],suffix[Z+1]{};bool ok=true;
   for(int z=0;z<Z;z++){opt[z]=localopts(original[z],z,z==rc);if(opt[z].empty()){ok=false;break;}mincost[z]=100;for(auto&a:opt[z])mincost[z]=min(mincost[z],a.cost);}
   if(!ok)continue;for(int z=Z-1;z>=0;z--)suffix[z]=suffix[z+1]+mincost[z];if(suffix[0]>3)continue;
   Graph gg;
   function<void(int,int)> combine=[&](int z,int used){
    if(z==Z){scenario(gg);return;}
    for(auto&a:opt[z])if(used+a.cost+suffix[z+1]<=3){
     p[z].u=a.u;gg.fixed[z]=a.graph.fixed;copy(a.graph.lo.begin(),a.graph.lo.end(),gg.lo[z]);copy(a.graph.hi.begin(),a.graph.hi.end(),gg.hi[z]);if(z==rc)rr=a.restoreRank;
     combine(z+1,used+a.cost);
    }
   };combine(0,0);copy(original.begin(),original.end(),p);
  }

 }
 void choose(int z,int c){if(z==Z){if(c==9)testprofile();return;}if(c+suffixmin[z]>9||c+suffixmax[z]<9)return;for(auto&a:opt[z]){p[z]=a;choose(z+1,c+a.c);}}
 void solve(){
  for(int z=0;z<Z;z++)if(opt[z].empty())return;
  for(int z=Z-1;z>=0;z--){int mi=100,ma=0;for(auto&a:opt[z]){mi=min(mi,a.c);ma=max(ma,a.c);}suffixmin[z]=suffixmin[z+1]+mi;suffixmax[z]=suffixmax[z+1]+ma;}
  if(suffixmin[0]>9||suffixmax[0]<9)return;
  genrows(0,0,U{},0);choose(0,0);
 }
};
int main(int argc,char**argv){initgraphs();int i=0,tested=0,surv=0;U s;while(cin>>s[0]){for(int j=1;j<Z;j++)cin>>s[j];if(argc>1&&i<stoi(argv[1])){i++;continue;}if(argc>2&&i>=stoi(argv[2]))break;
 U h,L{};for(int z=0;z<Z;z++){h[z]=12-pc(s[z]);for(int b=0;b<Z;b++)if(b!=z&&s[b]>>z&1)L[z]++;}int maxNo=0;for(int z=0;z<Z;z++)maxNo+=C2(L[z]);assert(maxNo<=9);
 set<Hist> all;for(int r=-1;r<Z;r++){
  if(r<0){if(maxNo<9)continue;}
  else{if(h[r]==11||!L[r])continue;int mx=h[r]+C2(L[r]-1);for(int z=0;z<Z;z++)if(z!=r)mx+=C2(L[z]);if(mx<9)continue;}
  Search a(i,s,r);a.solve();tested++;surv+=!a.survivors.empty();cout<<i<<' '<<r<<' '<<a.survivors.size()<<' '<<a.profilecount<<' '<<a.scenarios<<' '<<a.nodes<<' '<<a.tailnodes<<' '<<a.leaves<<' '<<a.matchfails<<' '<<a.pairfails<<endl;
  all.insert(a.survivors.begin(),a.survivors.end());
 }
 if(!all.empty()){cerr<<"SURV "<<i<<' '<<all.size()<<'\n';for(auto&u:all){cout<<"PATTERN "<<i;for(int x:s)cout<<' '<<x;for(auto&v:u)for(int x:v)cout<<' '<<x;cout<<'\n';}}
 i++;if(i%25==0)cerr<<"at "<<i<<" tested "<<tested<<" survive "<<surv<<'\n';}cerr<<"FINAL "<<tested<<' '<<surv<<'\n';}
