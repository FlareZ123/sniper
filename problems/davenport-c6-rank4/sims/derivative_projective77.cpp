#include <array>
#include <vector>
#include <map>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <fstream>
#include <cassert>
using namespace std;
using R=array<int,4>; using V=array<int,2>; using Q=array<int,4>;
const V rep[7]={{0,0},{1,0},{1,1},{1,2},{1,3},{1,4},{0,1}};
const Q forms[4]={{0,0,1,0},{0,1,0,1},{0,1,0,2},{1,0,1,1}};
vector<vector<array<int,3>>> cls;
int T[7][7][7],cap[7];
int polar(Q f,V a,V b,V c){return (f[0]*a[0]*b[0]*c[0]+2*f[1]*(a[0]*b[0]*c[1]+a[0]*b[1]*c[0]+a[1]*b[0]*c[0])+2*f[2]*(a[0]*b[1]*c[1]+a[1]*b[0]*c[1]+a[1]*b[1]*c[0])+f[3]*a[1]*b[1]*c[1])%5;}
void setup(){map<int,vector<array<int,3>>> C;int W[16]{};for(int w=0;w<16;w++)for(int i=0;i<12;i++)W[w]|=(__builtin_popcount(w&(i+4))&1)<<i;
for(int i=0;i<12;i++)for(int j=i+1;j<12;j++)for(int k=j+1;k<12;k++){int m=(1<<i)|(1<<j)|(1<<k),key=m;for(int w:W)key=min(key,m^w);C[key].push_back({i,j,k});}for(auto&c:C)cls.push_back(c.second);assert(cls.size()==116);}
bool rowok(R a){for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int k=j+1;k<4;k++)if(T[a[i]][a[j]][a[k]])return false;return true;}
bool transmin(R a){for(int t=1;t<4;t++){R b;for(int i=0;i<4;i++)b[i]=a[i^t];if(b<a)return false;}return true;}
bool allclasses(const array<int,12>&u){for(auto&cl:cls){if(cl.size()==1)continue;int n=0;for(auto tr:cl)n+=T[u[tr[0]]][u[tr[1]]][u[tr[2]]]!=0;if(n==1)return false;}return true;}
bool weight(const array<int,12>&u){int w[7]{};for(int i=0;i<12;i++)w[u[i]]+=min(3,cap[u[i]]+(i==0));for(int z=0;z<=min(6,w[0]);z++){int s=z;for(int i=1;i<7;i++)s+=min(w[i],9-z);if(s>=13)return true;}return false;}
int main(int argc,char**argv){setup();for(int f=0;f<4;f++){
 for(int a=0;a<7;a++)for(int b=0;b<7;b++)for(int c=0;c<7;c++)T[a][b][c]=polar(forms[f],rep[a],rep[b],rep[c]);
 for(int a=0;a<7;a++){cap[a]=3;if(T[a][a][1]||T[a][a][6])cap[a]=2;if(T[a][a][a])cap[a]=1;}
 vector<R> rows,As,Bs;for(int a=0;a<7;a++)for(int b=0;b<7;b++)for(int c=0;c<7;c++)for(int d=0;d<7;d++){R r{a,b,c,d};if(!rowok(r))continue;rows.push_back(r);if(a&&b<=c&&c<=d)As.push_back(r);if(transmin(r))Bs.push_back(r);}
 uint64_t n=0,p=0,w=0;uint64_t support[13]{};uint64_t good[13]{};map<array<int,7>,long long> profiles;
 for(R a:As)for(R b:Bs){int dom[4];for(int k=0;k<4;k++){int m=0;for(int c=0;c<7;c++){bool ok=true;for(int i=0;i<4;i++)if(T[a[i]][b[i^k]][c])ok=false;if(ok)m|=1<<c;}dom[k]=m;}
  for(R c:rows){if(c<b)continue;bool ok=true;for(int k=0;k<4;k++)if(!(dom[k]>>c[k]&1)){ok=false;break;}if(!ok)continue;array<int,12>u;copy(a.begin(),a.end(),u.begin());copy(b.begin(),b.end(),u.begin()+4);copy(c.begin(),c.end(),u.begin()+8);int mask=0;for(int x:u)if(x)mask|=1<<x;if(__builtin_popcount(mask)<2)continue;n++;if(!allclasses(u))continue;p++;int s=0;for(int x:u)s+=x!=0;support[s]++;if(!weight(u))continue;w++;good[s]++;array<int,7>cnt{};for(int x:u)cnt[x]++;profiles[cnt]++;if(argc>1){cout<<f<<' ';for(int x:u)cout<<x;cout<<'\n';}
  }
 }
 cerr<<"form "<<f<<" rows "<<rows.size()<<" A "<<As.size()<<" B "<<Bs.size()<<" good-cross "<<n<<" all-classes "<<p<<" capacity "<<w<<"\nsupport ";for(int i=0;i<=12;i++)if(support[i])cerr<<i<<":"<<support[i]<<" ";cerr<<"\ncapacity support ";for(int i=0;i<=12;i++)if(good[i])cerr<<i<<":"<<good[i]<<" ";cerr<<"\nprofiles "<<profiles.size()<<"\n";
}}
