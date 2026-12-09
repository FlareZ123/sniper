#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <cstdint>
#include <cassert>
#include <cstdlib>
using namespace std;
constexpr int N=12;
int b,full,cap,mode,r=4,p=4;long long nodes=0,dead=0,matchings=0,limit=0;
int C[N][N],D[N][N],A[N],cov[N],deg[N];
inline int bit(int x){return __builtin_ctz((unsigned)x);}inline int pop(int x){return __builtin_popcount((unsigned)x);}
bool census(int rem,int skipped,int colors,int k){
 if(k==0){int free=rem|skipped;assert(pop(free)==p);matchings++;
  for(int z=free;z;z&=z-1){int u=bit(z);for(int q=z&(z-1);q;q&=q-1){int v=bit(q);if(C[u][v]>=0&&!(colors>>C[u][v]&1))return false;D[u][v]&=colors;D[v][u]=D[u][v];}}
  return true;}
 if(pop(rem)<2*k)return true;
 int u=bit(rem);rem^=1<<u;
 if(pop(skipped)<p&&pop(rem)>=2*k&&!census(rem,skipped|(1<<u),colors,k))return false;
 for(int q=rem&A[u];q;q&=q-1){int v=bit(q),c=C[u][v];if(!(colors>>c&1)&&!census(rem^(1<<v),skipped,colors|(1<<c),k-1))return false;}
 return true;
}
void put(int u,int v,int c){C[u][v]=C[v][u]=c;}
bool dfs(){++nodes;if(limit&&nodes>=limit){cerr<<"LIMIT "<<nodes<<endl;exit(2);}if(nodes%1000000==0)cerr<<nodes<<endl;
 for(int u=0;u<N;u++){A[u]=cov[u]=deg[u]=0;for(int v=0;v<N;v++){if(C[u][v]>=0){A[u]|=1<<v;cov[u]|=1<<C[u][v];deg[u]++;}D[u][v]=(u!=v&&C[u][v]<0?full:0);}if(deg[u]+b-pop(cov[u])>cap){++dead;return false;}}
 if(!census((1<<N)-1,0,0,r)){++dead;return false;}
 // Only cap and per-vertex spanningness; no star-forest or exceptional-class assumptions.
 int best=N+1,bu=-1,bc=-1,opts=0;
 for(int u=N-1;u>=0;u--){int missing=full^cov[u];int slots=0;for(int v=0;v<N;v++)if(deg[v]<cap&&(D[u][v]&missing)){slots|=1<<v;}
  if(pop(slots)<pop(missing)){++dead;return false;}
  for(int z=missing;z;z&=z-1){int c=bit(z),q=0;for(int v=0;v<N;v++)if(deg[v]<cap&&(D[u][v]>>c&1))q|=1<<v;int size=pop(q);if(!size){++dead;return false;}if(size<best){best=size;bu=u;bc=c;opts=q;}}
 }
 if(bu<0){cout<<"WITNESS nodes="<<nodes<<endl;for(int u=0;u<N;u++)for(int v=u+1;v<N;v++)if(C[u][v]>=0)cout<<u<<","<<v<<":"<<C[u][v]<<"\n";return true;}
 for(int q=opts;q;q&=q-1){int v=bit(q);put(bu,v,bc);if(dfs())return true;put(bu,v,-1);}return false;
}
int main(int argc,char**argv){b=atoi(argv[1]);mode=atoi(argv[2]);cap=(argc>3?atoi(argv[3]):11);limit=(argc>4?atoll(argv[4]):0);if(argc>5)r=atoi(argv[5]);p=N-2*r;full=(1<<b)-1;for(auto&r:C)fill(r,r+N,-1);for(int i=0;i<r;i++)put(2*i,2*i+1,i);
 if(mode){int a[4]={0,2,4,6};if((b==6||b==7)&&mode==2){a[1]=1;a[2]=2;}if(b==8&&mode==2){a[1]=1;a[2]=2;a[3]=4;}if(b==8&&mode==3){a[1]=1;a[2]=2;a[3]=3;}if(r==3&&mode==2){a[1]=1;a[2]=2;}for(int i=0;i<b-r;i++)put(2*r,a[i],r+i);}
 bool ans=dfs();cout<<"r="<<r<<" b="<<b<<" mode="<<mode<<" cap="<<cap<<" nodes="<<nodes<<" dead="<<dead<<" matchings="<<matchings<<" result="<<ans<<endl;return ans?3:0;}
