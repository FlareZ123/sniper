#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;using I=int64_t;using U=uint32_t;
constexpr int K=7,N=128,E=21,ND=80,D=120;constexpr I L=1LL<<35,INF=1LL<<58;
int sz[N];U em[N];vector<uint8_t> cliques[1<<E];
int pc(U x){return __builtin_popcount(x);}
struct Mod {
 int M,Z;vector<int>res,add;
 Mod(int m):M(m),Z(m*m),res((K+1)*(D+2)),add(Z*Z){
   int inv=1;while(6*inv%M!=1)++inv;
   int t0=(-5*inv%M+M)%M,t1=(10*inv)%M;
   auto mul=[&](int x,int y){int A=x/M,B=x%M,C=y/M,D=y%M;return ((A*C+B*D*t0)%M)*M+(A*D+B*C+B*D*t1)%M;};
   int p=M;for(int s=1;s<=K;++s){p=mul(p,2*M-1);int q=p;for(int a=s;a<=D+1;++a){res[s*(D+2)+a]=q;q=mul(q,1);}assert(q==0);}
   for(int i=0;i<Z;++i)for(int j=0;j<Z;++j)add[i*Z+j]=((i/M+j/M)%M)*M+(i%M+j%M)%M;
 }
 bool pass(const vector<uint8_t>&cl,const array<int,N>&lo,const array<int,N>&hi,const vector<int>&u,const vector<vector<vector<I>>>&a,const vector<int>&ord,int nd)const{
   vector<I>dp(Z),np(Z),c(Z);vector<int>opts;
   for(int jj=0;jj<min(nd,int(ord.size()));++jj){int j=ord[jj];fill(dp.begin(),dp.end(),INF);dp[M]=L*u[j];
     for(int S:cl){fill(c.begin(),c.end(),INF);opts.clear();
       for(int b=lo[S];b<=hi[S];++b){int x=res[sz[S]*(D+2)+b];if(c[x]==INF)opts.push_back(x);c[x]=min(c[x],a[j][sz[S]][b]);}
       fill(np.begin(),np.end(),INF);for(int y:opts){auto plus=&add[y*Z];for(int x=0;x<Z;++x)if(dp[x]!=INF){int t=plus[x];np[t]=min(np[t],dp[x]+c[y]);}}dp.swap(np);
     }if(dp[0]>0)return false;
   }return true;
 }
};
int main(int argc,char**argv){
 assert(argc==3);ifstream f(argv[1]),g(argv[2]);int dirs,cap;g>>dirs>>cap;assert(cap==D&&dirs<=ND);
 vector<int>u(dirs),v(dirs);for(int j=0;j<dirs;++j)g>>u[j]>>v[j];
 vector<vector<vector<I>>>a(dirs,vector<vector<I>>(K+1,vector<I>(D+2)));
 for(int j=0;j<dirs;++j)for(int s=1;s<=K;++s)for(int d=0;d<=D+1;++d)g>>a[j][s][d];assert(g);
 for(int S=1;S<N;++S){sz[S]=pc(S);int e=0;for(int i=0;i<K;++i)for(int j=i+1;j<K;++j,++e)if((S>>i&1)&&(S>>j&1))em[S]|=1<<e;}
 for(U F=0;F<(1u<<E);++F)for(int S=1;S<N;++S)if((F&em[S])==em[S])cliques[F].push_back(S);
 Mod m5(5),m25(25);array<int,K>d;long long keys=0,n0=0,n5=0,n25=0,nF=0;int m,f0;
 while(f>>d[0]){
   for(int j=1;j<K;++j)f>>d[j];f>>m>>f0;assert(f);int mask=(1<<m)-1;vector<int>U0(1<<m);if(m)for(int&x:U0)f>>x;assert(f);++keys;
   U fixed=em[mask],required=0;int e0=0,e=0;for(int i=0;i<K;++i)for(int j=i+1;j<K;++j,++e)if(i<m&&j<m){if(f0>>e0&1)required|=1u<<e;++e0;}
   array<int,N>lo{},hi{};array<bool,N>possible{};
   for(int S=1;S<N;++S){int ss=sz[S];lo[S]=ss;hi[S]=U0[S&mask];
     if(m&&!(S&~mask)){lo[S]=hi[S]=U0[S];possible[S]=lo[S]>=ss;continue;}
     if(m)lo[S]=max(lo[S],ss+1);lo[S]=max(lo[S],U0[S&mask]);
     for(int i=0;i<K;++i)if(S>>i&1){lo[S]=max(lo[S],d[i]);if(i>=m)hi[S]+=d[i];}
     hi[S]=min(hi[S],D+1);possible[S]=lo[S]<=hi[S];
   }
   vector<array<I,N>>w(dirs);vector<I>lb(dirs);vector<int>ord(dirs);iota(ord.begin(),ord.end(),0);
   for(int j=0;j<dirs;++j){lb[j]=L*u[j];for(int S=1;S<N;++S){
     if(!possible[S]||(em[S]&fixed&~required))continue;
     I z=*min_element(a[j][sz[S]].begin()+lo[S],a[j][sz[S]].begin()+hi[S]+1);
     w[j][S]=z;lb[j]+=sz[S]==1||(m&&(S&mask)==S)?z:min(I(0),z);
   }}sort(ord.begin(),ord.end(),[&](int i,int j){return lb[i]>lb[j];});if(lb[ord[0]]>0)continue;
   U free=((1u<<E)-1)^fixed;
   for(U F=free;;F=(F-1)&free){
     U G=F|required;auto&cl=cliques[G];int tight=1;bool ok=true;
     for(int S:cl){if(!possible[S]){ok=false;break;}if(lo[S]==sz[S])++tight;}
     if(ok&&tight>=5){++nF;
       for(int j:ord){I z=L*u[j];for(int S:cl)z+=w[j][S];if(z>0){ok=false;break;}}
       if(ok){++n0;for(int j=0;j<dirs;++j){lb[j]=L*u[j];for(int S:cl)lb[j]+=w[j][S];}
         vector<int>o=ord;sort(o.begin(),o.end(),[&](int i,int j){return lb[i]>lb[j];});
         if(m5.pass(cl,lo,hi,u,a,o,10)){++n5;if(m25.pass(cl,lo,hi,u,a,o,14)){++n25;for(int x:d)cout<<x<<' ';cout<<m<<' '<<G;for(int x:U0)cout<<' '<<x;cout<<'\n';}}
       }
     }if(!F)break;
   }
   if(keys%10==0)cerr<<keys<<" graph candidates "<<nF<<" projections "<<n0<<" mod5 "<<n5<<" mod25 "<<n25<<'\n';
 }
 cerr<<"DONE "<<keys<<" graph candidates "<<nF<<" projections "<<n0<<" mod5 "<<n5<<" mod25 "<<n25<<'\n';
}
