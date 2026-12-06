#include <array>
#include <vector>
#include <algorithm>
#include <cassert>
#include <cstdio>
#include <cstdint>
using namespace std;
constexpr int M=22,R=11,N=705432;
using V=vector<int>;using Poly=array<int,R+1>;
int powmod(int x,int n,int p){int z=1;for(;n;n>>=1,x=x*x%p)if(n&1)z=z*x%p;return z;}
int root(int d,int p){for(int k=2;k*k<=p;k++)assert(p%k);for(int w=2;w<p;w++){if(powmod(w,d,p)!=1)continue;bool ok=1;for(int e=1;e<d;e++)if(powmod(w,e,p)==1)ok=0;if(ok)return w;}assert(false);return 0;}
bool uniform(const V& n){int d=n.size();int D[R+1][21]={};D[0][0]=1;for(int i=0;i<d;i++)for(int t=0;t<n[i];t++)for(int k=R;k>0;k--)for(int y=0;y<d;y++)D[k][y]+=D[k-1][(y+d-i)%d];for(int y=0;y<d;y++)if(D[R][y]!=N/d)return false;return true;}
struct Filter{int p,d;V w;Filter(int D,int P):p(P),d(D),w(d){int z=root(d,p);for(int i=0;i<d;i++)w[i]=powmod(z,i,p);}void add(Poly& f,int i){for(int k=R;k>0;k--)f[k]=(f[k]+w[i]*f[k-1])%p;}bool pass(const V&n){Poly f{};f[0]=1;for(int i=0;i<d;i++)for(int t=0;t<n[i];t++)add(f,i);return !f[R];}};
Filter F7(7,29),F21(21,43),G21(21,127);
vector<V> cols,rows,exact;
uint64_t total7=0,passed7=0,total21=0,pass21=0,pass21b=0;
void comp7(V& n,int i,int left,int lo,int hi){if(i==7){if(left)return;total7++;if(!F7.pass(n))return;passed7++;if(uniform(n)){cols.push_back(n);for(int v:n)printf("%d ",v);puts("");}return;}for(int k=max(lo,left-(6-i)*hi);k<=min(hi,left-(6-i)*lo);k++){n[i]=k;comp7(n,i+1,left-k,lo,hi);}}
void joint(const V& c,V& rem,V& n,int j,Poly f,Poly g){if(j==7){if(rem!=V(3,0))return;total21++;if(f[R])return;pass21++;if(g[R])return;pass21b++;if(uniform(n)){exact.push_back(n);for(int v:n)printf("%d ",v);puts("");}return;}
 for(int a=0;a<=min(c[j],rem[0]);a++)for(int b=0;b<=min(c[j]-a,rem[1]);b++){int t=c[j]-a-b;if(t>rem[2])continue;int ns[]={a,b,t};Poly h=f,k=g;for(int u=0;u<3;u++){int i=(7*u+3*j)%21;n[i]=ns[u];rem[u]-=ns[u];for(int l=0;l<ns[u];l++){F21.add(h,i);G21.add(k,i);}}joint(c,rem,n,j+1,h,k);for(int u=0;u<3;u++)rem[u]+=ns[u];}}
int main(){for(int a=0;a<=M;a++)for(int b=0;b<=M-a;b++){int c=M-a-b;if(a<b||b<c)continue;V n={a,b,c};if(uniform(n)){rows.push_back(n);printf("C3: %d %d %d\n",a,b,c);}}
 V n(7);for(int lo=0;lo<=3;lo++)for(int hi=4;hi<=M;hi++){n[0]=lo;n[1]=hi;comp7(n,2,M-lo-hi,lo,hi);}printf("C7 normalized %llu mod %llu exact %zu\n",(unsigned long long)total7,(unsigned long long)passed7,cols.size());
 for(auto c:cols)for(auto r:rows){V n(21);Poly f{},g{};f[0]=g[0]=1;joint(c,r,n,0,f,g);}printf("C21 %llu %llu %llu exact %zu\n",(unsigned long long)total21,(unsigned long long)pass21,(unsigned long long)pass21b,exact.size());
 assert(rows==vector<V>({{8,7,7}}));assert(cols==vector<V>({{2,7,3,3,2,3,2},{3,4,3,3,3,3,3}}));assert(exact==vector<V>({{0,1,1,5,1,1,1,1,1,1,1,1,0,1,1,1,1,1,0,1,1},{1,1,1,2,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1}}));assert(total7==18125&&passed7==649&&total21==483877&&pass21==11059&&pass21b==80);puts("PASS");}
