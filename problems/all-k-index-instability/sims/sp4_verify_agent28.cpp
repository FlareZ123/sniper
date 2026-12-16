// Independent direct verifier for PSp4(3): canonical matrices, direct products,
// exhaustive maximality tests, and an extendible cyclic order-six seed.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;using V=array<int,4>;using K=uint32_t;
const int Q=81,L=43046721;
V unpack(int a){V v;for(int&i:v){i=a%3;a/=3;}return v;}
int code(V v){return v[0]+3*v[1]+9*v[2]+27*v[3];}
int neg(int a){V v=unpack(a);for(int&i:v)i=(3-i)%3;return code(v);}
int pairform(V a,V b){return (a[0]*b[1]+a[2]*b[3]+18-a[1]*b[0]-a[3]*b[2])%3;}
struct G{vector<array<int,4>> g;vector<int> ids;vector<array<uint8_t,Q>> maps;
 G():ids(L,-1){vector<V> v;vector<int> ne;for(int i=0;i<Q;++i){v.push_back(unpack(i));ne.push_back(neg(i));}int f[Q][Q];for(int i=0;i<Q;++i)for(int j=0;j<Q;++j)f[i][j]=pairform(v[i],v[j]);
 for(int d=1;d<Q;++d)for(int c=1;c<Q;++c)if(f[c][d]==1)for(int b=1;b<Q;++b)if(!f[b][c]&&!f[b][d])for(int a=1;a<Q;++a)if(a<ne[a]&&f[a][b]==1&&!f[a][c]&&!f[a][d]){ids[a+Q*(b+Q*(c+Q*d))]=g.size();g.push_back({a,b,c,d});}
 assert(g.size()==25920);maps.resize(g.size());for(int j=0;j<(int)g.size();++j){auto a=g[j];for(int x=0;x<Q;++x){V u{};for(int i=0;i<4;++i){auto w=v[a[i]];for(int z=0;z<4;++z)u[z]=(u[z]+w[z]*v[x][i])%3;}maps[j][x]=code(u);}}
 }
 int find(V a)const{if(a[0]>neg(a[0]))for(int&i:a)i=neg(i);int z=ids[a[0]+Q*(a[1]+Q*(a[2]+Q*a[3]))];assert(z>=0);return z;}
 int mul(int a,int b)const{assert(a>=0&&a<(int)g.size()&&b>=0&&b<(int)g.size());V c=g[b];for(int&i:c)i=maps[a][i];return find(c);}
 void check(const vector<int>&a,const vector<int>&b,bool maximal=true)const{vector<uint8_t>hit(g.size());for(int x:a)for(int y:b){int z=mul(x,y);assert(!hit[z]);hit[z]=1;}if(maximal)for(int y=0;y<(int)g.size();++y){bool yes=false;for(int x:a)if(hit[mul(x,y)]){yes=true;break;}assert(yes);}}
};
vector<int> readvec(){int n;cin>>n;assert(cin&&n>0);vector<int>v(n);for(int&i:v)cin>>i;assert(cin);return v;}
int main(){G g;int e=g.find({1,3,9,27}),h=g.find({3,8,18,54}); // columns (0,1,0,0),(-1,-1,0,0),(0,0,-1,0),(0,0,0,-1)
 vector<int> H={e};for(int i=1;i<6;++i)H.push_back(g.mul(H.back(),h));assert(set<int>(H.begin(),H.end()).size()==6&&g.mul(H.back(),h)==e);
 for(int k=2;k<=600;++k){int K,trial;cin>>K>>trial;assert(cin&&K==k&&trial>=0&&trial<1000);auto a=readvec(),b=readvec(),c=readvec();assert(a.size()==size_t(k)&&b.size()!=c.size());g.check(a,b);g.check(a,c);if(k==600){assert(b==vector<int>({e,H[3]})&&c.size()>=3);g.check(a,{e,H[2],H[4]},false);map<int,vector<int>> blocks;for(int x:a){int m=g.g.size();for(int y:H)m=min(m,g.mul(x,y));blocks[m].push_back(x);}for(auto&kv:blocks){auto &v=kv.second;assert(v.size()==2&&(g.mul(v[0],h)==v[1]||g.mul(v[1],h)==v[0]));}}}
 string extra;assert(!(cin>>extra));cout<<"INDEPENDENT PASS 599 sizes including extendible k=600 bridge\n";}
