// Exact graph-interval search for WOWII 384b one-marker residue.
// A leaf is fixed; the two marked vertices have one extra low triangle.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
using namespace std;
using U=uint32_t;
const int N=17;
inline U bit(int i){return U(1)<<i;}
inline int pc(U x){return __builtin_popcount(x);}
inline int first(U x){return __builtin_ctz(x);}
inline int C2(int d){return d*(d-1)/2;}
struct State{array<U,N> lo{},hi{};};
struct Tri{int i,c,e;};
struct Range{int l=0,u=0;};
struct Pack{U sel,out;};
struct Cut{U s;int req;};
int h,q,w,anchor,blocker=-1; U A,B,P,W,H; array<int,N> cls{},grp{},req{},special{}; array<vector<Tri>,N> options; bool valid[N][N][N][3]{}; array<int,N> fixedlabel{}; array<vector<Tri>,N> feasible; array<int,N> ownmax{},crossmax{}; vector<Pack> packs;vector<Cut> cuts;vector<pair<int,int>> ordered;int profile[6],k,caseid,anchorclass;
string br;
uint64_t nodes=0,prune_deg=0,prune_rank=0,prune_pack=0,prune_cut=0,prune_misc=0,limit=0,found=0; bool stopped=false;int maxDepth=0; bool fullpack=true;
chrono::steady_clock::time_point start; double seconds=0;
bool assign(State &s,int x,int y,bool e,bool &changed){assert(x!=y);if(e){if(!(s.hi[x]&bit(y)))return false;if(!(s.lo[x]&bit(y))){s.lo[x]|=bit(y);s.lo[y]|=bit(x);changed=true;}}else{if(s.lo[x]&bit(y))return false;if(s.hi[x]&bit(y)){s.hi[x]&=~bit(y);s.hi[y]&=~bit(x);changed=true;}}return true;}
bool bound(State&s,int v,U mask,int mn,int mx,bool&chg){int l=pc(s.lo[v]&mask),u=pc(s.hi[v]&mask);if(l>mx||u<mn)return false;U unknown=(s.hi[v]&~s.lo[v])&mask;if(l==mx||u==mn){bool val=u==mn; if(l==mx&&u==mn&&unknown)return false;while(unknown){int x=first(unknown);unknown&=unknown-1;if(!assign(s,v,x,val,chg))return false;}}return true;}
int edges(const array<U,N>&g,U S){int c=0;U T=S;while(T){int v=first(T);T&=T-1;c+=pc(g[v]&T);}return c;}
int tri(const array<U,N>&g,int v){return edges(g,g[v])+(v>=w);}
bool cmpGroup(int x,int y){return grp[x]==grp[y]&&x<y;}
// All-different intervals, with class-order bounds.  Greedy EDF matching for integer intervals.
bool rankProp(array<Range,N>&tr,const State&s){bool again=true;while(again){again=false;
 for(int x=0;x<h;x++)for(int y=0;y<h;y++)if(x!=y && !(s.hi[x]&~(bit(x)|bit(y))&~s.lo[y])){int gap=(x>=w)-(y>=w);if(gap==0)gap=-1;int l=tr[x].l-gap,u=tr[y].u+gap;if(l>tr[y].l){tr[y].l=l;again=true;}if(u<tr[x].u){tr[x].u=u;again=true;}if(tr[x].l>tr[x].u||tr[y].l>tr[y].u)return false;}
 for(auto [x,y]:ordered){int l=tr[x].l+1,u=tr[y].u-1;if(l>tr[y].l){tr[y].l=l;again=true;}if(u<tr[x].u){tr[x].u=u;again=true;}}for(int v=0;v<h;v++)if(tr[v].l>tr[v].u)return false;
 // A tight Hall interval must be used entirely by vertices contained in it.
 for(int x=0;x<h;x++)for(int y=0;y<h;y++){int l=tr[x].l,u=tr[y].u;if(u<l||u-l>=h)continue;int cnt=0;for(int z=0;z<h;z++)cnt+=(tr[z].l>=l&&tr[z].u<=u);if(cnt>u-l+1)return false;if(cnt==u-l+1){for(int z=0;z<h;z++){auto &r=tr[z];if(r.l>=l&&r.u<=u)continue;if(r.l>=l&&r.l<=u){r.l=u+1;again=true;}if(r.u>=l&&r.u<=u){r.u=l-1;again=true;}if(r.l>r.u)return false;}}}
 }return true;}
