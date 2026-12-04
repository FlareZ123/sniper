#include <bits/stdc++.h>
using namespace std;
using V=array<int,10>; using M=array<int,16>; constexpr int P=65537,D=10;
vector<V>ps,ns;set<V>normals,saturated;V basis[9];int pivot[9],inv[P];long long nodes=0,leaves=0;
int mod(int64_t x){x%=P;return x<0?x+P:x;}
void dfs(int start,int rank,int prod){++nodes;if(rank==9){++leaves;V w{};int mask=0;for(int i=0;i<9;++i)mask|=1<<pivot[i];int f=__builtin_ctz((~mask)&1023);w[f]=prod;for(int i=8;i>=0;--i){int64_t s=0;for(int j=0;j<D;++j)s+=int64_t(basis[i][j])*w[j];w[pivot[i]]=mod(-s);}int g=0;for(auto& x:w){if(x>P/2)x-=P;g=gcd(g,abs(x));assert(abs(x)<=512);}for(auto& x:w)x/=g;for(int x:w)if(x){if(x<0)for(auto&y:w)y=-y;break;}normals.insert(w);if(g==1)saturated.insert(w);return;}
for(int i=start;i<=int(ps.size())-(9-rank);++i){V x=ps[i];for(int k=0;k<rank;++k){int a=x[pivot[k]];if(a)for(int j=0;j<D;++j)x[j]=mod(x[j]-int64_t(a)*basis[k][j]);}int j=0;while(j<D&&!x[j])++j;if(j==D)continue;int val=x[j];pivot[rank]=j;for(int a=0;a<D;++a)basis[rank][a]=mod(int64_t(x[a])*inv[val]);dfs(i+1,rank+1,mod(int64_t(prod)*val));}}
int dot(V a,V b){return inner_product(a.begin(),a.end(),b.begin(),0);}
M unpack(V v){M m{};for(int i=0;i<3;i++)for(int j=0;j<3;j++)m[i*4+j]=v[3*i+j];for(int i=0;i<3;i++){m[i*4+3]=m[12+i]=v[9];for(int j=0;j<3;j++){m[i*4+3]-=m[i*4+j];m[12+i]-=m[j*4+i];}}m[15]=v[9]-m[12]-m[13]-m[14];return m;}
V pack(M m){V v{};for(int i=0;i<3;i++)for(int j=0;j<3;j++)v[3*i+j]=m[4*i+j];v[9]=accumulate(m.begin(),m.begin()+4,0);return v;}
void init(){inv[1]=1;for(int i=2;i<P;i++)inv[i]=P-int(int64_t(P/i)*inv[P%i]%P);array<int,4>p{0,1,2,3};do{V v{};for(int i=0;i<3;++i)if(p[i]<3)v[3*i+p[i]]=1;v[9]=1;ps.push_back(v);}while(next_permutation(p.begin(),p.end()));dfs(0,0,1);assert(nodes==1494234&&leaves==854144&&normals.size()==7813);assert(saturated==normals);ns.assign(normals.begin(),normals.end());}
