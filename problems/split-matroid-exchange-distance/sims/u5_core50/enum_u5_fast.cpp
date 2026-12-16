// Exact U=5 conditional repeat-graph enumeration, C++17.
// Adapted from the U=4 exhaustive generator, adding the new boundary and
// same-blocker/parallel-edge resource restrictions.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <numeric>
#include <string>
#include <unordered_set>
#include <vector>
using namespace std;
using Mask=uint16_t;using Code=__uint128_t;
const int K=9,U=5;int n,pi[K][K],allmask;
struct Hash { size_t operator()(Code a)const{uint64_t x=(uint64_t)a,y=(uint64_t)(a>>64); x^=y+0x9e3779b97f4a7c15ULL+(x<<6)+(x>>2);x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);} };
struct Edge{int i,j,k;};
using Mat=array<array<uint8_t,K>,K>;
using Deg=array<int,K>;
inline int pop(Mask x){return __builtin_popcount(x);}inline int bit(int x){return 1<<x;}inline int first(Mask x){return __builtin_ctz(x);}
struct Graph{
 Mat a{};vector<Edge> e;array<Mask,K> adj{};Mask dup=0;uint64_t motif=0;vector<pair<Mask,Mask>> spare;int N;
 vector<pair<int,bool>> cuts;
 Graph(const Mat& m,bool makecuts=false):a(m){for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(a[i][j]){int k=a[i][j];e.push_back({i,j,k});adj[i]|=bit(j);adj[j]|=bit(i);if(k==3)dup|=bit(i)|bit(j);}
 N=n-pop(dup);
 for(auto [i,j,k]:e)if(k==2){Mask u=adj[i]&~bit(j),v=adj[j]&~bit(i);spare.push_back({u,v});assert(pop(u)<=1&&pop(v)<=1);if(u&&v&&u!=v)motif|=1ULL<<pi[first(u)][first(v)];}
 if(makecuts){for(int m=1;m<(1<<(n-1));m++){int c[2]={};for(auto [i,j,k]:e)if((m>>i&1)==(m>>j&1))c[m>>i&1]+=k;cuts.push_back({c[0]+c[1],!c[0]||!c[1]});}}
 }
 int demand(Mask O)const{int v=0;for(auto [a,b]:spare)v+=2+(!a||bool(a&O))+(!b||bool(b&O));return v;}
 bool ismotif(int i,int j)const{return motif>>pi[i][j]&1;}
 bool boundary(Mask O,Mask S)const{for(int i=0;i<n;i++)if(!(bit(i)&(S|dup))&&!(adj[i]&O))return false;return true;}
};
struct Assignment{array<int,U> h;Deg deg{};Mask sing=0,multi=0;vector<uint8_t> mismatch;};
struct Class{vector<pair<int,int>> M,B;};
array<int,U> xh;Deg dx;Mask xsing,xmulti;
vector<Assignment> assigns;
vector<array<int,45>> perms;
unordered_set<Code,Hash> seen;
uint64_t rawX=0,reps=0,profiles=0,classes=0,ygraphs=0,cutpass=0,models=0;int rep_from=1,rep_to=1000000000;
chrono::steady_clock::time_point start;

