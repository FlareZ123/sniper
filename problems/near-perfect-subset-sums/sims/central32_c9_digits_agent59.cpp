// Central r32 cyclic C9 unsigned and selected signed marginals, Frobenius digit compression.
#include <array>
#include <vector>
#include <set>
#include <map>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <algorithm>
using namespace std;
using V3=array<int,3>;using V9=array<int,9>;using Poly=array<int,33>;using DP=array<array<int,9>,33>;
const V3 R={22,21,21};const V9 N9={8,7,7,7,7,7,7,7,7};const int mods[]={127,163};int roots[2];
int mod(int x,int p){x%=p;return x<0?x+p:x;}
int power(int x,int k,int p){int r=1;for(;k;k>>=1,x=x*x%p)if(k&1)r=r*x%p;return r;}
int root(int p){for(int w=2;w<p;w++)if(power(w,9,p)==1&&power(w,3,p)!=1){int s=0;for(int j=0;j<9;j++)s+=power(w,j,p);assert(s%p==0);return w;}assert(false);return 0;}
void add(DP&P,int deg,int i,int sign){for(int k=32;k>=deg;k--)for(int y=0;y<9;y++)P[k][y]=mod(P[k][y]+sign*P[k-deg][mod(y-i,9)],3);}
vector<V3> digits(int total){vector<V3> v;for(int a=0;a<3;a++)for(int b=0;b<3;b++)for(int c=0;c<3;c++)if((a+b+c)%3==total%3)v.push_back({a,b,c});return v;}
vector<V3> unsigned_lifts(int u,V3 d){int q=(R[u]-d[0]-d[1]-d[2])/3;vector<V3> out;for(int a=0;a<=q;a++)for(int b=0;b<=q-a;b++)out.push_back({d[0]+3*a,d[1]+3*b,d[2]+3*(q-a-b)});return out;}
vector<V3> signed_lifts(int u,V3 d,int B){vector<V3> out;for(int a=d[0];a<=N9[u];a+=3)for(int b=d[1];b<=N9[u+3];b+=3)for(int c=d[2];c<=N9[u+6];c+=3)if(a+b+c==B)out.push_back({a,b,c});return out;}
struct Row{V3 n;array<Poly,2> f;};
Row row(int u,V3 a,bool sign){Row row{};row.n=a;for(int h=0;h<2;h++){row.f[h][0]=1;for(int j=0;j<3;j++){int i=u+3*j,c=power(roots[h],i,mods[h]);int n=sign?N9[i]:a[j];for(int l=0;l<n;l++)for(int k=32;k>=1;k--)row.f[h][k]=mod(row.f[h][k]+(sign&&l<a[j]?-1:1)*c*row.f[h][k-1],mods[h]);}}return row;}
Poly mul(const Poly&a,const Poly&b,int p){Poly c{};for(int k=0;k<=32;k++){int s=0;for(int j=0;j<=k;j++)s+=a[j]*b[k-j];c[k]=s%p;}return c;}
int coef(const Poly&a,const Poly&b,int p){int s=0;for(int j=0;j<=32;j++)s+=a[j]*b[32-j];return s%p;}
V9 merge(V3 a,V3 b,V3 c){V9 n{};for(int i=0;i<3;i++){n[3*i]=a[i];n[3*i+1]=b[i];n[3*i+2]=c[i];}return n;}
bool exact(V9 n,bool sign){int64_t P[33][9]={};P[0][0]=1;for(int i=0;i<9;i++){int c=sign?N9[i]:n[i];for(int l=0;l<c;l++)for(int k=32;k>=1;k--)for(int y=0;y<9;y++)P[k][y]+=(sign&&l<n[i]?-1:1)*P[k-1][mod(y-i,9)];}for(int y=0;y<9;y++)if(P[32][y]!=(sign?0:1832624140942590534LL/9))return false;return true;}
struct Counts{uint64_t patterns=0,lifts=0,mod1=0,mod2=0,exact=0;};
Counts run(V3 B,bool sign){Counts cnt;for(auto a:digits(sign?B[0]:R[0]))for(auto b:digits(sign?B[1]:R[1]))for(auto c:digits(sign?B[2]:R[2])){
 array<V3,3> d={a,b,c};array<vector<V3>,3> ls;DP P{};P[0][0]=1;bool valid=true;
 for(int u=0;u<3;u++){
  ls[u]=sign?signed_lifts(u,d[u],B[u]):unsigned_lifts(u,d[u]);if(ls[u].empty()){valid=false;break;}
  int lo=0,hi=0;
  for(int j=0;j<3;j++){int i=u+3*j;int x=d[u][j];lo+=x;for(int l=0;l<x;l++)add(P,1,i,sign?-1:1);if(sign){int e=mod(N9[i]-x,3);hi+=e;for(int l=0;l<e;l++)add(P,1,i,1);}}
  int q=( (sign?B[u]:R[u])-lo)/3;for(int l=0;l<q;l++)add(P,3,3*u,sign?-1:1);
  if(sign){int qpos=(R[u]-B[u]-hi)/3;assert(qpos>=0);for(int l=0;l<qpos;l++)add(P,3,3*u,1);}
 }
 if(!valid)continue;bool ok=true;for(int y=0;y<9;y++)if(P[32][y]!=(sign?0:2))ok=false;if(!ok)continue;cnt.patterns++;
 array<vector<Row>,3> rr;for(int u=0;u<3;u++)for(auto x:ls[u])rr[u].push_back(row(u,x,sign));
 for(auto&x:rr[0])for(auto&y:rr[1]){Poly a0=mul(x.f[0],y.f[0],mods[0]),a1=mul(x.f[1],y.f[1],mods[1]);for(auto&z:rr[2]){cnt.lifts++;if(coef(a0,z.f[0],mods[0]))continue;cnt.mod1++;if(coef(a1,z.f[1],mods[1]))continue;cnt.mod2++;V9 n=merge(x.n,y.n,z.n);if(sign){int tau3=(n[3]+n[6])%2,tau1=(n[1]+n[8])%2,tau4=(n[4]+n[5])%2,tau7=(n[7]+n[2])%2;if(!tau3||tau1!=tau4||tau4!=tau7)continue;}if(!exact(n,sign))continue;cnt.exact++;if(!sign){int extra=0;for(int i=0;i<9;i++){assert(n[i]==7||n[i]==8);if(n[i]==8){assert(i%3==0);extra++;}}assert(extra==1);}}}
 }
 return cnt;}
int main(){for(int i=0;i<2;i++){int p=mods[i];for(int d=2;d*d<=p;d++)assert(p%d);roots[i]=root(p);}assert(1832624140942590534LL/9%3==2);
 auto c=run({0,0,0},false);printf("UNSIGNED %llu %llu %llu %llu %llu\n",(unsigned long long)c.patterns,(unsigned long long)c.lifts,(unsigned long long)c.mod1,(unsigned long long)c.mod2,(unsigned long long)c.exact);assert(c.patterns==27&&c.lifts==588000&&c.exact==3);
 int a,b,d;while(scanf("%d %d %d",&a,&b,&d)==3){auto c=run({a,b,d},true);printf("SIGNED %d %d %d %llu %llu %llu %llu %llu\n",a,b,d,(unsigned long long)c.patterns,(unsigned long long)c.lifts,(unsigned long long)c.mod1,(unsigned long long)c.mod2,(unsigned long long)c.exact);}}
