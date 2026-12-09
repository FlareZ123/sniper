// Exact independent verifier for the F512-defined cubic-ratio family in F4^9.
// Direct polynomial multiplication in GF(2)[X]/(X^9+X^4+1),
// then the quadratic scalar extension omega^2+omega+1=0.
#include <array>
#include <vector>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
using namespace std;
using U=uint32_t;using V=uint64_t;
constexpr U Q=512,mask=511;
uint16_t mult[Q][Q],rt[Q];
U prod(U a,U b){U s=0;for(;b;b>>=1){if(b&1)s^=a;a<<=1;if(a&Q)a^=529;}return s;}
U power(U a,U n){U s=1;for(;n;n>>=1,a=prod(a,a))if(n&1)s=prod(s,a);return s;}
U omega(U a){U x=a&mask,y=a>>9;return y|((x^y)<<9);}
U ratio(U a){return rt[a&mask]|(U(rt[a>>9])<<9);}
U scale(U a,U c){switch(c){case 0:return 0;case 1:return a;case 2:return omega(a);default:return a^omega(a);}}
bool insert(U *p,U x){while(x){int j=31-__builtin_clz(x);if(!p[j]){p[j]=x;return true;}x^=p[j];}return false;}
bool good2(const U *z){U p[9]={};for(int i=0;i<4;i++){if(!insert(p,z[i])||!insert(p,rt[z[i]]))return false;}return true;}
bool good4(const U *z){U p[18]={};for(int i=0;i<4;i++){U x=z[i],y=ratio(x);if(!insert(p,x)||!insert(p,omega(x))||!insert(p,y)||!insert(p,omega(y)))return false;}return true;}
struct Dir{array<U,5> c;int j;};vector<Dir> bin,non;
void init(U r){bool seen[Q]={};U x=1;for(U i=0;i<Q-1;i++){assert(x&&!seen[x]);seen[x]=true;x=prod(x,2);}assert(x==1);for(U i=0;i<Q;i++){for(U j=0;j<Q;j++)mult[i][j]=prod(i,j);rt[i]=prod(r,i);}assert(power(r,8)==r&&r>1);for(int j=0;j<5;j++)for(U code=0;code<(1u<<(2*(4-j)));code++){Dir u{};u.j=j;u.c[j]=1;U k1=1u<<(2*j),k2=k1;bool binary=true;for(int k=j+1;k<5;k++){U c=(code>>(2*(k-j-1)))&3;u.c[k]=c;k1|=c<<(2*k);k2|=(c>=2?c^1:c)<<(2*k);if(c>=2)binary=false;}if(binary)bin.push_back(u);else if(k1<k2)non.push_back(u);}assert(bin.size()==31&&non.size()==155); // each nonbinary direction in a conjugate pair
}
void cols(const U (&d)[5][5],const Dir&u,U *z){int k=0;for(int j=0;j<5;j++)if(j!=u.j){U x=d[u.j][j];for(int i=u.j+1;i<5;i++)x^=scale(d[i][j],u.c[i]);z[k++]=x;}}
int main(int argc,char**argv){U r=power(2,73);init(r);U a[5]={1,r,mult[r][r],2,mult[2][r]};U b[5]={0,1,0,0,0};U lo=argc>1?stoul(argv[1]):0,hi=argc>2?stoul(argv[2]):(1u<<27);assert(hi<=1u<<27&&lo<=hi);V binaryPass=0,liftPass=0;array<V,31> fail2{};array<V,155> fail4{};for(U k=lo;k<hi;k++){b[2]=k&mask;b[3]=(k>>9)&mask;b[4]=k>>18;U d[5][5]={};for(int i=0;i<5;i++)for(int j=i+1;j<5;j++)d[i][j]=d[j][i]=mult[a[i]][b[j]]^mult[a[j]][b[i]];U z[4];bool ok=true;for(int i=0;i<31;i++){cols(d,bin[i],z);if(!good2(z)){fail2[i]++;ok=false;break;}}if(!ok)continue;binaryPass++;cout<<"BINARY b="<<b[2]<<","<<b[3]<<","<<b[4]<<"\n";for(int i=0;i<155;i++){cols(d,non[i],z);if(!good4(z)){fail4[i]++;ok=false;break;}}if(ok){liftPass++;cout<<"WITNESS b="<<b[2]<<","<<b[3]<<","<<b[4]<<"\n";}}
cout<<"r="<<r<<" range="<<lo<<":"<<hi<<" binary="<<binaryPass<<" lift="<<liftPass<<"\n";cout<<"binary failures:";for(auto v:fail2)cout<<" "<<v;cout<<"\nlift failures:";for(auto v:fail4)cout<<" "<<v;cout<<"\n";V s=binaryPass;for(auto v:fail2)s+=v;assert(s==hi-lo);s=liftPass;for(auto v:fail4)s+=v;assert(s==binaryPass);}
