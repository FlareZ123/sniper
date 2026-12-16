// Exact normalized C17 marginal census for m=18,r=9.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <vector>
using namespace std;
constexpr int P=17,M=18,R=9;
constexpr int primes[2]={103,137};
using V=array<uint8_t,P>;using Poly=array<int,R+1>;using Polys=array<Poly,2>;
struct Row{V n;Polys f;};
int roots[2],phase[2][P];
vector<Row> L[2][M+1];
uint64_t total=0,mod1=0,mod2=0,exact=0;
int power(int x,int a,int p){int z=1;for(;a;a>>=1,x=x*x%p)if(a&1)z=z*x%p;return z;}
void add(Polys&f,int i){for(int q=0;q<2;q++)for(int k=R;k>=1;k--)f[q][k]=(f[q][k]+phase[q][i]*f[q][k-1])%primes[q];}
int coef(const Poly&a,const Poly&b,int p){int s=0;for(int k=0;k<=R;k++)s+=a[k]*b[R-k];return s%p;}
void gen(int side,int i,int end,int sum,int limit,int lo,int hi,V&n,Polys f){if(i==end){L[side][sum].push_back({n,f});return;}
 int maxv=min(hi,limit-sum-lo*(end-i-1));if(maxv<lo)return;
 for(int l=0;l<lo;l++)add(f,i);
 for(int v=lo;v<=maxv;v++){n[i]=v;gen(side,i+1,end,sum+v,limit,lo,hi,n,f);if(v<maxv)add(f,i);}n[i]=0;}
bool check(const V&n){uint64_t d[R+1][P]={};d[0][0]=1;for(int i=0;i<P;i++)for(int l=0;l<n[i];l++)for(int k=R;k>=1;k--)for(int y=0;y<P;y++)d[k][y]+=d[k-1][(y+P-i)%P];for(int y=0;y<P;y++)if(d[R][y]!=48620/P)return false;return true;}
int main(){for(int q=0;q<2;q++){int p=primes[q];for(int d=2;d*d<=p;d++)assert(p%d);for(int w=2;w<p;w++)if(power(w,P,p)==1){roots[q]=w;break;}assert(roots[q]>1);int s=0;for(int i=0;i<P;i++){phase[q][i]=power(roots[q],i,p);s+=phase[q][i];}assert(s%p==0);}
 for(int lo=0;lo<=1;lo++)for(int hi=2;hi<=M;hi++){
  if(lo*(P-1)+hi>M||hi*(P-1)+lo<M)continue;
  for(int s=0;s<2;s++)for(auto&v:L[s])v.clear();
  V a{},b{};Polys f{},g{};f[0][0]=f[1][0]=g[0][0]=g[1][0]=1;
  a[0]=lo;a[1]=hi;for(int j=0;j<lo;j++)add(f,0);for(int j=0;j<hi;j++)add(f,1);
  gen(0,2,9,lo+hi,M-8*lo,lo,hi,a,f);gen(1,9,P,0,M-(hi+8*lo),lo,hi,b,g);
  for(int t=0;t<=M;t++)for(const auto&x:L[0][t])for(const auto&y:L[1][M-t]){total++;if(coef(x.f[0],y.f[0],primes[0]))continue;mod1++;if(coef(x.f[1],y.f[1],primes[1]))continue;mod2++;V n{};for(int i=0;i<P;i++)n[i]=x.n[i]+y.n[i];if(!check(n))continue;exact++;int extra=0;for(int v:n){assert(v==1||v==2);extra+=v==2;}assert(extra==1);}
  fprintf(stderr,"lo %d hi %d cumulative %llu %llu %llu %llu\n",lo,hi,(unsigned long long)total,(unsigned long long)mod1,(unsigned long long)mod2,(unsigned long long)exact);
 }
 assert(exact==1);printf("C17 normalized %llu mod103 %llu mod137 %llu exact %llu\n",(unsigned long long)total,(unsigned long long)mod1,(unsigned long long)mod2,(unsigned long long)exact);
}
