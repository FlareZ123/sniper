#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <map>
#include <set>
#include <tuple>
#include <vector>
using namespace std;
using Mask=uint32_t;
struct G {
 int n; vector<Mask> a;
 G(int n):n(n),a(n){}
 void add(int i,int j){a[i]|=1u<<j;a[j]|=1u<<i;}
 bool conn(Mask m) const { if(!m)return false; Mask q=m&-m,seen=q;while(q){int x=__builtin_ctz(q);q&=q-1;Mask z=a[x]&m&~seen;seen|=z;q|=z;}return seen==m; }
 bool valid(Mask m,Mask roots)const{Mask q=roots,seen=q;while(q){int x=__builtin_ctz(q);q&=q-1;Mask z=a[x]&m&~seen;seen|=z;q|=z;}return seen==m;}
 bool admissible()const{vector<Mask> covered(n);vector<int> path{0};function<void(int,Mask)> dfs=[&](int x,Mask s){if(x==1){for(size_t i=1;i<path.size();i++){int j=path[i-1],k=path[i];covered[j]|=1u<<k;covered[k]|=1u<<j;}return;}for(Mask m=a[x]&~s;m;m&=m-1){int y=__builtin_ctz(m);path.push_back(y);dfs(y,s|(1u<<y));path.pop_back();}};dfs(0,1);return covered==a;}
 int paths(int u,int v)const{function<int(int,Mask)> dfs=[&](int x,Mask s){if(x==v)return 1;int t=0;for(Mask m=a[x]&~s;m;m&=m-1){int y=__builtin_ctz(m);t+=dfs(y,s|(1u<<y));}return t;};return dfs(u,1u<<u);}
 int cycles()const{int ans=0;for(int u=0;u<n;u++){function<void(int,Mask)> dfs=[&](int x,Mask s){if(__builtin_popcount(s)>=3&&(a[x]&(1u<<u)))ans++;for(Mask m=a[x]&~s&~((1u<<(u+1))-1);m;m&=m-1){int y=__builtin_ctz(m);dfs(y,s|(1u<<y));}};dfs(u,1u<<u);}assert(ans%2==0);return ans/2;}
 array<int,5> stats()const{array<int,5>b{};for(Mask m=0;m<(1u<<(n-2));m++){Mask t=m<<2;b[0]+=valid(t|1,1);b[1]+=valid(t|2,2);b[2]+=valid(t|3,3);b[3]+=conn(t|3);b[4]+=conn(t);}return b;}
};
// State key: k=p-r,D,r,Ubar,Vbar,Zbar,Fbar,Jbar.
using Key=array<int,8>;
map<Key,vector<Mask>> outer, small;
long long tested=0, passed=0, tested_small=0;
void atom(const G &h,const vector<int>& mult,int U,int V,const vector<vector<int>>& pp){
 int c=h.n,x=0;for(int z:mult)x+=z;int r=c+x;
 if(__builtin_popcount((unsigned)U)+x<2||__builtin_popcount((unsigned)V)<2)return;
 // Exact degree conditions from high weighted validity; x is exactly the number of degree-two u-only leaves.
 int W=0, na=__builtin_popcount((unsigned)U)+x,nb=__builtin_popcount((unsigned)V);
 for(int i=0;i<c;i++){
  int dh=__builtin_popcount(h.a[i])+mult[i], u=(U>>i)&1, v=(V>>i)&1;
  if(dh+u+v<3)return; // excludes all non-leaf degree-two centers
  if(!u && (dh<3 || (!v&&dh==3)))return;
  W+=max(0,dh+u+v-3);
 }
 if((na-1)*(nb-1)+1+W>5+x)return;
 int p=0;for(int i=0;i<c;i++)for(int j=0;j<c;j++)if(V>>j&1)p+=(((U>>i)&1)+mult[i])*pp[i][j];
 int k=p-r;if(k<0||k>5)return;
 G g(r+2);for(int i=0;i<c;i++){
  for(int j=i+1;j<c;j++)if(h.a[i]>>j&1)g.add(i+2,j+2);
  if(U>>i&1)g.add(0,i+2);if(V>>i&1)g.add(1,i+2);
 }
 int z=c+2;for(int i=0;i<c;i++)for(int j=0;j<mult[i];j++){g.add(0,z);g.add(i+2,z++);}assert(z==g.n);
 tested++;
 // U+Z+V/8 >= 263/128.
 auto t=g.stats();int T=1<<r;
 if(128*(t[0]+t[2])+16*t[1]<263*T)return;
 if(!g.admissible())return;
 assert(g.paths(0,1)==p);
 int D=p*(p-1)/2-g.cycles();assert(D>=0);passed++;
 Key a={k,D,r,t[0],t[1],t[2],t[3],t[4]};outer.try_emplace(a,g.a);
}
void generate_outer(){
 for(int c=1;c<=5;c++){
  vector<pair<int,int>> edges;for(int i=0;i<c;i++)for(int j=i+1;j<c;j++)edges.emplace_back(i,j);
  for(Mask mask=0;mask<(1u<<edges.size());mask++){
   G h(c);for(size_t i=0;i<edges.size();i++)if(mask>>i&1)h.add(edges[i].first,edges[i].second);
   if(!h.conn((1u<<c)-1))continue;
   // Canonical labeled core filter: take lexicographically least adjacency array under every permutation.
   vector<int> perm(c);for(int i=0;i<c;i++)perm[i]=i;bool canon=true;
   do{vector<Mask>a(c);for(int i=0;i<c;i++)for(int j=0;j<c;j++)if(h.a[perm[i]]>>perm[j]&1)a[i]|=1u<<j;if(a<h.a){canon=false;break;}}while(next_permutation(perm.begin(),perm.end()));if(!canon)continue;
   vector<vector<int>>pp(c,vector<int>(c));for(int i=0;i<c;i++)for(int j=0;j<c;j++)pp[i][j]=h.paths(i,j);
   vector<int> mult(c);vector<vector<int>> ms{mult};
   for(int i=0;i<c;i++)for(int x=1;x<=8;x++){mult[i]=x;ms.push_back(mult);mult[i]=0;}
   for(int i=0;i<c;i++)for(int j=i+1;j<c;j++)for(int x=1;x<=2;x++)for(int y=1;y<=2;y++)if(x+y<=3){mult[i]=x;mult[j]=y;ms.push_back(mult);mult[i]=mult[j]=0;}
   for(const auto&m:ms){int x=0;for(int v:m)x+=v;if(c+x>9)continue;for(int u=0;u<(1<<c);u++)for(int v=0;v<(1<<c);v++)atom(h,m,u,v,pp);}
  }
 }
}
void generate_small(){
 for(int r=1;r<=4;r++){
  int n=r+2;vector<pair<int,int>> edges;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)edges.emplace_back(i,j);
  for(Mask mask=0;mask<(1u<<edges.size());mask++){
   G g(n);for(size_t i=0;i<edges.size();i++)if(mask>>i&1)g.add(edges[i].first,edges[i].second);
   if(!g.conn((1u<<n)-1))continue;
   auto t=g.stats();int T=1<<r;
   // For v-tail: 128*T*W_R = 128 Ubar + 64(Fbar+Zbar) +8(1+Vbar).
   if(128*t[0]+64*(t[2]+t[3])+8*(1+t[1])<263*T)continue;
   if(!g.admissible())continue;
   int p=g.paths(0,1),k=p-r-1;if(k< -1||k>5)continue;
   int D=p*(p-1)/2-g.cycles();assert(D>=0);tested_small++;
   Key a={k,D,r,t[0],t[1],t[2],t[3],t[4]};small.try_emplace(a,g.a);
  }
 }
}
void check_endpoint(){
 for(int C=6;C<=12;C++){
  int m=C-6;G g(C+3);for(int i=2;i<6+m;i++)g.add(0,i);
  for(int i:{2,3})g.add(1,i);g.add(2,3);g.add(2,4);g.add(3,5);
  for(int i=6;i<6+m;i++)g.add(1,i);
  for(int i:{6+m,7+m,8+m})g.add(0,i);
  for(int i=6+m;i<9+m;i++)for(int j=i+1;j<9+m;j++)g.add(i,j);
  int d=g.cycles(),N=0;for(Mask s=1;s<(1u<<g.n);s++)N+=g.conn(s);
  assert(d==C*(C+1)/2+C-9);assert(N==265*(1<<m)+C-21);
  cout<<"endpoint "<<C<<' '<<d<<' '<<N<<'\n';
 }
}
int main(){generate_outer();generate_small();
 set<pair<int,int>> A,T;int n17=0;
 for(const auto &[a,g]:outer)if(a[1]<=17){A.emplace(a[0],a[1]);if(a[1]==17){++n17;assert((a==Key{4,17,4,16,9,16,12,10}));}}
 for(const auto &[a,g]:small)T.emplace(a[0],a[1]);
 assert((A==set<pair<int,int>>{{2,3},{3,8},{3,9},{4,15},{4,16},{4,17}}));
 assert((T==set<pair<int,int>>{{0,0},{2,3},{3,8},{3,9},{4,6}}));assert(n17==1);
 cerr<<"tested outer="<<tested<<" passed="<<passed<<" distinct="<<outer.size()<<" small="<<tested_small<<" distinct="<<small.size()<<"\n";for(auto const&[a,g]:outer){cout<<"A";for(int x:a)cout<<' '<<x;cout<<"  #";for(Mask x:g)cout<<' '<<x;cout<<'\n';}for(auto const&[a,g]:small){cout<<"T";for(int x:a)cout<<' '<<x;cout<<"  #";for(Mask x:g)cout<<' '<<x;cout<<'\n';}check_endpoint();cout<<"PASS\n";}
