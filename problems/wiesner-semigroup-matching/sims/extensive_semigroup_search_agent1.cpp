// Seeded heuristic search; exact matching within sampled closures, not exhaustive.
#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <random>
#include <vector>
using namespace std;
using T = array<uint8_t,8>;
struct Space {
 int m,N; vector<T> maps; vector<uint16_t> tab; array<int,8> stride{};
 Space(int m):m(m),N(1){for(int i=0;i<m;i++)stride[i]=N,N*=m-i;maps.resize(N);for(int k=0;k<N;k++)for(int i=0;i<m;i++)maps[k][i]=i+(k/stride[i])%(m-i);if(N<=5040){tab.resize((size_t)N*N);for(int i=0;i<N;i++)for(int j=0;j<N;j++)tab[(size_t)i*N+j]=direct(i,j);}}
 int direct(int i,int j)const{int k=0;for(int u=0;u<m;u++)k+=(maps[i][maps[j][u]]-u)*stride[u];return k;}
 int mul(int i,int j)const{return tab.empty()?direct(i,j):tab[(size_t)i*N+j];}
 vector<int> close(const vector<int>& g,int cap){vector<int> s;vector<uint8_t> in(N);for(int x:g)if(!in[x])s.push_back(x),in[x]=1;for(int i=0;i<(int)s.size();i++){if((int)s.size()>cap)return {};int a=s[i];for(int b:g){int c=mul(a,b);if(!in[c])s.push_back(c),in[c]=1;}}sort(s.begin(),s.end());return s;}
 pair<int,int> score(const vector<int>& s){int n=s.size();vector<int> idx(N,-1),prod(n*n);for(int i=0;i<n;i++)idx[s[i]]=i;vector<vector<int>> count(n,vector<int>(n));for(int i=0;i<n;i++)for(int j=0;j<n;j++){int z=idx[mul(s[i],s[j])];assert(z>=0);prod[i*n+j]=z;count[i][z]++;}int r=0,d=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){int p=prod[i*n+j],q=prod[j*n+i];int M=0,D=0;for(int z=0;z<n;z++){M+=min(count[i][z],count[j][z]);D+=prod[i*n+z]==prod[j*n+z];}if(p==q)M--;else M-=(count[i][p]<=count[j][p])+(count[j][q]<=count[i][q]);r=max(r,M);d=max(d,D);}return {r,d};}
};
int main(int argc,char**argv){int m=argc>1?atoi(argv[1]):6;int rounds=argc>2?atoi(argv[2]):10000;int cap=argc>3?atoi(argv[3]):180;assert(m>=2&&m<=8);mt19937_64 rng(20261203+m);Space sp(m);double best=1;int tested=0;for(int it=0;it<rounds;it++){vector<int> g;int k=2+rng()%8;double p=(0.12+0.12*(rng()%8));for(int j=0;j<k;j++){int a=0;for(int u=0;u<m-1;u++)if((rng()%10000)<p*10000)a+=(1+rng()%(m-u-1))*sp.stride[u];g.push_back(a);}auto s=sp.close(g,cap);int n=s.size();if(n<8)continue;tested++;auto [r,d]=sp.score(s);double ratio=double(r)/(n-1);if(r<(n-1)/2 || ratio<best){best=ratio;cout<<"m="<<m<<" tested="<<tested<<" n="<<n<<" r="<<r<<" d="<<d<<" ratio="<<ratio<<" generators=";for(int x:g)cout<<x<<",";cout<<endl;}if(r<(n-1)/2){cout<<"COUNTEREXAMPLE\n";return 0;}}cout<<"DONE m="<<m<<" tested="<<tested<<" best="<<best<<endl;}
