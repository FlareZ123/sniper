// Exact scalar affine trajectory obstruction for E9, b=5.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
using namespace std;using U=uint32_t;using W=uint64_t;using S5=array<int,5>;using S4=array<int,4>;
int m(int x){int a=x%17;return a<0?a+17:a;}
int invs[17],pw[17][16];
S5 canon(S5 s){S5 out={17,17,17,17,17};for(int a:s)for(int b:s)if(a!=b){S5 r;for(int i=0;i<5;i++)r[i]=m((s[i]-a)*invs[m(b-a)]);sort(r.begin(),r.end());out=min(out,r);}return out;}
constexpr U ALL=(1u<<17)-1;
U amp[1<<17]={};int main(){for(int i=1;i<17;i++)for(int j=1;j<17;j++)if(m(i*j)==1)invs[i]=j;for(int i=0;i<17;i++){pw[i][0]=1;for(int j=1;j<16;j++)pw[i][j]=m(i*pw[i][j-1]);}
 // Every possible negative four-set of the required affine shape, its unique dilation.
 for(int a=1;a<17;a++)for(int c=0;c<17;c++){U mask=0;for(int b:{3,9,10,12})mask|=1u<<m(c+a*b);assert(__builtin_popcount(mask)==4);U b=1u<<pw[a][9];assert(!amp[mask]||amp[mask]==b);amp[mask]=b;}
 int nshape=0;for(U u=0;u<=ALL;u++)if(amp[u])nshape++;assert(nshape==272);
 set<S5> ss;for(int a=2;a<17;a++)for(int b=a+1;b<17;b++)for(int c=b+1;c<17;c++)ss.insert(canon({0,1,a,b,c}));assert(ss.size()==25);
 // Every nine-root polynomial, with the necessary nine low times including 0.
 vector<array<int,17>> R(1<<17);int sevenConst=0;for(U z=0;z<=ALL;z++)if(__builtin_popcount(z)==9){int cnt[17]={};for(int t=0;t<17;t++){int v=1;for(U u=z;u;u&=u-1)v=m(v*(t-__builtin_ctz(u)));R[z][t]=v;assert((v==0)==bool(z>>t&1));if(v)cnt[v]++;}for(int a=1;a<17;a++)if(cnt[a]>=7)sevenConst++;}assert(sevenConst==0);
 W profiles=0,collisionOK=0,enough=0,timeMasks=0,ratio=0;int maxLight=0;
 for(auto s:ss)for(int b1=0;b1<17;b1++)for(int b2=0;b2<17;b2++)for(int b3=0;b3<17;b3++)for(int b4=0;b4<17;b4++){
  profiles++;int bs[5]={0,b1,b2,b3,b4};U good=0,distinct=0;array<U,17> A={};bool ok=true;
  for(int t=0;t<17;t++){int v[5],cnt[17]={};U u=0;for(int i=0;i<5;i++){v[i]=m(s[i]+bs[i]*t);u|=1u<<v[i];cnt[v[i]]++;}int n=__builtin_popcount(u);if(n<4){ok=false;break;}if(n==5)distinct|=1u<<t;for(int i=0;i<5;i++){U w=cnt[v[i]]==1?u^(1u<<v[i]):u;if(__builtin_popcount(w)==4)A[t]|=amp[w];}if(A[t])good|=1u<<t;if(n==4&&!A[t]){ok=false;break;}}
  if(!ok)continue;collisionOK++;good&=~1u;maxLight=max(maxLight,__builtin_popcount(good));if(__builtin_popcount(good)<8)continue;enough++;
  // Every eight-light subset of the compatible times, with all collisions forced light.
  U forced=ALL^distinct;if((forced&good)!=forced||__builtin_popcount(forced)>8)continue;U opt=good&~forced;int rem=8-__builtin_popcount(forced);for(U q=opt;;q=(q-1)&opt){if(__builtin_popcount(q)==rem){U light=q|forced,z=ALL^light;assert(z&1);timeMasks++;int t0=__builtin_ctz(light),r0=R[z][t0];U possible=A[t0];for(int c=1;c<17;c++){if(!(possible&(1u<<m(c*r0))))continue;bool pass=true;for(U u=light;u;u&=u-1){int t=__builtin_ctz(u);if(!(A[t]&(1u<<m(c*R[z][t])))){pass=false;break;}}if(pass){ratio++;cout<<"SURVIVE Z "<<z<<" scale "<<c<<" intercepts";for(int a:s)cout<<" "<<a;cout<<" slopes";for(int a:bs)cout<<" "<<a;cout<<"\n";}}}if(!q)break;}
 }
 cout<<"Scalar negative shapes "<<nshape<<"; intercept orbits "<<ss.size()<<"; constant-scale seven-ratio cases "<<sevenConst<<"\n";
 cout<<"Profiles "<<profiles<<" collision-compatible "<<collisionOK<<" max compatible lights "<<maxLight<<" enough-light "<<enough<<" time masks "<<timeMasks<<" ninth-moment survivors "<<ratio<<"\n";
}
