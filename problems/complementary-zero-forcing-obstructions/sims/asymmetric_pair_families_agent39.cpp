// Exact all-attachment search for the asymmetric-edge families, C++17.
#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
using namespace std;
using E=vector<pair<int,int>>;using P=array<int,2>;
P prof(int c,const E&core,int X,int Y,int m){int n=c+2*m,F=(1<<n)-1;vector<int>a(n),p(n,-1),f(F+1);auto add=[&](int u,int v){a[u]|=1<<v;a[v]|=1<<u;};for(auto[u,v]:core)add(u,v);for(int i=0;i<m;i++){int u=c+2*i,v=u+1;add(u,v);p[u]=v;p[v]=u;for(int j=0;j<c;j++){if(X>>j&1)add(j,u);if(Y>>j&1)add(j,v);}}f[0]=1;P b={0,-1};for(int W=1;W<=F;W++){int B=F^W,flags=0;while(B){int u=__builtin_ctz(B);B&=B-1;int q=a[u]&W;if(q&&!(q&(q-1))){int h=f[W^q];if(h)flags|=(p[u]==__builtin_ctz(q))?2:h;if(flags==3)break;}}f[W]=flags;for(int j=0;j<2;j++)if(flags>>j&1)b[j]=max(b[j],__builtin_popcount(W));}return b;}
int del(int x,int v){return (x&((1<<v)-1))|((x>>(v+1))<<v);}
E deledge(const E&E0,int v){E A;for(auto[a,b]:E0)if(a!=v&&b!=v)A.emplace_back(a-(a>v),b-(b>v));return A;}
E singleton(E A,int D){for(int i=0;i<6;i++)if(D>>i&1)A.emplace_back(i,6);return A;}
int main(){vector<E> cores={{{0,1},{0,5},{1,2},{1,5},{2,3},{2,4},{3,4},{4,5}},{{0,2},{0,3},{0,4},{0,5},{1,2},{1,3},{2,3},{3,4},{4,5}}};for(int k=0;k<2;k++){auto E0=cores[k];int good=0,test=0;for(int X=1;X<64;X++)for(int Y=X+1;Y<64;Y++){test++;auto b=prof(6,E0,X,Y,3);if(b[1]!=7)continue;bool ok=true;for(int v=0;v<6;v++)if(prof(5,deledge(E0,v),del(X,v),del(Y,v),3)[1]>=b[1]){ok=false;break;}if(!ok)continue;auto bx=prof(7,singleton(E0,X),X,Y,3),by=prof(7,singleton(E0,Y),X,Y,3);if(bx[1]-1>=b[1]||by[1]-1>=b[1])continue;cout<<k<<" "<<X<<" "<<Y<<" "<<b[0]<<" "<<b[1]<<" "<<bx[0]<<" "<<bx[1]<<" "<<by[0]<<" "<<by[1]<<"\n";good++;}cerr<<"core "<<k<<" tested "<<test<<" good "<<good<<"\n";}}
