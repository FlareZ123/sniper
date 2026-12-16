// Exact decorated graph and residue-conditioned projection filter for h=2.
// Input: sorted capped degree tuples and integer projection lower-bound table.
// The degree cap's sentinel represents all degrees beyond 120.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using I=int64_t;
constexpr int K=6,N=1<<K,E=15;
constexpr I L=1LL<<35,INF=1LL<<58;
struct ModFilter {
 int M,D,ndir;
 vector<vector<int>>res,add;
 ModFilter(int m,int d,int n):M(m),D(d),ndir(n),res(K+1,vector<int>(D+2)),add(M*M,vector<int>(M*M)) {
  assert(M==4||M==8||M==16);assert(D+1-K>=8);
  int inv=1;while(3*inv%M!=1)++inv;
  int t0=(-2*inv%M+M)%M,t1=(4*inv)%M;
  auto mul=[&](int x,int y){int A=x/M,B=x%M,C=y/M,E=y%M;return ((A*C+B*E*t0)%M)*M+(A*E+B*C+B*E*t1)%M;};
  int p=M;for(int s=1;s<=K;++s){p=mul(p,2*M-1);int q=p;for(int a=s;a<=D;++a){res[s][a]=q;q=mul(q,1);}assert(q==0);}
  for(int x=0;x<M*M;++x)for(int y=0;y<M*M;++y)add[x][y]=((x/M+y/M)%M)*M+(x%M+y%M)%M;
 }
 bool pass(const vector<int>&cliques,const array<int,N>&lo,const array<int,N>&hi,const array<int,N>&sz,const vector<int>&u,const vector<vector<vector<I>>>&a,const vector<int>&order)const{
  vector<I>dp(M*M),np(M*M),costs(M*M);
  for(int jj=0;jj<min(ndir,(int)order.size());++jj){int j=order[jj];fill(dp.begin(),dp.end(),INF);dp[M]=L*u[j];
   for(int S:cliques){fill(costs.begin(),costs.end(),INF);for(int b=lo[S];b<=hi[S];++b)costs[res[sz[S]][b]]=min(costs[res[sz[S]][b]],a[j][sz[S]][b]);fill(np.begin(),np.end(),INF);for(int y=0;y<M*M;++y)if(costs[y]!=INF)for(int x=0;x<M*M;++x)if(dp[x]!=INF){int t=add[x][y];np[t]=min(np[t],dp[x]+costs[y]);}dp.swap(np);}
   if(dp[0]>0)return false;
  }
  return true;
 }
};
int main(int argc,char**argv){
 assert(argc==3);ifstream f(argv[1]),g(argv[2]);int dirs,D;g>>dirs>>D;assert(D==120);vector<int>u(dirs),v(dirs);for(int j=0;j<dirs;++j)g>>u[j]>>v[j];
 vector<vector<vector<I>>>a(dirs,vector<vector<I>>(K+1,vector<I>(D+2)));for(int j=0;j<dirs;++j)for(int s=1;s<=K;++s)for(int d=0;d<=D+1;++d)g>>a[j][s][d];assert(g);
 array<int,N>emask{},sz{};for(int S=1;S<N;++S){sz[S]=__builtin_popcount((unsigned)S);int e=0;for(int i=0;i<K;++i)for(int j=i+1;j<K;++j,++e)if((S>>i&1)&&(S>>j&1))emask[S]|=1<<e;}
 vector<vector<int>>cliques(1<<E);for(int F=0;F<(1<<E);++F)for(int S=1;S<N;++S)if((F&emask[S])==emask[S])cliques[F].push_back(S);
 ModFilter m4(4,D,12),m8(8,D,20),m16(16,D,24);array<int,K>d;long long tuples=0,pairs=0,n0=0,n4=0,n8=0,n16=0;
 while(f>>d[0]){for(int j=1;j<K;++j)f>>d[j];assert(f);assert(is_sorted(d.begin(),d.end()));++tuples;
  array<int,N>lo{},hi{};for(int S=1;S<N;++S){lo[S]=sz[S];for(int i=0;i<K;++i)if(S>>i&1){lo[S]=max(lo[S],d[i]);hi[S]+=d[i];}hi[S]=min(hi[S],D+1);assert(lo[S]<=hi[S]);}
  vector<array<I,N>>w(dirs);vector<I>lb(dirs);vector<int>order(dirs);iota(order.begin(),order.end(),0);
  for(int j=0;j<dirs;++j){lb[j]=L*u[j];for(int S=1;S<N;++S){I m=*min_element(a[j][sz[S]].begin()+lo[S],a[j][sz[S]].begin()+hi[S]+1);w[j][S]=m;lb[j]+=sz[S]==1?m:min(I(0),m);}}
  sort(order.begin(),order.end(),[&](int i,int j){return lb[i]>lb[j];});
  for(int F=0;F<(1<<E);++F){int cap=1;for(int S:cliques[F])if(lo[S]==sz[S])++cap;if(cap<2)continue;++pairs;
   bool ok=true;for(int j:order){I b=L*u[j];for(int S:cliques[F])b+=w[j][S];if(b>0){ok=false;break;}}
   if(!ok)continue;++n0;
   for(int j=0;j<dirs;++j){lb[j]=L*u[j];for(int S:cliques[F])lb[j]+=w[j][S];}
   vector<int>ord(dirs);iota(ord.begin(),ord.end(),0);sort(ord.begin(),ord.end(),[&](int i,int j){return lb[i]>lb[j];});
   if(!m4.pass(cliques[F],lo,hi,sz,u,a,ord))continue;++n4;
   if(!m8.pass(cliques[F],lo,hi,sz,u,a,ord))continue;++n8;
   if(!m16.pass(cliques[F],lo,hi,sz,u,a,ord))continue;++n16;
   assert(d.back()<=19&&accumulate(d.begin(),d.end(),0)<=44);for(int x:d)cout<<x<<' ';cout<<F<<'\n';
  }
 }
 assert(f.eof());cerr<<"tuples "<<tuples<<" graph candidates "<<pairs<<" projections "<<n0<<" mod4 "<<n4<<" mod8 "<<n8<<" mod16 "<<n16<<'\n';assert(tuples==5903&&n0==298812&&n4==1969&&n8==1673&&n16==1530);
}
