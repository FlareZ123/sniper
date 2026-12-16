#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <limits>
#include <numeric>
#include <vector>
using namespace std;using I=int64_t;using U=uint64_t;
const int MAXD=16;using V=array<I,MAXD>;
struct Col{int id,cost;I w;V q;};
int dim,t,npos,nzero,nvars;I S,L;vector<int>piv,counts,pc;vector<Col>pos,zero;vector<vector<U>>reach;V target;
uint64_t leaves=0,profiles=0,nodes=0,pruned=0;
bool group=false;
vector<V> ming,maxg,minw,maxw,mods;
bool bounds(int start,I rem,const V&z){for(int j=0;j<dim;j++){
 if((__int128)z[j]*minw[start][j]<(__int128)rem*ming[start][j]||(__int128)(z[j]-t*L)*maxw[start][j]>(__int128)rem*maxg[start][j])return false;
 if(z[j]%mods[start][j])return false;
 }return true;}

inline bool bit(int j,I b){return (reach[j][b>>6]>>(b&63))&1;}
void emit(V z,int used){int sum=used;for(int j=0;j<dim;j++){if(z[j]<0||z[j]%L)return;I c=z[j]/L;if(c>t)return;counts[piv[j]]=c;sum+=pc[j]*c;}assert(sum==t);profiles++;cout<<"PROFILE";for(int i=0;i<nvars;i++)if(counts[i])cout<<" "<<i<<":"<<counts[i];cout<<"\n";for(int i:piv)counts[i]=0;}
void zenum(int j,V z,int used){if(j==nzero){emit(z,used);return;}auto&c=zero[j];int mx=c.cost?t-used:t;for(int n=0;n<=mx;n++){counts[c.id]=n;zenum(j+1,z,used+n*c.cost);for(int h=0;h<dim;h++)z[h]-=c.q[h];}counts[c.id]=0;}
void dfs(int start,I rem,V z,int used,U mask){nodes++;
 if(!nzero){if(!bounds(start,rem,z)){pruned++;return;}}
 else if(nzero==1){U newmask=0;for(U bits=mask;bits;bits&=bits-1){int k=__builtin_ctzll(bits);if(used+k*zero[0].cost>t)continue;V v=z;for(int j=0;j<dim;j++)v[j]-=k*zero[0].q[j];if(bounds(start,rem,v))newmask|=U(1)<<k;}mask=newmask;if(!mask){pruned++;return;}}
 if(!rem){leaves++;if(nzero==1){for(U bits=mask;bits;bits&=bits-1){int k=__builtin_ctzll(bits);counts[zero[0].id]=k;V v=z;for(int j=0;j<dim;j++)v[j]-=k*zero[0].q[j];emit(v,used+k*zero[0].cost);}counts[zero[0].id]=0;}else zenum(0,z,used);return;}
 for(int j=start;j<npos;j++){if(!bit(j,rem))break;const auto&c=pos[j];if(c.w>rem){if(group)continue;break;}int mx=min<I>(rem/c.w,c.cost?t-used:t);
 if(group&&c.cost&&start>=3){for(int h=0;h<3;h++)if(c.q[h]>0)mx=min<I>(mx,z[h]/c.q[h]);}
 V zz=z;I b=rem;for(int n=1;n<=mx;n++){b-=c.w;for(int h=0;h<dim;h++)zz[h]-=c.q[h];if(bit(j+1,b)){counts[c.id]=n;dfs(j+1,b,zz,used+n*c.cost,mask);}}counts[c.id]=0;}}
int main(int argc,char**argv){group=argc>1;assert(cin>>dim>>t>>npos>>nzero>>nvars>>S>>L);assert(dim<=MAXD&&S>=0&&L>0);piv.resize(dim);pc.resize(dim);counts.assign(nvars,0);for(int&x:piv)cin>>x;for(int&x:pc)cin>>x;for(int j=0;j<dim;j++)cin>>target[j];pos.resize(npos);zero.resize(nzero);I big=0;for(auto*vec:{&pos,&zero})for(auto&c:*vec){cin>>c.id>>c.cost>>c.w;assert(c.cost==0||c.cost==1);for(int j=0;j<dim;j++){cin>>c.q[j];big=max(big,abs(c.q[j]));}}for(int j=0;j<dim;j++)big=max(big,abs(target[j]));assert((__int128)big*(nvars+1)*(t+1)<numeric_limits<I>::max());if(group){assert(dim==7&&nzero==0&&npos>=3);for(int i=0;i<npos;i++){assert(pos[i].cost==(i>=3));if(i>=3)for(int j=0;j<3;j++)assert(pos[i].q[j]>=0);}}else assert(is_sorted(pos.begin(),pos.end(),[](auto&a,auto&b){return a.w<b.w;}));size_t nw=(S>>6)+1;reach.resize(npos+1);reach[npos].assign(nw,0);reach[npos][0]=1;U lastmask=(S&63)==63?~U(0):(U(1)<<((S&63)+1))-1;for(int j=npos-1;j>=0;j--){reach[j]=reach[j+1];auto&a=reach[j];for(I w=pos[j].w;w<=S;w*=2){size_t k=w>>6;int b=w&63;for(size_t i=nw;i-->k;){U z=a[i-k]<<b;if(b&&i>k)z|=a[i-k-1]>>(64-b);a[i]|=z;}a.back()&=lastmask;if(w>S/2)break;}}
 ming.resize(npos+1);maxg.resize(npos+1);minw.resize(npos+1);maxw.resize(npos+1);mods.resize(npos+1);
for(int j=0;j<dim;j++){minw[npos][j]=maxw[npos][j]=1;mods[npos][j]=L;}
for(int i=npos-1;i>=0;i--){ming[i]=ming[i+1];maxg[i]=maxg[i+1];minw[i]=minw[i+1];maxw[i]=maxw[i+1];mods[i]=mods[i+1];for(int j=0;j<dim;j++){I q=pos[i].q[j],w=pos[i].w;if((__int128)q*minw[i][j]<(__int128)ming[i][j]*w){ming[i][j]=q;minw[i][j]=w;}if((__int128)q*maxw[i][j]>(__int128)maxg[i][j]*w){maxg[i][j]=q;maxw[i][j]=w;}mods[i][j]=gcd(mods[i][j],abs(q));}}
assert(t<63);if(bit(0,S))dfs(0,S,target,0,(U(1)<<(t+1))-1);cerr<<"PRUNED "<<pruned<<"\n";cout<<"DONE "<<nodes<<" "<<leaves<<" "<<profiles<<"\n";}
