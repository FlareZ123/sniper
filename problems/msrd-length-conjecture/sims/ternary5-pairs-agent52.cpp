#include <array>
#include <vector>
#include <set>
#include <cassert>
#include <cstdint>
#include <iostream>
using namespace std;
constexpr int Q=243,m=5;
int A[Q][Q],M[Q][Q],I[Q],F[m][Q],neg[Q];
int add(int a,int b){int c=0,p=1;for(int j=0;j<m;j++,p*=3){c+=((a%3+b%3)%3)*p;a/=3;b/=3;}return c;}
int mulmod(int a,int b,int mod){int v[9]{};for(int i=0,x=a;i<m;i++,x/=3)for(int j=0,y=b;j<m;j++,y/=3)v[i+j]=(v[i+j]+(x%3)*(y%3))%3;for(int i=8;i>=m;i--)if(v[i]){int x=mod;for(int j=0;j<m;j++,x/=3)v[i-m+j]=(v[i-m+j]+(3-v[i])*(x%3))%3;}int c=0,p=1;for(int j=0;j<m;j++,p*=3)c+=v[j]*p;return c;}
int powr(int a,int n){int b=1;while(n){if(n&1)b=M[a][b];a=M[a][a];n>>=1;}return b;}
using V=array<int,3>;
V cross(V a,V b){return {A[M[a[1]][b[2]]][neg[M[a[2]][b[1]]]],A[M[a[2]][b[0]]][neg[M[a[0]][b[2]]]],A[M[a[0]][b[1]]][neg[M[a[1]][b[0]]]]};}
int main(){for(int a=0;a<Q;a++)for(int b=0;b<Q;b++)A[a][b]=add(a,b);for(int a=0;a<Q;a++)neg[a]=A[a][a];int mod=7; // x^5+2x+1
for(int a=0;a<Q;a++)for(int b=0;b<Q;b++)M[a][b]=mulmod(a,b,mod);for(int a=1;a<Q;a++){for(int b=1;b<Q;b++)if(M[a][b]==1){I[a]=b;break;}assert(I[a]);}for(int x=0;x<Q;x++){F[0][x]=x;for(int e=1;e<m;e++)F[e][x]=M[M[F[e-1][x]][F[e-1][x]]][F[e-1][x]];}
vector<int> X,ns;int gamma=0;for(int x=1;x<Q;x++){if(x<neg[x])X.push_back(x);if(powr(x,121)==2){ns.push_back(x);if(!gamma)gamma=x;}}assert(X.size()==121&&ns.size()==121&&gamma==2);
static bool E[5][5][Q][Q];
for(int a=1;a<m;a++)for(int b=1;b<m;b++)if(a!=b){for(int u=0;u<Q;u++)for(int v=0;v<Q;v++)E[a][b][u][v]=true;set<V> lines;for(size_t i=0;i<X.size();i++)for(size_t j=i+1;j<X.size();j++){int x=X[i],y=X[j];V n=cross({x,F[a][x],F[b][x]},{y,F[a][y],F[b][y]});assert((n!=V{}));for(int c:n)if(c){for(int&v:n)v=M[v][I[c]];break;}lines.insert(n);}assert(lines.size()==1210);for(auto n:lines){if(n[2]){for(int u=0;u<Q;u++){int v=M[neg[A[n[0]][M[n[1]][u]]]][I[n[2]]];E[a][b][u][v]=false;}}else if(n[1]){int u=M[neg[n[0]]][I[n[1]]];for(int v=0;v<Q;v++)E[a][b][u][v]=false;}else assert(n[0]);}int good=0,both=0;for(int u=0;u<Q;u++)for(int v=0;v<Q;v++)if(E[a][b][u][v]){good++;if(u&&v&&powr(u,121)==2&&powr(v,121)==2)both++;}cout<<"pair "<<a<<","<<b<<" good="<<good<<" both_ns="<<both<<endl;assert(good==(a+b==5?122:243)&&both==(a+b==5?121:0));}
uint64_t total=0;for(int a=1;a<m;a++)for(int b=1;b<m;b++)if(a!=b)for(int c=1;c<m;c++)for(int d=1;d<m;d++)if(c!=d){vector<int> admiss;for(int z:ns){bool ok=1;for(int x:X){int u=M[gamma][M[F[c][x]][I[x]]],v=M[z][M[F[d][x]][I[x]]];if(!E[a][b][u][v]){ok=0;break;}}if(!ok)continue;for(int x:X){int u=M[I[gamma]][M[F[a][x]][I[x]]],v=M[I[z]][M[F[b][x]][I[x]]];if(!E[c][d][u][v]){ok=0;break;}}if(ok)admiss.push_back(z);}if(!admiss.empty()){cout<<a<<","<<b<<" | "<<c<<","<<d<<" : ";for(int z:admiss)cout<<z<<",";cout<<endl;assert(a==c&&b==d&&a+b==5&&admiss.size()==1&&admiss[0]==2);total+=admiss.size();}}
cout<<"total normalized pair configs="<<total<<endl;assert(total==4);
}
