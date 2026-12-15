// Exact five-level uncapped LP witness via forced-high conflict closure.
// Uses the A98 descending suffix-state technique, with a new third maximal
// partner J for triples containing a prescribed high prefix family.
// Input r Q t0 k; n+1 boundary values; optional 2^(Q+1) selected bits.
// Mode solve: exact mincut discovery; mode verify: replay selected bits.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <queue>
#include <stdexcept>
#include <string>
#include <unordered_map>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;using I=boost::multiprecision::cpp_int;
int r,n,Q,T,t0,k;vector<int> u;
void require(bool b){if(!b)throw runtime_error("exact certificate check failed");}
I choose(int a,int b){if(b<0||b>a)return 0;I z=1;for(int j=1;j<=b;j++)z=z*(a-j+1)/j;return z;}
int F(int s,int t){return s<0?-1:min(r,(t-s)/2);}
int G(int s,int t,int prev){return s<0?-1:max(-1,min(prev,t-2*s));}
int J(int s,int t,int prev){return s<0?-1:max(-1,min(prev,t-s-k*(t>=t0)));}
int flag(int z,int v,int t){return z&&v>=0&&2*u[t]+v>t?(z==2||v>=u[t]?2:1):0;}
bool allowed(int s,int t){return s>=0&&3*s>t;}
bool valid(int s,int t){return s>=0&&s<=r&&s<=t&&s>=r-(n-t);}
using State=array<int,8>; // s,g,j,gf,gg,gj,Hflags,Allowed flags
struct Hash{size_t operator()(const State&a)const{size_t h=0;for(int v:a)h=h*1000003u+v+1;return h;}};
int pow3[]={1,3,9,27};
array<int,4> paths(const State&a,int t){return {a[0],F(a[0],t),a[1],a[2]};}
array<int,4> gpaths(const State&a){return {a[1],a[3],a[4],a[5]};}
State step(const State&a,int s,int t){
 int f=F(s,t),g=G(s,t,a[1]),j=J(s,t,a[2]);
 int gf=G(f,t,a[3]),gg=G(g,t,a[4]),gj=G(j,t,a[5]);
 int v[]={s,f,g,j},h=0,b=a[7];
 for(int i=0;i<4;i++){h+=pow3[i]*flag(a[6]/pow3[i]%3,v[i],t);if(allowed(v[i],t))b|=1<<i;}
 return {s,g,j,gf,gg,gj,h,b};
}
int typ(int m,int h){return m+T*h;}
bool high3(int z){return __builtin_popcount((unsigned)(z&((1<<t0)-1)))>=k;}
map<int,I> hist;map<array<int,3>,I> loss;
I V=0,A=0,Z=0,H3=0,eligible=0;
void prefix(State a,int t,array<int,4> m,int z1,int z2,const I&w){
 auto p=paths(a,t);
 if(t==t0){
   auto gs=gpaths(a);
   for(int i=0;i<4;i++)if(p[i]>=0){
     if(t0-p[i]>=2*k)z1|=1<<i;
     if(gs[i]>=k)z2|=1<<i;
   }
 }
 if(t){
   for(int b=0;b<=1;b++){int s=a[0]-b;if(!valid(s,t-1))continue;State c=step(a,s,t-1);auto q=paths(c,t-1);auto nm=m;
     for(int i=0;i<4;i++)if(p[i]>=0&&q[i]>=0){int d=p[i]-q[i];assert(d==0||d==1);nm[i]|=d<<(t-1);}
     prefix(c,t-1,nm,z1,z2,w);
   }return;
 }
 V+=w;if(!(a[7]&1))return;A+=w;
 auto gs=gpaths(a);array<int,4> types;
 for(int i=0;i<4;i++){
   bool al=p[i]>=0&&(a[7]>>i&1);
   bool z=(z1>>i&1)||((z2>>i&1)&&gs[i]>=0);
   types[i]=al&&!z?typ(m[i],a[6]/pow3[i]%3==2):-1;
 }
 bool h3=high3(m[0]);if(h3)H3+=w;
 if(types[0]<0){require(!h3);Z+=w;return;}
 eligible+=w;hist[types[0]]+=w;
 array<int,3> ls{types[1],types[2],types[3]};sort(ls.begin(),ls.end());
 // Duplicate or absent partners do not alter the union loss.
 for(int i=2;i>=1;i--)if(ls[i]==ls[i-1])ls[i]=-1;sort(ls.begin(),ls.end());
 if(ls[2]>=0){for(int z:ls)if(z>=0)require(!high3(z));loss[ls]+=w;}
}
void census(){
 unordered_map<State,I,Hash> cur,nxt;
 cur[step({r,r,r,r,r,r,40,0},r,n)]=1; // 1+3+9+27
 for(int t=n-1;t>=Q;t--){
   nxt.clear();nxt.reserve(cur.size()*2+8);
   for(auto &[a,w]:cur)for(int b=0;b<=1;b++){int s=a[0]-b;if(valid(s,t))nxt[step(a,s,t)]+=w;}
   cur.swap(nxt);
   if(t%12==0||t==Q)cerr<<"suffix t "<<t<<" states "<<cur.size()<<"\n";
 }
 for(auto &[a,w]:cur)prefix(a,Q,{0,0,0,0},0,0,w);
 require(V==choose(n,r));require(A*(r+1)==V*r);require(A==Z+eligible);
 I h=0;for(int j=k;j<=min(r,t0);j++)h+=choose(t0,j)*choose(n-t0,r-j);require(h==H3);
 I z=0;for(auto &[a,w]:hist)z+=w;require(z==eligible);
 I l=0;for(auto &[a,w]:loss)l+=w;require(l<=eligible);
 cerr<<"types "<<hist.size()<<" loss types "<<loss.size()<<" eligible "<<eligible<<" H3 "<<H3<<" Z "<<Z<<"\n";
}
struct Edge{int to,rev;I cap;bool forward;};
struct Flow{
 vector<vector<Edge>> g;vector<int> lv,it;int s,t;I inf;
 Flow(int n,int s_,int t_,I inf_):g(n),lv(n),it(n),s(s_),t(t_),inf(inf_){}
 void add(int u,int v,I c){require(c>=0);int a=g[u].size(),b=g[v].size();g[u].push_back({v,b,c,true});g[v].push_back({u,a,0,false});}
 bool bfs(){fill(lv.begin(),lv.end(),-1);queue<int>q;q.push(s);lv[s]=0;while(!q.empty()){int u=q.front();q.pop();for(auto&e:g[u])if(e.cap>0&&lv[e.to]<0){lv[e.to]=lv[u]+1;q.push(e.to);}}return lv[t]>=0;}
 I dfs(int u,I lim){if(u==t)return lim;for(int&i=it[u];i<(int)g[u].size();i++){auto&e=g[u][i];if(e.cap>0&&lv[e.to]==lv[u]+1){I z=dfs(e.to,min(lim,e.cap));if(z>0){e.cap-=z;g[e.to][e.rev].cap+=z;return z;}}}return 0;}
 I run(){I v=0;while(bfs()){fill(it.begin(),it.end(),0);while(true){I z=dfs(s,inf);if(z==0)break;v+=z;}}return v;}
 void verify(I value){
   require(!bfs());I cut=0;vector<I> bal(g.size());
   for(int i=0;i<(int)g.size();i++)for(auto&e:g[i]){
     require(e.cap>=0);if(!e.forward)continue;const auto& rev=g[e.to][e.rev];require(!rev.forward&&rev.to==i&&rev.cap>=0);
     I sent=rev.cap,capacity=e.cap+sent;bal[i]-=sent;bal[e.to]+=sent;
     if(lv[i]>=0&&lv[e.to]<0){require(e.cap==0);cut+=capacity;}
     if(lv[i]<0&&lv[e.to]>=0)require(sent==0);
   }
   for(int i=0;i<(int)g.size();i++)require(bal[i]==(i==s?-value:i==t?value:I(0)));
   require(cut==value);
 }
};
vector<pair<int,int>> orderEdges(){
 vector<pair<int,int>> es;
 for(int i=0;i<2*T;i++){
   for(int j=0;j<Q+1;j++)if(!(i>>j&1))es.push_back({i,i|(1<<j)});
   for(int j=1;j<Q;j++)if((i>>j&1)&&!(i>>(j-1)&1))es.push_back({i,i^(3<<(j-1))});
 }return es;
}
vector<int> solve(){
 int v=2*T+loss.size()+2,s=v-2,t=v-1;I inf=2*V+1;Flow f(v,s,t,inf);
 for(auto [i,w]:hist)f.add(s,i,w);
 for(auto [a,b]:orderEdges())f.add(a,b,inf);
 for(int i=0;i<2*T;i++)if(high3(i))f.add(s,i,inf);
 int j=2*T;for(auto &[ls,w]:loss){f.add(j,t,w);for(int i:ls)if(i>=0)f.add(i,j,inf);j++;}
 I value=f.run();f.verify(value);require(value<inf);
 vector<int> selected(2*T);for(int i=0;i<2*T;i++)selected[i]=f.lv[i]>=0;
 I B=0,C=0;for(auto &[i,w]:hist)if(selected[i])B+=w;
 for(auto &[ls,w]:loss){bool yes=false;for(int i:ls)if(i>=0&&selected[i])yes=true;if(yes)C+=w;}
 require(B-C==eligible-value);
 cout<<"EXACT closure flow "<<value<<" surplus "<<B-C<<"\n";return selected;
}
I verify(const vector<int>&selected){
 require(selected.size()==size_t(2*T));for(int i=0;i<2*T;i++){require(selected[i]==0||selected[i]==1);if(high3(i))require(selected[i]);}
 for(auto [a,b]:orderEdges())require(selected[a]<=selected[b]);
 I B=0,C=0;for(auto &[i,w]:hist)if(selected[i])B+=w;
 for(auto &[ls,w]:loss){bool yes=false;for(int i:ls)if(i>=0&&selected[i])yes=true;if(yes)C+=w;}
 I S=3*A-3*Z+2*H3+B-C,U=V-choose(n-2,r),gap=S-6*U;
 cout<<"EXACT five-level r "<<r<<" Q "<<Q<<" t0 "<<t0<<" k "<<k<<"\n";
 cout<<"V "<<V<<"\nA "<<A<<"\nU "<<U<<"\nH3 "<<H3<<"\nZ "<<Z<<"\nB "<<B<<"\nC "<<C<<"\nS6 "<<S<<"\ngap6 "<<gap<<"\n";
 return gap;
}
int main(int argc,char**argv){
 require(bool(cin>>r>>Q>>t0>>k)&&r>=1&&r<=60);n=3*r+1;
 require(1<=t0&&t0<=Q&&Q<=min(12,n)&&1<=k&&k<=min(r,t0)&&3*k>t0);
 T=1<<Q;u.resize(n+1);for(int t=0;t<=n;t++)require(bool(cin>>u[t])&&3*u[t]>t&&u[t]<=r+1);
 census();string mode=argc>1?argv[1]:"solve";vector<int> selected;
 if(mode=="solve")selected=solve();else if(mode=="verify"){selected.resize(2*T);for(int&b:selected)require(bool(cin>>b));}else if(mode=="data"){
   cout<<"base "<<V<<" "<<A<<" "<<Z<<" "<<H3<<"\n";for(auto &[i,w]:hist)cout<<"w "<<i<<" "<<w<<"\n";for(auto &[ls,w]:loss)cout<<"l "<<ls[0]<<" "<<ls[1]<<" "<<ls[2]<<" "<<w<<"\n";return 0;
 }else require(false);
 I gap=verify(selected);
 if(mode=="solve"&&argc>2){ofstream f(argv[2]);f<<r<<" "<<Q<<" "<<t0<<" "<<k<<"\n";for(int x:u)f<<x<<" ";f<<"\n";for(int x:selected)f<<x<<" ";f<<"\n";require(bool(f));}
 if(mode=="verify"&&argc>2&&string(argv[2])=="positive")require(gap>0);
}
