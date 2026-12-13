// Exact variance-box and bipartition certificates for order 13p.
#include <array>
#include <algorithm>
#include <cassert>
#include <iostream>
#include <vector>
using namespace std;
constexpr int Q=13,N=12,ALL=(1<<N)-1,INF=10000;
using Vec=array<int,Q>;using Energy=array<int,Q>;
int F(int m){return 1+(m+1)*(m+1)/4;}
int sum(const Vec&x){int s=0;for(int a:x)s+=a;return s;}
// Greedy cheapest +2 increments give the minimum sum of squares at each sum.
int variance_min(Vec l,const Vec&u){
 int s=0,ss=0;for(int a:l){s+=a;ss+=a*a;}int d=Q*ss-s*s;
 while(true){int j=-1;for(int i=0;i<Q;i++)if(l[i]<u[i]&&(j<0||l[i]<l[j]))j=i;
  if(j<0)break;ss+=4*l[j]+4;l[j]+=2;s+=2;d=min(d,Q*ss-s*s);}return d;
}
Energy energy(const Vec&ns){Energy E,B;E.fill(INF);E[0]=0;
 for(int j=1;j<Q;j++){int n=ns[j];if(!n)continue;B.fill(INF);
  for(int r=0;r<Q;r++)for(int k=0;k<=n;k++){int u=(r+j*k)%Q;B[u]=min(B[u],E[r]+n*n/4-k*(n-k));}E=B;}return E;
}
int maxe(const Energy&E){return *max_element(E.begin(),E.end());}
int truncated_loss(const Energy&E){int mx=maxe(E),L=0;for(int e:E)L+=max(e,mx-1);return L;}
long long nodes=0,prune=0,leaf=0,proper=0,expand_wide=0;
int mincoarse=9999;
void search(Vec l,Vec u,int r){
 nodes++;Energy E=energy(l);int mx=maxe(E),L=0;
 if(mx<INF){L=truncated_loss(E);int d0=variance_min(l,u);if(d0+4*(Q-1)-Q*r+r%2>=4*L){prune++;return;}}
 else if(maxe(energy(u))==INF){proper++;return;}
 int j=-1;for(int i=0;i<Q;i++)if(l[i]<u[i]&&(j<0||u[i]-l[i]>u[j]-l[j]))j=i;
 if(j<0){
  if(mx==INF){proper++;return;}leaf++;
  int X=sum(l),m=X-1,H=1;for(int v:l)H+=v*v/4;
  int d=Q*H-L-F(m);assert(d<0);mincoarse=min(mincoarse,d);
  bool canexpand=false;for(int v:l)if(v>=Q-1)canexpand=true;
  if(canexpand){assert(d+Q*count(l.begin(),l.end(),0)>=0);expand_wide+=d<-Q;}
  int p0=max({Q,H-mx+1,F(l[0]-1)+1,*max_element(l.begin()+1,l.end())});
  int pmax=(2*F(m)-2)/Q;assert(p0>pmax);return;
 }
 int cut=l[j]+2*((u[j]-l[j])/4);Vec hi=u,lo=l;hi[j]=cut;lo[j]=cut+2;
 search(l,hi,r);search(lo,u,r);
}
void roots(Vec l,Vec u,int j,int r){
 if(j==Q-1){search(l,u,r);return;}
 for(int x=(j==0?1:0);x<=2;x++){l[j]=x;u[j]=x?Q-1+x%2:0;roots(l,u,j+1,r+x%2);}
}
void partitions(){
 int pw[N];pw[0]=1;for(int i=1;i<N;i++)pw[i]=3*pw[i-1];vector<int> loss(3*pw[N-1]);
 for(int code=0;code<(int)loss.size();code++){
  Vec n{};int x=code;for(int j=1;j<=N;j++){n[j]=x%3;x/=3;}
  Energy E=energy(n);loss[code]=maxe(E)>=INF?INF:sum(E);
 }
 int worst[13]={},counts[13]={};
 for(int mask=0;mask<=ALL;mask++){
  int o=__builtin_popcount((unsigned)mask);if(o<7)continue;
  int whole=0;for(int j=0;j<N;j++)whole+=(mask>>j&1?1:2)*pw[j];
  int best=INF;for(int A=1;A<ALL;A+=2){int code=0;for(int j=0;j<N;j++)if(A>>j&1)code+=(mask>>j&1?1:2)*pw[j];best=min(best,loss[code]+loss[whole-code]);}
  worst[o]=max(worst[o],best);counts[o]++;
 }
 const int expected[]={8,4,0,0,0,0};for(int o=7;o<=12;o++)assert(worst[o]==expected[o-7]);
 for(int o=7;o<=12;o++)cout<<"odd="<<o<<" patterns="<<counts[o]<<" worst_partition_loss="<<worst[o]<<"\n";
}
int main(){Vec l{},u{};roots(l,u,0,0);cout<<"nodes="<<nodes<<" pruned="<<prune<<" leaves="<<leaf<<" proper="<<proper<<" mincoarse="<<mincoarse<<" expanded_wide="<<expand_wide<<"\n";partitions();}
