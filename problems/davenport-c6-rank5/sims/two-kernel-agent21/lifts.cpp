#include <array>
#include <vector>
#include <iostream>
#include <cassert>
#include <algorithm>
using namespace std;
int A[243][243],ng[243];
int main(){for(int a=0;a<243;a++)for(int b=0;b<243;b++){int s=0;for(int p=1;p<243;p*=3)s+=p*((a/p+b/p)%3);A[a][b]=s;if(!s)ng[a]=b;}
 array<int,7> q; int i,j,k,nz,nd,cls=0,passed=0;long long all=0,distinct=0,aff=0;while(cin>>q[0]){for(int a=1;a<7;a++)cin>>q[a];cin>>i>>j>>k>>nz>>nd;cls++;int s[128]={},id[4],n=0;vector<int>Z;for(int m=1;m<128;m++){s[m]=A[s[m&(m-1)]][q[__builtin_ctz(m)]];if(s[m]==0)Z.push_back(m);}assert((int)Z.size()==nz);for(int a=0;a<7;a++)if(a!=i&&a!=j&&a!=k)id[n++]=a;assert(n==4);int nc=0;for(int x=0;x<6561;x++){int r[7]={},y=x;for(int a=0;a<4;a++){r[id[a]]=y%9;y/=9;}bool ok=true;for(int m:Z){int z=0;for(int l=m;l;l&=l-1)z=A[z][r[__builtin_ctz(l)]];if(z%3!=1&&z/3!=1){ok=false;break;}}if(!ok)continue;all++;int e[9]={1,3};for(int a=0;a<7;a++)e[a+2]=9*q[a]+r[a];for(int a=0;a<9;a++)for(int b=0;b<a;b++)if(e[a]==e[b])ok=false;if(!ok)continue;distinct++;int f[243]={};f[0]=1;for(int a:e){int v[243];for(int z=0;z<243;z++)v[z]=(f[z]+3-f[A[z][ng[a]]])%3;copy(v,v+243,f);}for(int z=0;z<243;z++)if(f[z]!=(1+z/9%3)%3){ok=false;break;}if(!ok)continue;aff++;nc++;cout<<cls;for(int z:r)cout<<' '<<z;cout<<'\n';}if(nc){passed++;cerr<<"class "<<cls<<" nz "<<nz<<" nd "<<nd<<" lifts "<<nc<<'\n';}}
 assert(cls==351&&passed==78&&all==273253&&distinct==190114&&aff==1790);
 cerr<<"TOTAL classes "<<cls<<" passed "<<passed<<" cross "<<all<<" distinct "<<distinct<<" affine "<<aff<<'\n';}
