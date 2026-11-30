#include <array>
#include <cassert>
#include <algorithm>
#include <vector>
#include <set>
#include <map>
#include <iostream>
#include <numeric>
#include <cstdint>
using namespace std;
constexpr int P=65537,D=10;
using V=array<int,D>;
constexpr V witness{48,-44,50,-33,41,-48,-33,41,-48,4};
vector<V>ps;set<V>normals;map<V,set<int>>indices;V basis[9];int pivot[9];int inv[P];uint64_t nodes=0,leaves=0;
int mod(int64_t x){x%=P;return x<0?x+P:x;}
void dfs(int start,int rank,int prod){++nodes;if(rank==9){++leaves;V w{};int mask=0;for(int i=0;i<9;++i)mask|=1<<pivot[i];int free=__builtin_ctz((~mask)&1023);w[free]=prod;for(int i=8;i>=0;--i){int64_t s=0;for(int j=0;j<D;++j)s+=int64_t(basis[i][j])*w[j];w[pivot[i]]=mod(-s);}int g=0;for(auto& x:w){if(x>P/2)x-=P;g=gcd(g,abs(x));assert(abs(x)<=512);}assert(g>0);for(auto& x:w)x/=g;for(int x:w)if(x){if(x<0)for(auto& y:w)y=-y;break;}assert(inner_product(w.begin(),w.end(),witness.begin(),0)!=0);normals.insert(w);indices[w].insert(g);return;}
for(int i=start;i<=int(ps.size())-(9-rank);++i){V x=ps[i];for(int k=0;k<rank;++k){int a=x[pivot[k]];if(a)for(int j=0;j<D;++j)x[j]=mod(x[j]-int64_t(a)*basis[k][j]);}int j=0;while(j<D&&!x[j])++j;if(j==D)continue;int val=x[j];pivot[rank]=j;for(int a=0;a<D;++a)basis[rank][a]=mod(int64_t(x[a])*inv[val]);dfs(i+1,rank+1,mod(int64_t(prod)*val));}
}
int main(){for(int i=2;i*i<=P;++i)assert(P%i);inv[1]=1;for(int i=2;i<P;++i)inv[i]=P-int(int64_t(P/i)*inv[P%i]%P);array<int,4>p{0,1,2,3};do{V v{};for(int i=0;i<3;++i)if(p[i]<3)v[3*i+p[i]]=1;v[9]=1;ps.push_back(v);}while(next_permutation(p.begin(),p.end()));dfs(0,0,1);cerr<<"nodes "<<nodes<<" independent9 "<<leaves<<" hyperplanes "<<normals.size()<<endl;assert(nodes==1494234 && leaves==854144 && normals.size()==7813);int mx=0;for(auto w:normals){assert(*indices[w].begin()==1);for(int x:w)mx=max(mx,abs(x));}assert(mx==4);
array<int,10> inds{0,1,2,3,4,6,8,9,12,18};array<int,10> coef{-15,56,-3,-34,44,-33,-33,22,50,-50};V v{};for(int i=0;i<10;++i)for(int j=0;j<10;++j)v[j]+=coef[i]*ps[inds[i]][j];assert(v==witness);
V bs[10];for(int i=0;i<10;++i)bs[i]=ps[inds[i]];int det=1;for(int j=0;j<10;++j){int k=j;while(k<10&&!bs[k][j])++k;assert(k<10);if(k!=j){swap(bs[k],bs[j]);det=mod(-det);}int a=bs[j][j];det=mod(int64_t(det)*a);for(int i=j+1;i<10;++i){int b=mod(int64_t(bs[i][j])*inv[a]);for(int l=j;l<10;++l)bs[i][l]=mod(bs[i][l]-int64_t(b)*bs[j][l]);}}assert(det==1);
cerr<<"all hyperplanes saturated; witness verified\n";
}
