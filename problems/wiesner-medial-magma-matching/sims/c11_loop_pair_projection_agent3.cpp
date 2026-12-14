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
Graph graph(int zz=-1,int a=-1,int b=-1){
 Graph g;for(int z=0;z<Z;z++)for(int r=0;r<N;r++)for(int s=r;s<N;s++){
  int w=r==s?r-1:r+s-5;bool must=w<0,may=w<=0;
  if(z==zz&&r==a&&s==b){assert(abs(w)==1);must=may=w>0;}
  if(r==s){if(must)g.fixed[z]|=1<<r;continue;}
  if(must){g.lo[z][r]++;g.lo[z][s]++;}if(may){g.hi[z][r]++;g.hi[z][s]++;}
 }return g;
}
struct Search {
 int idx,rescue;U s,h,L;vector<pair<int,int>> off;vector<int> bysrc[Z];
 vector<Row> rows;array<int,1<<14> rowid;
 vector<Profile> opt[Z];Profile p[Z];int need[Z][6]{};
 vector<int> candidates[Z+1];vector<Slot> labels;vector<int> order;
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
 bool addrow(const Row&a,int sign){
  if(sign<0)for(int z=0;z<Z;z++)if(!need[z][a.u[z]])return false;
  for(int z=0;z<Z;z++)need[z][a.u[z]]+=sign;return true;
 }
 bool finalcheck(int selected){
  makebounds(tight,selected);Interval bounds[N][Z];
  for(int x=0;x<N;x++)if(!feasible(rows[ownrow[x]],ownz[x],ownrank[x],tight,bounds[x]))return false;
  // Match every color's physical rows bijectively to ranks. Selected loop ranks
  // are fixed, unselected ranks have no loop. Only local degree intervals are used.
  for(int z=0;z<Z;z++){
   int masks[N]{};for(int x=0;x<N;x++){
    int u=rows[ownrow[x]].u[z];if(ownz[x]==z)masks[x]=1<<ownrank[x];
    else for(int r=0;r<N;r++)if(!(g.fixed[z]>>r&1)&&!(r==1&&(selected>>z&1))&&p[z].u[r]==u&&g.lo[z][r]<=bounds[x][z].hi&&bounds[x][z].lo<=g.hi[z][r])masks[x]|=1<<r;
   }
   sort(masks,masks+N,[](int a,int b){return pc(a)<pc(b);});int match[N];fill(match,match+N,-1);
   function<bool(int,int&)> aug=[&](int x,int&seen){for(int m=masks[x]&~seen;m;m&=m-1){int r=__builtin_ctz((unsigned)m);if(seen>>r&1)continue;seen|=1<<r;if(match[r]<0||aug(match[r],seen)){match[r]=x;return true;}}return false;};
   for(int x=0;x<N;x++){int seen=0;if(!aug(x,seen)){matchfails++;return false;}}
  }
  // Pairwise overlap is monotone in each full histogram coordinate.
  for(int x=0;x<N;x++)for(int y=x+1;y<N;y++){int v=0;for(int z=0;z<Z;z++)v+=min(rows[ownrow[x]].u[z]+bounds[x][z].lo,rows[ownrow[y]].u[z]+bounds[y][z].lo);if(v>9){pairfails++;return false;}}
  Hist uu;for(int x=0;x<N;x++)uu[x]=rows[ownrow[x]].u;sort(uu.begin(),uu.end());survivors.insert(uu);leaves++;return true;
 }
 bool labeltail(int depth,int selected){
  if(depth==N)return finalcheck(selected);
  int m=loopmask[rows[ownrow[depth]].mask]&~selected;
  for(;m;m&=m-1){int z=__builtin_ctz((unsigned)m);ownz[depth]=z;ownrank[depth]=1;if(labeltail(depth+1,selected|(1<<z)))return true;}
  return false;
 }
 void tail(int depth,int rest,int res,int prev){
  tailnodes++;
  if(depth==N){if(!rest&&res==1)labeltail(labels.size(),0);return;}
  if(depth==N-1){if(rest<prev||rowid[rest]<0||!loopmask[rest])return;int i=rowid[rest];const Row&x=rows[i];if(res+x.res!=1||!addrow(x,-1))return;ownrow[depth]=i;tail(depth+1,0,res+x.res,rest);addrow(x,1);return;}
  for(int m=rest;;m=(m-1)&rest){if(m>=prev&&rowid[m]>=0&&loopmask[m]){int i=rowid[m];const Row&x=rows[i];if(res+x.res<=1&&addrow(x,-1)){ownrow[depth]=i;tail(depth+1,rest^m,res+x.res,m);addrow(x,1);}}if(!m)break;}
 }
 void dfs(int depth,int rest,int res){
  nodes++;if(depth==(int)labels.size()){tail(depth,rest,res,0);return;}
  int l=order[depth];auto lab=labels[l];ownz[depth]=lab.z;ownrank[depth]=lab.r;
  for(int i:candidates[l]){const Row&x=rows[i];if((x.mask&rest)!=x.mask||res+x.res>1||!addrow(x,-1))continue;ownrow[depth]=i;dfs(depth+1,rest^x.mask,res+x.res);addrow(x,1);}
 }
 void scenario(const Graph&gg){
  scenarios++;g=gg;makebounds(no,0);labels.clear();for(int z=0;z<Z;z++)for(int m=g.fixed[z];m;m&=m-1)labels.push_back({z,__builtin_ctz((unsigned)m)});
  assert(labels.size()>=7&&labels.size()<=9);order.clear();for(int l=0;l<(int)labels.size();l++){candidates[l].clear();order.push_back(l);}
  for(int i:eligible){const Row&a=rows[i];loopmask[a.mask]=0;
   // A row which cannot avoid a fixed loop in two colors is impossible. In one color it must own that loop.
   int forced=0;for(int z=0;z<Z;z++)if(!no[z][a.u[z]].ok())forced|=1<<z;if(pc(forced)>1)continue;
   for(int l=0;l<(int)labels.size();l++){auto b=labels[l];if(!(forced&~(1<<b.z))&&feasible(a,b.z,b.r,no))candidates[l].push_back(i);}
   if(!forced)for(int z=0;z<Z;z++)if(feasible(a,z,1,no))loopmask[a.mask]|=1<<z;
  }
  for(int l:order)if(candidates[l].empty())return;
  sort(order.begin(),order.end(),[&](int a,int b){return candidates[a].size()<candidates[b].size();});
  for(int l:order)sort(candidates[l].begin(),candidates[l].end(),[&](int a,int b){int x=pc(rows[a].mask),y=pc(rows[b].mask);return x!=y?x>y:rows[a].mask<rows[b].mask;});
  dfs(0,FULL,0);
 }
 void testprofile(){
  profilecount++;for(int z=0;z<Z;z++){fill(need[z],need[z]+6,0);for(int v:p[z].u)need[z][v]++;}
  eligible.clear();fill(loopmask,loopmask+(1<<14),0);
  for(int i=0;i<(int)rows.size();i++){bool ok=true;for(int z=0;z<Z;z++)if(!need[z][rows[i].u[z]]){ok=false;break;}if(ok)eligible.push_back(i);}
  bool star2=p[0].u[0]==2;
  if(!star2)scenario(graph()); // D=1, A=B=0
  // A=1: exactly one unit-cost defect. If star maximum is 2 its rank-zero degree must fall to 4.
  for(int z=0;z<Z;z++)for(int r=0;r<N;r++)for(int t=r;t<N;t++){
   int w=r==t?r-1:r+t-5;if(abs(w)!=1)continue;
   if(star2&&!(z==0&&r==0&&(t==0||t==4)))continue;
   scenario(graph(z,r,t));
  }
  // B=1: exactly one mixed inversion of gap one, necessarily adjacent; swap it in sorted profile.
  for(int z=0;z<Z;z++)for(int r=0;r+1<N;r++)if(p[z].u[r]==p[z].u[r+1]+1){
   if(star2&&!(z==0&&r==0))continue;
   swap(p[z].u[r],p[z].u[r+1]);scenario(graph());swap(p[z].u[r],p[z].u[r+1]);
  }
 }
 void choose(int z,int c){if(z==Z){if(c==11)testprofile();return;}if(c+suffixmin[z]>11||c+suffixmax[z]<11)return;for(auto&a:opt[z]){p[z]=a;choose(z+1,c+a.c);}}
 void solve(){
  for(int z=0;z<Z;z++)if(opt[z].empty())return;
  for(int z=Z-1;z>=0;z--){int mi=100,ma=0;for(auto&a:opt[z]){mi=min(mi,a.c);ma=max(ma,a.c);}suffixmin[z]=suffixmin[z+1]+mi;suffixmax[z]=suffixmax[z+1]+ma;}
  if(suffixmin[0]>11||suffixmax[0]<11)return;
  genrows(0,0,U{},0);choose(0,0);
 }
};
int main(int argc,char**argv){int i=0,tested=0,surv=0;U s;while(cin>>s[0]){for(int j=1;j<Z;j++)cin>>s[j];if(argc>1&&i<stoi(argv[1])){i++;continue;}if(argc>2&&i>=stoi(argv[2]))break;
 U h,L{};for(int z=0;z<Z;z++){h[z]=12-pc(s[z]);for(int b=0;b<Z;b++)if(b!=z&&s[b]>>z&1)L[z]++;}int maxNo=0;for(int z=0;z<Z;z++)maxNo+=C2(L[z]);assert(maxNo<=9);
 set<Hist> all;for(int r=0;r<Z;r++)if(h[r]<11&&L[r]){int mx=h[r]+C2(L[r]-1);for(int z=0;z<Z;z++)if(z!=r)mx+=C2(L[z]);if(mx<11)continue;
  Search a(i,s,r);a.solve();tested++;surv+=!a.survivors.empty();cout<<i<<' '<<r<<' '<<a.survivors.size()<<' '<<a.profilecount<<' '<<a.scenarios<<' '<<a.nodes<<' '<<a.tailnodes<<' '<<a.leaves<<' '<<a.matchfails<<' '<<a.pairfails<<endl;
  all.insert(a.survivors.begin(),a.survivors.end());
 }
 if(!all.empty()){cerr<<"SURV "<<i<<' '<<all.size()<<'\n';for(auto&u:all){cout<<"PATTERN "<<i;for(int x:s)cout<<' '<<x;for(auto&v:u)for(int x:v)cout<<' '<<x;cout<<'\n';}}
 i++;if(i%25==0)cerr<<"at "<<i<<" tested "<<tested<<" survive "<<surv<<'\n';}cerr<<"FINAL "<<tested<<' '<<surv<<'\n';}
