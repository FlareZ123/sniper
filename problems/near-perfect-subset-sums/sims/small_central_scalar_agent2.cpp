// Centered exact scalar census, c=1, p odd prime, m=p+j.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;using U=uint64_t;
U choose(int n,int k){U a=1;for(int i=1;i<=k;i++)a=a*(n-i+1)/i;return a;}
int mod(int x,int p){x%=p;return x<0?x+p:x;}
int powmod(int x,int n,int p){int a=1;for(;n;n>>=1,x=x*x%p)if(n&1)a=a*x%p;return a;}
bool prime(int x){if(x<2)return false;for(int d=2;d*d<=x;d++)if(x%d==0)return false;return true;}
struct Search{
 int p,j,m,r,qs[2],w[2][19]{};array<int,19> n{};U total=0,balanced=0,sign=0,root1=0,root2=0,uniform=0;vector<int8_t> cache;
 Search(int pp,int jj):p(pp),j(jj),m(p+j),r(m/2),cache(size_t(1)<<(2*p),-1){assert(p<=13&&prime(p)&&j>0&&j<p&&j%2);int q=1;for(int k=0;k<2;k++){do{q+=p;}while(!prime(q));qs[k]=q;int x=1;for(int a=2;x==1;a++)x=powmod(a,(q-1)/p,q);assert(x!=1&&powmod(x,p,q)==1);w[k][0]=1;for(int a=1;a<p;a++)w[k][a]=w[k][a-1]*x%q;}}
 bool signs(int D,int O){auto &v=cache[(D<<p)|O];if(v>=0)return v;for(int t=1;t<=p/2;t++){int dt=0,ot=0;for(int x=0;x<p;x++){int y=t*x%p;if(D>>x&1)dt|=1<<y;if(O>>x&1)ot|=1<<y;}int par=0,first=-1;bool diff=false;for(int x=0;x<p;x++){if(dt>>x&1){if(first<0)first=par;else if(par!=first){diff=true;break;}}par^=(ot>>x)&1;}if(!diff)return v=0;}return v=1;}
 bool root(int k){int q=qs[k];array<int,19>a{};a[0]=1;int done=0;for(int x=0;x<p;x++)for(int t=0;t<n[x];t++){done++;for(int z=min(r,done);z>0;z--)a[z]=(a[z]+a[z-1]*w[k][x])%q;}return !a[r];}
 bool exact(){array<array<U,19>,19>a{};a[0][0]=1;int done=0;for(int x=0;x<p;x++)for(int t=0;t<n[x];t++){done++;for(int k=min(r,done);k>0;k--)for(int y=0;y<p;y++)a[k][y]+=a[k-1][mod(y-x,p)];}for(int y=1;y<p;y++)if(a[r][y]!=a[r][0])return false;return true;}
 void test(int D,int O){total++;if(!D){balanced++;return;}if(!signs(D,O))return;sign++;if(!root(0))return;root1++;if(!root(1))return;root2++;if(!exact())return;uniform++;cerr<<"NONBALANCED p "<<p<<" j "<<j<<" n";for(int x=0;x<p;x++)cerr<<' '<<n[x];cerr<<'\n';}
 void rec(int x,int rem,int moment,int D,int O){if(x==p-2){for(int a=mod(moment-rem,p);a<=rem;a+=p){int b=rem-a;n[x]=a;n[x+1]=b;assert(mod(moment+x*a+(x+1)*b,p)==0);test(D|(!a<<x)|(!b<<(x+1)),O|((a&1)<<x)|((b&1)<<(x+1)));}return;}for(int k=0;k<=rem;k++){n[x]=k;rec(x+1,rem-k,mod(moment+x*k,p),D|(!k<<x),O|((k&1)<<x));}}
 void run(){rec(0,m,0,0,0);assert(total*p==choose(m+p-1,p-1));cout<<p<<' '<<j<<" total "<<total<<" balanced "<<balanced<<" sign "<<sign<<" root1 "<<root1<<" root2 "<<root2<<" nonbalanced_uniform "<<uniform<<endl;}
};
int main(){for(int p:{3,5,7,11,13})for(int j=1;j<p&&(p!=13||j<=3);j+=2)Search(p,j).run();}