// Restrict possible local degree triples to the graph interval.  Every constraint is necessary.
bool degProp(State&s,array<array<Range,3>,N>&d, array<int,N>&dmin,array<int,N>&dmax,bool&chg){
 for(int v=0;v<h;v++){
  U M[3]={v<q?A:v<w?B:A,v<q?B:v<w?A:B,P}; if(v>=w)M[2]=P&~bit(v);
  int lo[3],hi[3];for(int j=0;j<3;j++){lo[j]=pc(s.lo[v]&M[j]);hi[j]=pc(s.hi[v]&M[j]);d[v][j]={N,0};}
  dmin[v]=N;dmax[v]=0;ownmax[v]=crossmax[v]=0;feasible[v].clear();int ct=0;
  for(auto a:options[v]){int t[3]={a.i,a.c,a.e};bool ok=true;for(int j=0;j<3;j++)if(t[j]<lo[j]||t[j]>hi[j])ok=false;if(!ok)continue;ct++;feasible[v].push_back(a);ownmax[v]=max(ownmax[v],a.i+a.e);crossmax[v]=max(crossmax[v],a.c+a.e);for(int j=0;j<3;j++){d[v][j].l=min(d[v][j].l,t[j]);d[v][j].u=max(d[v][j].u,t[j]);}int sum=a.i+a.c+a.e;dmin[v]=min(dmin[v],sum);dmax[v]=max(dmax[v],sum);}
  if(!ct)return false;for(int j=0;j<3;j++)if(!bound(s,v,M[j]&~bit(v),d[v][j].l,d[v][j].u,chg))return false;
 }
 return true;
}
// A generic local graph-neighborhood cap, using degree capacities on every potential neighbor.
// Bound the possible induced-neighborhood edges at a potential neighbor u.
int neighborCap(const State&s,int v,int u,U S,const array<array<Range,3>,N>&d,int maxd){
 U M[3]={u<q?A:u<w?B:A,u<q?B:u<w?A:B,P};int c[3],use[3];
 for(int j=0;j<3;j++){use[j]=bool(M[j]&bit(v));c[j]=min(pc(s.hi[u]&S&M[j]),max(0,d[u][j].u-use[j]));}
 int res=c[0]+c[1]+c[2];
 res=min(res,c[1]+max(0,ownmax[u]-use[0]-use[2]));
 res=min(res,c[0]+max(0,crossmax[u]-use[1]-use[2]));
 return min(res,maxd-1);
}
int capFromDegrees(const State&s,int v,const array<array<Range,3>,N>&d,const array<int,N>&dmax){
 U S=s.hi[v];int raw=edges(s.hi,S),extra=v>=w,maxd=dmax[v],result=min(raw,C2(maxd));
 array<array<int,N+1>,3> pref{};int forced[3]{},nf[3]{};vector<int> caps[3];
 for(U T=S;T;T&=T-1){int u=first(T);int c=neighborCap(s,v,u,S,d,maxd);int g=v<q?(u<q?0:u<w?1:2):v<w?(u>=q&&u<w?0:u<q?1:2):(u<q?0:u<w?1:2);if(s.lo[v]&bit(u)){forced[g]+=c;nf[g]++;}else caps[g].push_back(c);}
 for(int j=0;j<3;j++){sort(caps[j].begin(),caps[j].end(),greater<int>());for(int i=0;i<(int)caps[j].size();i++)pref[j][i+1]=pref[j][i]+caps[j][i];}
 int best=0;for(auto a:feasible[v]){int t[3]={a.i,a.c,a.e};int sum=0;for(int j=0;j<3;j++){assert(t[j]>=nf[j]&&t[j]-nf[j]<=(int)caps[j].size());sum+=forced[j]+pref[j][t[j]-nf[j]];}best=max(best,min(C2(a.i+a.c+a.e),sum/2));}
 return min(result,best)+extra;
}
// Exhaustive possible local neighborhoods when cheap.  For any actual choice, all its
// triangles lie between the counts in the lower and upper graph restricted to that choice.
bool localNeighbors(State&s,int v,const array<Range,N>&tr,bool&chg){U unk=s.hi[v]&~s.lo[v];int n=pc(unk);if(n>8&&cls[v]!=0&&cls[v]!=1&&cls[v]!=2&&cls[v]!=6&&v!=blocker)return true;if(n>13)return true;
 U M[3]={v<q?A:v<w?B:A,v<q?B:v<w?A:B,P};U must=s.hi[v],may=0;bool any=false;
 for(U X=unk;;X=(X-1)&unk){U S=s.lo[v]|X;int i=pc(S&M[0]),c=pc(S&M[1]),e=pc(S&M[2]);bool ok=valid[v][i][c][e];if(ok){int l=edges(s.lo,S)+(v>=w),u=edges(s.hi,S)+(v>=w);if(l<=tr[v].u&&u>=tr[v].l){any=true;must&=S;may|=S;}}if(!X)break;}
 if(!any)return false;U f=must&~s.lo[v];while(f){int u=first(f);f&=f-1;if(!assign(s,v,u,true,chg))return false;}f=s.hi[v]&~may;while(f){int u=first(f);f&=f-1;if(!assign(s,v,u,false,chg))return false;}return true;
}
bool triProp(State&s,const array<array<Range,3>,N>&d,const array<int,N>&dmin,const array<int,N>&dmax,bool&chg,array<Range,N>&tr){
 for(int v=0;v<h;v++){tr[v]={max(2,tri(s.lo,v)),capFromDegrees(s,v,d,dmax)};if(fixedlabel[v]){tr[v].l=max(tr[v].l,fixedlabel[v]);tr[v].u=min(tr[v].u,fixedlabel[v]);}if(tr[v].u<tr[v].l)return false;}
 if(!rankProp(tr,s))return false;
 for(int v=0;v<h;v++){
  if(!localNeighbors(s,v,tr,chg))return false;
  // If every possible triangle is required, force each of its edges.  If the
  // current label already reaches its upper bound, forbid any single-edge completion.
  int low=tri(s.lo,v),high=tri(s.hi,v);if(high<tr[v].l||low>tr[v].u)return false;
  for(U T=s.hi[v]&~s.lo[v];T;T&=T-1){int u=first(T);if(!(s.hi[v]&bit(u))||s.lo[v]&bit(u))continue;
   if(high-pc(s.hi[v]&s.hi[u])<tr[v].l){if(!assign(s,v,u,true,chg))return false;}
   else if(low+pc(s.lo[v]&s.lo[u])>tr[v].u){if(!assign(s,v,u,false,chg))return false;}
  }
  if(high==tr[v].l){U T=s.hi[v];while(T){int x=first(T);T&=T-1;U Y=T&s.hi[x];while(Y){int y=first(Y);Y&=Y-1;if(!assign(s,v,x,true,chg)||!assign(s,v,y,true,chg)||!assign(s,x,y,true,chg))return false;}}}
  if(low==tr[v].u){U T=s.hi[v];while(T){int x=first(T);T&=T-1;U Y=T&s.hi[x];while(Y){int y=first(Y);Y&=Y-1;int n=bool(s.lo[v]&bit(x))+bool(s.lo[v]&bit(y))+bool(s.lo[x]&bit(y));if(n==2){if(!(s.lo[v]&bit(x))){if(!assign(s,v,x,false,chg))return false;}else if(!(s.lo[v]&bit(y))){if(!assign(s,v,y,false,chg))return false;}else if(!assign(s,x,y,false,chg))return false;}}}}
 }
 return true;
}
bool miscProp(State&s,const array<array<Range,3>,N>&d,const array<int,N>&dmin,const array<int,N>&dmax,bool&chg){
 // Degree-three vertices in W have labels 2 or 3, hence at most two and nonadjacent.
 int small=0;for(int v=0;v<w;v++)small+=(dmax[v]==3);if(small>2)return false;for(int v=0;v<w;v++)if(dmax[v]==3)for(int u=v+1;u<w;u++)if(dmax[u]==3)if(!assign(s,v,u,false,chg))return false;
 // A tied vertices form a clique, and each B neighbor of a tie has c-i>=2.
 U ties=0;for(int v=0;v<q;v++)if(d[v][0].l==d[v][1].u)ties|=bit(v);
 for(U T=ties;T;T&=T-1){int x=first(T);for(U U0=T&(T-1);U0;U0&=U0-1)if(!assign(s,x,first(U0),true,chg))return false;for(int y=q;y<w;y++)if(d[y][1].u-d[y][0].l<2)if(!assign(s,x,y,false,chg))return false;}
 // If the smaller-side vertex has two effective own neighbors, a tight A neighbor
 // other than the leaf anchor must be present. The guard follows from the A+y packing.
 U guards=0;for(int x=0;x<q;x++)if(cls[x]<=2&&x!=anchor)guards|=bit(x);
 for(int y=q;y<w;y++)if(cls[y]==7||d[y][0].l+d[y][2].l+int(y==anchor)>=2)if(!bound(s,y,guards,1,q,chg))return false;
 return true;
}
bool guardProp(State&s,const array<array<Range,3>,N>&d,bool&chg){
 // B+P+x. All endpoints have A neighbors or the anchored endpoint needs zero.
 for(int p=w;p<h;p++)if(p!=anchor&&br[p-w]=='B')return true;
 for(int x=0;x<q;x++)if(d[x][0].l+int(x==anchor)>=2){
  int cnt=0,who=-1;for(int y=q;y<w;y++)if(y!=anchor&&d[y][1].l<=2&&(s.hi[y]&bit(x))){cnt++;who=y;}
  for(int p=w;p<h;p++)if(p!=anchor&&d[p][0].l<=1&&(s.hi[p]&bit(x))&&!(s.lo[p]&A&~bit(x))){cnt++;who=p;}
  if(cnt==0)return false;if(cnt==1){if(!assign(s,x,who,true,chg))return false;if(!bound(s,who,A,who<w?2:1,who<w?2:1,chg))return false;}
 }
 return true;
}
bool packProp(State&s,const array<array<Range,3>,N>&d,const array<int,N>&dmin,const array<int,N>&dmax,bool&chg){
 // A selected W vertex needs two outside high neighbors, a marked endpoint one,
 // with the fixed leaf reducing that threshold by one. Every q+1-unit selection
 // must fail somewhere. An impossible-to-be-safe vertex discharges the clause;
 // if all but one are safe in the lower graph, force that last vertex to fail.
 for(auto p:packs){int bad=-1;bool skip=false;U T=p.sel;while(T){int v=first(T);T&=T-1;if(req[v]<=0)continue;int l=pc(s.lo[v]&p.out),u=pc(s.hi[v]&p.out);if(l>=req[v])continue;if(u<req[v]){skip=true;break;}
   U M[3]={v<q?A:v<w?B:A,v<q?B:v<w?A:B,P};int l2=0,u2=0;
   for(int j=0;j<3;j++){l2+=max(pc(s.lo[v]&p.out&M[j]),d[v][j].l-pc(s.hi[v]&p.sel&M[j]));u2+=min(pc(s.hi[v]&p.out&M[j]),d[v][j].u-pc(s.lo[v]&p.sel&M[j]));}
   l=max({l,l2,dmin[v]-pc(s.hi[v]&p.sel)});u=min({u,u2,dmax[v]-pc(s.lo[v]&p.sel)});if(l>=req[v])continue;if(u<req[v]){skip=true;break;}if(bad>=0){skip=true;break;}bad=v;}if(skip)continue;if(bad<0)return false;if(!bound(s,bad,p.out,0,req[bad]-1,chg))return false;}
 return true;
}
bool cutProp(State&s,bool&chg){
 for(auto a:cuts){U X=a.s, Y=W^X;int pos=0,neg=0;for(U T=X;T;T&=T-1){int v=first(T);U op=v<q?B:A,own=W^op;pos+=pc(s.hi[v]&Y&op);neg+=pc(s.lo[v]&Y&own);}int loss=pos-neg;if(loss<a.req)return false;if(loss==a.req){for(U T=X;T;T&=T-1){int v=first(T);U op=v<q?B:A,own=W^op;U f=Y&((s.hi[v]&~s.lo[v])&op);while(f){int u=first(f);f&=f-1;if(!assign(s,v,u,true,chg))return false;}f=Y&(s.hi[v]&~s.lo[v])&own;while(f){int u=first(f);f&=f-1;if(!assign(s,v,u,false,chg))return false;}}}
  // If the flip cannot lose positive weight and its larger side is balanced,
  // the original cut was chosen with the fewest tight vertices, then heavies.
  if(loss==0){U AA=A^X;if(pc(AA)<q)AA=W^AA;if(pc(AA)==q){int tight=0,heavy=0;U BB=W^AA;
    for(U T=AA;T;T&=T-1){int v=first(T);int xl=pc(s.lo[v]&(BB|P)),xu=pc(s.hi[v]&(BB|P)),ou=pc(s.hi[v]&(AA|P));tight+=(xl<=2&&xu>=2);heavy+=(xu>=3&&ou>=2);}
    int oldtight=profile[0]+profile[1]+profile[2];if(tight<oldtight||(tight==oldtight&&heavy<profile[4]))return false;
  }}
 }
 return true;
}
// All constraints checked on a complete interval, including full cuts.  If it is
// still feasible, report it as a surviving graph, not a counterexample.
bool finalCheck(const State&s){for(U X=1;X<=W;X++){if(!(X&1))continue;int a=pc((A^X)&W);int req0=max(a,w-a)>q;int loss=0;U Y=W^X;for(U T=X;T;T&=T-1){int v=first(T);U op=v<q?B:A;loss+=pc(s.lo[v]&Y&op)-pc(s.lo[v]&Y&(W^op));}if(loss<req0)return false;}return true;}
void printGraph(const State&s){cout<<"SURVIVING GRAPH ";for(int v=0;v<h;v++)cout<<hex<<s.lo[v]<<",";cout<<dec<<" labels ";for(int v=0;v<h;v++)cout<<tri(s.lo,v)<<",";cout<<"\n";}
void dfs(State s,int depth){if(stopped)return;if(limit&&nodes>=limit){stopped=true;return;}if((nodes&1023)==0&&seconds>0&&chrono::duration<double>(chrono::steady_clock::now()-start).count()>=seconds){stopped=true;return;}nodes++;maxDepth=max(maxDepth,depth);array<array<Range,3>,N>d;array<int,N> dmin,dmax;array<Range,N> tr;
 bool change=true;while(change){change=false;if(!degProp(s,d,dmin,dmax,change)){prune_deg++;return;}if(change)continue;if(!miscProp(s,d,dmin,dmax,change)){prune_misc++;return;}if(change)continue;if(!triProp(s,d,dmin,dmax,change,tr)){prune_rank++;return;}if(change)continue;if(!guardProp(s,d,change)){prune_pack++;return;}if(change)continue;if(!packProp(s,d,dmin,dmax,change)){prune_pack++;return;}if(change)continue;if(!cutProp(s,change)){prune_cut++;return;}}
 int bx=-1,by=-1,bscore=-1000000;U bestgroup=0;
 // A permutation of vertices with the same role and identical external lower/upper
 // neighborhoods preserves the entire current graph interval and every constraint.
 // Branch on the number of edges to such an orbit, using a fixed representative subset.
 auto twins=[&](int y,int z){U rest=H&~(bit(y)|bit(z));return grp[y]==grp[z]&&fixedlabel[y]==fixedlabel[z]&&!(rest&(s.lo[y]^s.lo[z]))&&!(rest&(s.hi[y]^s.hi[z]));};
 for(int x=0;x<h;x++){U rem=s.hi[x]&~s.lo[x];while(rem){int y=first(rem);U orbit=bit(y);rem&=~orbit;for(U T=rem;T;T&=T-1){int z=first(T);if(twins(y,z))orbit|=bit(z);}rem&=~orbit;
  int nx=pc(s.hi[x]&~s.lo[x]),ny=pc(s.hi[y]&~s.lo[y]);int score=0;score+=40-2*nx;score+=30-max(0,dmax[x]-dmin[x])*4;score+=20-max(0,tr[x].u-tr[x].l);if(x==blocker||y==blocker)score+=25;if(x>=w||y>=w)score+=16;else if((x<q)==(y<q))score+=20;if(cls[x]<=2||cls[x]==6)score+=70;else if(cls[y]<=2||cls[y]==6)score+=30;score+=pc(s.hi[x]&s.hi[y]);score+=12*(pc(orbit)-1);if(score>bscore){bscore=score;bx=x;by=y;bestgroup=orbit;}
 }}
 if(bx<0){if(finalCheck(s)){found++;printGraph(s);stopped=true;}else prune_cut++;return;}
 int m=pc(bestgroup),mn=0,mx=m;U M[3]={bx<q?A:bx<w?B:A,bx<q?B:bx<w?A:B,P};int g=0;while(!(M[g]&bit(by)))g++;assert(!(bestgroup&~M[g]));int l=pc(s.lo[bx]&M[g]),other=pc((s.hi[bx]&~s.lo[bx])&M[g]&~bestgroup);mn=max(mn,d[bx][g].l-l-other);mx=min(mx,d[bx][g].u-l);
 for(int take=mx;take>=mn;take--){State t=s;bool dummy=false;int i=0;for(U T=bestgroup;T;T&=T-1){int z=first(T);assert(assign(t,bx,z,i++<take,dummy));}dfs(t,depth+1);if(stopped)return;}

}
void setup(string path,int row,int ac,int mode){ifstream f(path);string p,anchors;for(int j=0;j<=row;j++)if(!(f>>h>>p>>br>>k>>anchors)){cerr<<"missing row\n";exit(2);}for(int j=0;j<6;j++)profile[j]=p[j]-'0';q=(h-1)/2;w=h-2;A=bit(q)-1;W=bit(w)-1;B=W^A;H=bit(h)-1;P=H^W;int a=profile[0],u=profile[1],z=profile[2],b=profile[3],s=profile[4],t=profile[5];int pop[11]={a,u,z,k,s-k,q-a-u-z-s,b,t,q-1-b-t,1,1};int v=0;anchor=-1;for(int c=0;c<11;c++)for(int j=0;j<pop[c];j++){cls[v]=c;if(c==ac&&j==0)anchor=v;v++;}assert(v==h&&anchor>=0);for(v=0;v<h;v++){req[v]=(v<w?2:1)-int(v==anchor);grp[v]=cls[v];special[v]=0;}grp[anchor]=100+anchor;special[anchor]=1;
 if(br=="MM"&&a==1&&u==0&&z==0&&mode>=0){for(v=0;v<q;v++)if(cls[v]==4&&v!=anchor){blocker=v;break;}assert(blocker>=0);grp[blocker]=100+blocker;special[blocker]=1;}
 // Canonical smaller-side extra tight neighbor, when exactly one B heavy exists.
 if(a==1&&u==0&&z==0&&t==1){for(v=q;v<w;v++)if(cls[v]==8&&v!=anchor){grp[v]=100+v;special[v]=2;break;}}
 if(br[0]==br[1]&&anchor<w)grp[w]=grp[w+1]=20;
 // Static label ordering is omitted: dynamic interval twins support exact orbit branching.
 for(v=0;v<h;v++){
  if(v>=w){for(int i=0;i<=q;i++)for(int c=0;c<=q-1;c++){if((br[v-w]=='B')!=(i==0)||(br[v-w]=='A')!=(c==0))continue;options[v].push_back({i,c,1});}continue;}
  for(int i=0;i< (v<q?q:q-1);i++)for(int c=0;c<= (v<q?q-1:q);c++)for(int e=0;e<=2;e++){
   if(i+c+e<3||c<i+int(v>=q)||v>=q&&c<2)continue;
   if(a+u+b==2 && cls[v]!=0 && cls[v]!=1 && cls[v]!=6 && i+c+e<4)continue;
   int typ=cls[v];if(typ==0||typ==1||typ==2||typ==6){if(typ==0||typ==6){if(i!=1||c!=2||e!=0)continue;}else if(typ==1){if(i!=1||c!=1||e!=1)continue;}else if(i!=2||c!=2||e!=0)continue;}
   else{if(c+e<3)continue;bool heavy=typ==3||typ==4||typ==7;if((i+e>=2)!=heavy)continue;if(typ==3&&i<2||typ==4&&i>1)continue;}
   if(v==blocker&&(c!=1||e!=2||mode<=1&&i!=mode))continue;options[v].push_back({i,c,e});
  }
 }
 for(v=0;v<h;v++)for(auto a:options[v])valid[v][a.i][a.c][a.e]=true;
 for(U X=0;X<=W;X++){int n=pc(X);if(n!=q&&n!=q+1)continue;U S=X|(n==q?P:0);packs.push_back({S,H^S});}
 sort(packs.begin(),packs.end(),[](auto x,auto y){int dx=min(q-pc(x.sel&A),q-1-pc(x.sel&B)),dy=min(q-pc(y.sel&A),q-1-pc(y.sel&B));return dx!=dy?dx<dy:x.sel<y.sel;});
 for(U X=1;X<=W;X++)if(pc(X)<=3){int aa=pc(A^X);cuts.push_back({X,int(max(aa,w-aa)>q)});}
}
int main(int argc,char**argv){if(argc<5){cerr<<"usage interval frontier row anchor blocker_mode(0/1/2=both,-1=no) [seconds] [node_limit]\n";return 2;}caseid=atoi(argv[2]);anchorclass=atoi(argv[3]);int mode=atoi(argv[4]);int labmode=argc>=8?atoi(argv[7]):-1;if(argc>=6)seconds=atof(argv[5]);if(argc>=7)limit=strtoull(argv[6],nullptr,10);setup(argv[1],caseid,anchorclass,mode);vector<int> tights;for(int v=0;v<w;v++)if(cls[v]==0||cls[v]==1||cls[v]==6)tights.push_back(v);if(tights.size()==2&&labmode>=0){fixedlabel[tights[0]]=2+labmode;fixedlabel[tights[1]]=3-labmode;grp[tights[0]]=100+tights[0];grp[tights[1]]=100+tights[1];}State s;for(int v=0;v<h;v++)s.hi[v]=H^bit(v);bool dummy=false;assert(assign(s,w,w+1,true,dummy));
 // In the one-tight, no-B-tight family all B heavies require that tight vertex,
 // and its other B neighbor (if t=1) is canonical by relabeling ordinary B vertices.
 if(profile[0]==1&&profile[1]==0&&profile[2]==0){int x=0;for(int y=q;y<w;y++){bool yes=cls[y]==7||special[y]==2;assert(assign(s,x,y,yes,dummy));}}
 // The last h=17 branch (row 52): exact structural normalization.
 // bc=0,1,2: no extra internal B edge, mixed marker sees bc+1 residual vertices.
 // bc=3: one extra B edge, mixed marker sees the sole remaining vertex.
 // gc=0,1,2,3,4: tight B neighborhoods cover all three A high-internal vertices.
 int bc=-1,gc=-1;
 if(argc>=10){bc=atoi(argv[8]);gc=atoi(argv[9]);assert(caseid==52&&anchorclass==10&&h==17&&labmode==0&&mode==-1&&bc>=0&&bc<4&&gc>=0&&gc<5);assert(q==8&&w==15&&cls[0]==3&&cls[2]==3&&cls[3]==4&&cls[7]==5&&cls[8]==6&&cls[9]==6&&cls[10]==8&&cls[14]==8&&anchor==16);
  for(int x=q;x<w;x++)for(int y=x+1;y<w;y++){bool yes=(x==8&&y==10)||(x==9&&y==11)||(bc==3&&x==12&&y==13);assert(assign(s,x,y,yes,dummy));}
  for(int y=q;y<w;y++){bool yes=bc==3?y==14:y>=12&&y<13+bc;assert(assign(s,y,16,yes,dummy));assert(assign(s,y,15,false,dummy));}
  U nb1=0,nb2=0;
  if(gc<=1){nb1=bit(0)|bit(gc==0?3:7);nb2=bit(1)|bit(2);}else if(gc<=3){nb2=bit(0)|bit(gc==2?3:7);nb1=bit(1)|bit(2);}else{nb1=bit(0)|bit(1);nb2=bit(0)|bit(2);}
  for(int x=0;x<q;x++){assert(assign(s,x,8,bool(nb1&bit(x)),dummy));assert(assign(s,x,9,bool(nb2&bit(x)),dummy));}
 }
 start=chrono::steady_clock::now();dfs(s,0);cout<<"RESULT "<<(found?"SURVIVOR":stopped?"OPEN":"EXCLUDED")<<" row="<<caseid<<" anchor="<<anchorclass<<" mode="<<mode<<" blocker="<<blocker<<" labmode="<<labmode<<" bc="<<bc<<" gc="<<gc<<" nodes="<<nodes<<" deg="<<prune_deg<<" rank="<<prune_rank<<" pack="<<prune_pack<<" cut="<<prune_cut<<" misc="<<prune_misc<<" depth="<<maxDepth<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";}