// All X graphs, with each higher-index neighbor multiset used exactly once.
void genX(int i,Deg& rem,Mat& a,const function<void(const Mat&)>& cb){
 if(i==n){cb(a);return;}
 int q=rem[i];rem[i]=0;
 function<void(int,int)> choose=[&](int j,int q){
  if(!q){genX(i+1,rem,a,cb);return;}
  for(int v=j;v<n;v++)if(rem[v]>0){rem[v]--;a[i][v]++;a[v][i]++;choose(v,q-1);a[i][v]--;a[v][i]--;rem[v]++;}
 };
 choose(i+1,q);rem[i]=q;
}
void prepareperms(){
 vector<vector<int>> groups(4);for(int i=0;i<n;i++)groups[dx[i]].push_back(i);
 array<int,K> p; iota(p.begin(),p.end(),0);
 function<void(int)> f=[&](int d){if(d==4){array<int,45> ep{};for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)ep[pi[i][j]]=pi[p[i]][p[j]];perms.push_back(ep);return;}
 auto g=groups[d];do{for(int j=0;j<(int)g.size();j++)p[groups[d][j]]=g[j];f(d+1);}while(next_permutation(g.begin(),g.end()));};f(0);
}
void prepareassigns(){array<int,U> h{};function<void(int)> f=[&](int l){if(l<U){for(int i=0;i<n;i++)if(i!=xh[l]){h[l]=i;f(l+1);}return;}Assignment a;a.h=h;a.deg.fill(3);for(int i:h)a.deg[i]--;for(int i=0;i<n;i++){if(a.deg[i]<0)return;if(a.deg[i]<3)a.sing|=bit(i);if(a.deg[i]<=1)a.multi|=bit(i);}for(int m=1;m<(1<<(n-1));m++){int v=0;for(int l=0;l<U;l++)v+=((m>>xh[l]&1)!=(m>>h[l]&1));a.mismatch.push_back(v);}assigns.push_back(move(a));};f(0);}
int slots(Mask O,const array<int,U>& h){int j=0;for(int a:h)j+=bool(O&bit(a));return j;}
int bound(Mask O,const array<int,U>& h){int o=pop(O),j=slots(O,h);int b=U+4*o-2*j;if(b<=3*U-2&&(b-o)%2)b-=2;return min(3*U-2,b);}

