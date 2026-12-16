// Exact finite-field alternating coefficient evaluator for R=V(s)/B.
// Build: g++ -O3 -std=c++17 finite-field-coefficients-agent45.cpp -o ff
// Usage: ./ff p degree lower_polynomial_coefficients n a0 ... a_(n-1) e0 ... e_(n-1)
// Field elements and lower polynomial coefficients encoded in base p; leading coefficient is 1.
// Inputs a0=0<a1<...<a_(n-1), sum e_i=n.
// Output is c(Q) mod p for Q=product x_i^e_i, using rotation representatives.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using U=uint64_t;
int p,r,q,n,poly,gen,mod;
int add[64][64],sub[64][64],mul[64][64],lg[64],ex[128],neg[64];
int a[20],A[20],av[20],e[20],pw[20][64];
int value=0,vbase; U good=0,nodes=0;
vector<pair<int,int>> powers;
int prod(int x,int y){
 int res=0;
 for(int j=0;j<r;j++){
  int c=y%p;y/=p;
  if(c){
   int xx=x,rr=res,t=0,k=1;
   for(int h=0;h<r;h++){t+=((rr%p+c*(xx%p))%p)*k;rr/=p;xx/=p;k*=p;}
   res=t;
  }
  int high=x/(q/p);x=(x*p)%q;
  int xx=x,rr=poly,t=0,k=1;
  for(int h=0;h<r;h++){t+=((xx%p+p-(high*(rr%p))%p)%p)*k;rr/=p;xx/=p;k*=p;}
  x=t;
 }
 return res;
}
void setup(){
 q=1;for(int i=0;i<r;i++)q*=p;assert(q<=64);mod=q-1;
 for(int x=0;x<q;x++)for(int y=0;y<q;y++){
  int a=x,b=y,t=0,k=1;
  for(int i=0;i<r;i++){t+=((a%p+b%p)%p)*k;a/=p;b/=p;k*=p;}
  add[x][y]=t;mul[x][y]=prod(x,y);
 }
 for(int x=0;x<q;x++)for(int y=0;y<q;y++)if(add[x][y]==0)neg[x]=y;
 for(int x=0;x<q;x++)for(int y=0;y<q;y++)sub[x][y]=add[x][neg[y]];
 // Existence of an element of order q-1 also certifies the quotient ring is a field.
 for(gen=2;gen<q;gen++){
  int c=1,j=0;
  do{ex[j++]=c;c=mul[c][gen];if(c==0)break;}while(c!=1&&j<q);
  if(j==mod&&c==1)break;
 }
 assert(gen<q);
 for(int j=0;j<mod;j++){lg[ex[j]]=j;ex[j+mod]=ex[j];}lg[0]=-1;
}
inline int vv(U mask){
 int v=0;
 while(mask){
  int x=__builtin_ctzll(mask);mask&=mask-1;
  U m=mask;
  while(m){int y=__builtin_ctzll(m);m&=m-1;v+=lg[sub[y][x]];}
 }
 return v%mod;
}
void rec(int i,unsigned used,U mask,int par,int b){
 ++nodes;
 if(i==n){
  int u=add[av[n-2]][av[n-1]],v=add[av[n-1]][av[1]];
  if(u==v||(mask>>u&1)||(mask>>v&1))return;
  par^=__builtin_popcountll(mask>>u)&1;mask|=1ull<<u;
  par^=__builtin_popcountll(mask>>v)&1;mask|=1ull<<v;
  b+=lg[sub[av[0]][av[n-3]]]+lg[sub[av[1]][av[n-2]]]+lg[sub[av[2]][av[n-1]]];
  int w=ex[(vv(mask)-b%mod-vbase+2*mod)%mod];if(par)w=neg[w];
  ++good;
  int m=0;
  for(int z=0;z<n;z++){
   int c=1;
   for(auto [h,f]:powers)c=mul[c][pw[f][av[(z+h)%n]]];
   m=add[m][c];
  }
  value=add[value][mul[m][w]];
  return;
 }
 unsigned rem=((1u<<n)-1)^used;
 while(rem){
  int x=__builtin_ctz(rem);rem&=rem-1;
  U m=mask;int c=A[x],t=b,pp=par^(__builtin_popcount(used>>x)&1);
  if(i>=2){
   int z=add[add[av[i-2]][av[i-1]]][c];
   if(m>>z&1)continue;
   pp^=__builtin_popcountll(m>>z)&1;m|=1ull<<z;
  }
  if(i>=3)t+=lg[sub[c][av[i-3]]];
  a[i]=x;av[i]=c;rec(i+1,used|(1u<<x),m,pp,t);
 }
}
int main(int argc,char**argv){
 assert(argc>=5);p=atoi(argv[1]);r=atoi(argv[2]);poly=atoi(argv[3]);n=atoi(argv[4]);
 setup();assert(n<=19&&n<=q&&argc==5+2*n);
 U mask=0;int esum=0;
 for(int i=0;i<n;i++){
  A[i]=atoi(argv[5+i]);assert(A[i]>=0&&A[i]<q&&(i==0?A[i]==0:A[i]>A[i-1]));
  mask|=1ull<<A[i];e[i]=atoi(argv[5+n+i]);assert(e[i]>=0&&e[i]<=n);
  esum+=e[i];if(e[i])powers.push_back({i,e[i]});
 }
 assert(esum==n);
 for(int x=0;x<q;x++){pw[0][x]=1;for(int k=1;k<=n;k++)pw[k][x]=mul[pw[k-1][x]][x];}
 vbase=vv(mask);av[0]=a[0]=0;rec(1,1,0,0,0);
 assert(value<p);cout<<"p="<<p<<" q="<<q<<" n="<<n<<" good="<<good<<" nodes="<<nodes<<" coefficient="<<value<<"\n";
}