// Classify X H-H edges before constructing Y: same-blocker edges require Y
// adjacency. Distinct-blocker edges are single and both reverse O endpoints.
// The corresponding motif in Y is checked after Y generation.
void classifyX(const Graph& X,Mask ox,Mask oy,const Assignment& A,const function<void(const Class&)>& cb){
 vector<Edge> hh;int e=0;for(auto q:X.e){int m=bit(q.i)|bit(q.j);if((m&ox)==m)e+=q.k;else if(!(m&ox))hh.push_back(q);}
 Mask dm=0;for(auto q:hh)if(q.k>=2)dm|=bit(q.i)|bit(q.j);
 Class c;bool equality=X.N==U+4*pop(ox)-2*slots(ox,xh);
 // Order forced edges before ambiguous ones.
 sort(hh.begin(),hh.end(),[&](Edge a,Edge b){auto amb=[&](Edge q){return q.k==1&&((bit(q.i)|bit(q.j))&oy)==(bit(q.i)|bit(q.j));};return amb(a)<amb(b);});
 function<void(int,Mask,Mask)> f=[&](int z,Mask mm,Mask bb){
  if(z==(int)hh.size()){if(equality&&((allmask&~ox&~X.dup)&~mm))return;for(auto [i,j]:c.B)if((mm&bit(i))&&(mm&bit(j)))return;cb(c);return;}
  auto [i,j,k]=hh[z];Mask m=bit(i)|bit(j);
  bool canM=A.deg[i]>0&&A.deg[j]>0&&(!equality||(X.dup&m)||k==2);
  bool canB=k==1&&!(m&dm)&&(m&oy)==m&&(int)c.B.size()<e;
  if(canM&&!(mm&m)){c.M.push_back({i,j});f(z+1,mm|m,bb);c.M.pop_back();}
  if(canB&&!(bb&m)){c.B.push_back({i,j});f(z+1,mm,bb|m);c.B.pop_back();}
 };f(0,0,0);
}
// After Y is known classify its H-H edges, including exact source motif.
void classifyY(const Graph& X,const Graph& Y,Mask ox,Mask oy,const Assignment& A,const function<void(const Class&)>& cb){
 vector<Edge> hh;int e=0;for(auto q:Y.e){int m=bit(q.i)|bit(q.j);if((m&oy)==m)e+=q.k;else if(!(m&oy))hh.push_back(q);}
 Mask dm=0;for(auto q:hh)if(q.k>=2)dm|=bit(q.i)|bit(q.j);
 Class c;bool equality=Y.N==U+4*pop(oy)-2*slots(oy,A.h);
 function<void(int,Mask,Mask)> f=[&](int z,Mask mm,Mask bb){
  if(z==(int)hh.size()){if(equality&&((allmask&~oy&~Y.dup)&~mm))return;for(auto [i,j]:c.B)if((mm&bit(i))&&(mm&bit(j)))return;cb(c);return;}
  auto [i,j,k]=hh[z];Mask m=bit(i)|bit(j);
  bool canM=X.a[i][j]&&(!equality||(Y.dup&m)||k==2);
  bool canB=k==1&&!(m&dm)&&(m&ox)==m&&X.ismotif(i,j)&&(int)c.B.size()<e;
  if(canM&&!(mm&m)){c.M.push_back({i,j});f(z+1,mm|m,bb);c.M.pop_back();}
  if(canB&&!(bb&m)){c.B.push_back({i,j});f(z+1,mm,bb|m);c.B.pop_back();}
 };f(0,0,0);
}
void emit(const Graph& X,const Graph& Y,Mask ox,Mask oy,const Assignment& A,const Class& cx,const Class& cy){
 models++;
 auto h=[](const array<int,U>& a){cout<<"[";for(int i=0;i<U;i++){if(i)cout<<",";cout<<a[i];}cout<<"]";};
 auto e=[](const Graph& a){cout<<"[";bool f=true;for(auto [i,j,k]:a.e){if(!f)cout<<",";f=false;cout<<"["<<i<<","<<j<<","<<k<<"]";}cout<<"]";};
 auto o=[](Mask a){cout<<"[";bool f=true;for(int i=0;i<n;i++)if(a&bit(i)){if(!f)cout<<",";f=false;cout<<i;}cout<<"]";};
 auto p=[](const vector<pair<int,int>>& a){cout<<"[";bool f=true;for(auto [i,j]:a){if(!f)cout<<",";f=false;cout<<"["<<i<<","<<j<<"]";}cout<<"]";};
 cout<<"{\"s\":[";h(xh);cout<<",";h(A.h);cout<<"],\"e\":[";e(X);cout<<",";e(Y);cout<<"],\"o\":[";o(ox);cout<<",";o(oy);cout<<"],\"m\":[";p(cx.M);cout<<",";p(cy.M);cout<<"],\"b\":[";p(cx.B);cout<<",";p(cy.B);cout<<"]}\n";
}
// Complete all Y degrees subject to forced edges and capacities. At each step
// choose one remaining positive-degree row, enumerate its multiset of other
// remaining neighbors, then remove it. The choice of row is deterministic.
void completeY(Mat& a,const Mat& cap,Deg& rem,Mask active,const function<void(const Mat&)>& cb){
 for(int i=0;i<n;i++)if(!rem[i])active&=~bit(i);
 if(!active){cb(a);return;}
 int i=-1,best=100000;
 for(int u=0;u<n;u++)if(active&bit(u)){
  int count=0,total=0;for(int v=0;v<n;v++)if(u!=v&&(active&bit(v))&&a[u][v]<cap[u][v]){count++;total+=min(rem[v],int(cap[u][v]-a[u][v]));}
  if(total<rem[u])return;
  int score=rem[u]==1?count:rem[u]==2?count*(count+1)/2:count*(count+1)*(count+2)/6;
  if(score<best){best=score;i=u;}
 }
 assert(i>=0);int q=rem[i];rem[i]=0;active&=~bit(i);
 function<void(int,int)> f=[&](int j,int q){
  if(!q){completeY(a,cap,rem,active,cb);return;}
  for(int v=j;v<n;v++)if((active&bit(v))&&rem[v]&&a[i][v]<cap[i][v]){rem[v]--;a[i][v]++;a[v][i]++;f(v,q-1);a[i][v]--;a[v][i]--;rem[v]++;}
 };f(0,q);rem[i]=q;
}
void generateY(const Graph& X,Mask ox,Mask oy,const Assignment& A,const Class& cx,int maxNY){
 classes++;
 // A B edge has no literal cross-transfer between its two indices.
 for(auto [i,j]:cx.B)for(int l=0;l<U;l++)if((xh[l]==i&&A.h[l]==j)||(xh[l]==j&&A.h[l]==i))return;
 Mat a{},cap{};Deg rem=A.deg;
 for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){
  Mask m=bit(i)|bit(j);int c=2;
  if(!(m&oy)){
   bool same=X.a[i][j],dist=(m&ox)==m&&X.ismotif(i,j);
   c=same?2:dist?1:0;
  }
  cap[i][j]=cap[j][i]=c;
 }
 auto force=[&](int i,int j){if(a[i][j])return true;if(!cap[i][j]||!rem[i]||!rem[j])return false;a[i][j]=a[j][i]=1;rem[i]--;rem[j]--;return true;};
 for(auto [i,j]:cx.M)if(!force(i,j))return;
 // A separated X witness has one possible donor. For grouped rows force the
 // edge only when all their singleton labels have the same Y holder.
 for(int i=0;i<n;i++)if(ox&bit(i)){
  Mask ds=0;for(int l=0;l<U;l++)if(xh[l]==i&&A.deg[A.h[l]]>0)ds|=bit(A.h[l]);
  if(!ds)return;
  if(pop(ds)==1&&!force(i,first(ds)))return;
 }
 // Enumerate all actual Y duplicate pairs first. They cannot involve a row
 // duplicate in X, or either O set, and require X adjacency and degree 3.
 vector<pair<int,int>> dp;
 for(auto [i,j,k]:X.e){Mask m=bit(i)|bit(j);if(m&(X.dup|ox|oy))continue;if(A.deg[i]!=3||A.deg[j]!=3)continue;
  if(rem[i]!=3-a[i][j]||rem[j]!=3-a[i][j])continue;
  dp.push_back({i,j});}
 int minpairs=(n-maxNY)/2;
 function<void(int,Mask,int)> dup=[&](int t,Mask used,int num){
  if(num+(int)dp.size()-t<minpairs)return;
  if(t==(int)dp.size()){
   if(num<minpairs)return;
   int ny=n-2*num;if(ny>maxNY||X.N+ny<n+pop(ox|oy))return;
   completeY(a,cap,rem,allmask&~used,[&](const Mat& yy){
    ygraphs++;Graph Y(yy);assert(Y.N==ny&&!(X.dup&Y.dup));
    for(auto [i,j]:cx.B)if(!Y.ismotif(i,j))return;
    for(int i=0;i<n;i++)if(ox&bit(i)){bool ok=false;for(int l=0;l<U;l++)if(xh[l]==i&&Y.a[i][A.h[l]])ok=true;if(!ok)return;}
    if(Y.demand(ox)>3*pop(ox)-slots(ox,xh)||!Y.boundary(oy,A.sing))return;
    // Common isolated triples with at most one singleton per row in both graphs.
    for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)for(int k=j+1;k<n;k++){
     Mask m=bit(i)|bit(j)|bit(k);if(m&(xmulti|A.multi))continue;
     if(!((X.adj[i]|X.adj[j]|X.adj[k]|Y.adj[i]|Y.adj[j]|Y.adj[k])&~m))return;
    }
    // Before cut enumeration classify Y; structural failure is usually cheap.
    vector<Class> yc;classifyY(X,Y,ox,oy,A,[&](const Class& cy){
     for(auto [i,j]:cy.B)for(int l=0;l<U;l++)if((xh[l]==i&&A.h[l]==j)||(xh[l]==j&&A.h[l]==i))return;
     int xd=0,yd=0,xe=0,ye=0;
     for(auto [i,j]:cx.M)xd+=X.a[i][j]==2;
     for(auto [i,j]:cy.M)yd+=Y.a[i][j]==2;
     for(auto [i,j,k]:X.e)if((ox&(bit(i)|bit(j)))==(bit(i)|bit(j)))xe+=k;
     for(auto [i,j,k]:Y.e)if((oy&(bit(i)|bit(j)))==(bit(i)|bit(j)))ye+=k;
     int xb=cx.B.size(),yb=cy.B.size();
     if(xb>yd||yb>xd)return;
     if(2*xd+yb>ye+pop(ox&~oy)||2*yd+xb>xe+pop(oy&~ox))return;
     if(!xmulti&&!A.multi){int r=0;for(int l=0;l<U;l++)r+=bool(ox&bit(xh[l]))&&bool(oy&bit(A.h[l]));
      int v=X.N-pop(ox)-2*xd+Y.N-pop(oy)-2*yd;int q=max(0,r-v);
      if(q>min(xe-xb,ye-yb))return;
     }
     yc.push_back(cy);
    });if(yc.empty())return;
    for(int m=1;m<(1<<(n-1));m++){
     auto [v,p]=X.cuts[m-1];int c[2]={};for(auto [i,j,k]:Y.e)if((m>>i&1)==(m>>j&1))c[m>>i&1]+=k;
     if(v+c[0]+c[1]+A.mismatch[m-1]<(p||!c[0]||!c[1]?6:4))return;
    }
    cutpass++;for(const auto& cy:yc)emit(X,Y,ox,oy,A,cx,cy);
   });return;
  }
  auto [i,j]=dp[t];Mask m=bit(i)|bit(j);
  dup(t+1,used,num);
  if(!(m&used)){
   int old=a[i][j],delta=3-old;if(rem[i]!=delta||rem[j]!=delta)return;
   a[i][j]=a[j][i]=3;rem[i]-=delta;rem[j]-=delta;
   dup(t+1,used|m,num+1);a[i][j]=a[j][i]=old;rem[i]+=delta;rem[j]+=delta;
  }
 };dup(0,0,0);
}
void process(const Graph& X){
 // Enumerate every literal singleton assignment and every possible O subset.
 for(const Assignment& A:assigns){
  Mask ay=0;for(int l=0;l<U;l++)if(X.a[xh[l]][A.h[l]])ay|=bit(A.h[l]);
  ay&=~X.dup;
  Mask ax=xsing&~X.dup;
  // If a row has no possible donor of positive Y repeat degree it cannot be O_X.
  for(int i=0;i<n;i++)if(ax&bit(i)){bool ok=false;for(int l=0;l<U;l++)if(xh[l]==i&&A.deg[A.h[l]]>0)ok=true;if(!ok)ax&=~bit(i);}
  for(Mask ox=ax;;ox=(ox-1)&ax){
   if(X.N<=bound(ox,xh)&&X.boundary(ox,xsing))for(Mask oy=ay;;oy=(oy-1)&ay){
    if(!((ox&oy)&~(xmulti|A.multi))&&X.demand(oy)<=3*pop(oy)-slots(oy,A.h)){
     int maxNY=bound(oy,A.h);
     if(X.N+maxNY>=n+pop(ox|oy)){
      profiles++;classifyX(X,ox,oy,A,[&](const Class& cx){generateY(X,ox,oy,A,cx,maxNY);});
     }
    }
    if(!oy)break;
   }
   if(!ox)break;
  }
 }
}
int main(int argc,char** argv){
 if(argc<3){cerr<<"usage: enum_u5_fast N pattern [first-rep last-rep]\n";return 1;}n=atoi(argv[1]);string pat=argv[2];if(argc>3)rep_from=atoi(argv[3]);if(argc>4)rep_to=atoi(argv[4]);assert(n<=K&&n%2==U%2&&(int)pat.size()<=n);allmask=(1<<n)-1;
 int p=0;dx.fill(3);for(int i=0;i<(int)pat.size();i++){int s=pat[i]-'0';dx[i]=3-s;xsing|=bit(i);if(s>1)xmulti|=bit(i);for(int j=0;j<s;j++)xh[p++]=i;}assert(p==U);
 p=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)pi[i][j]=pi[j][i]=p++;
 prepareperms();prepareassigns();start=chrono::steady_clock::now();Mat a{};Deg rem=dx;
 genX(0,rem,a,[&](const Mat& a){
  rawX++;Code c=0;vector<pair<int,int>> ee;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(a[i][j]){int p=pi[i][j];c|=Code(a[i][j])<<(2*p);ee.push_back({p,a[i][j]});}
  if(seen.count(c))return;
  for(const auto& ep:perms){Code z=0;for(auto [p,k]:ee)z|=Code(k)<<(2*ep[p]);seen.insert(z);}reps++;
  if(reps>=uint64_t(rep_from)&&reps<=uint64_t(rep_to)){Graph X(a,true);if(X.boundary(xsing,xsing))process(X);}
  if(reps%10==0||reps==uint64_t(rep_to))cerr<<"rep="<<reps<<" rawX="<<rawX<<" profiles="<<profiles<<" classes="<<classes<<" Y="<<ygraphs<<" cutpass="<<cutpass<<" models="<<models<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";
 });
 assert(seen.size()==rawX);cerr<<"FINAL n="<<n<<" pat="<<pat<<" rawX="<<rawX<<" reps="<<reps<<" profiles="<<profiles<<" classes="<<classes<<" Y="<<ygraphs<<" cutpass="<<cutpass<<" models="<<models<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";
}
