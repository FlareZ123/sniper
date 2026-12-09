#include <array>
#include <vector>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <cassert>
#include <cstdlib>
using namespace std;
// State 8*a0+4*a1+2*d0+d1, leaf state = label*4.
int op[16][16];
int Q(int a,int b){int a0=a>>3,a1=(a>>2)&1,x0=(a>>1)&1,x1=a&1,b0=b>>3,b1=(b>>2)&1,y0=(b>>1)&1,y1=b&1;int q0=a0^a1^b0,q1=a1^b0^b1^1;int d0=(a1^b0)?x0^y1:1^x1^y0;int d1=x0^y0;return 8*q0+4*q1+2*d0+d1;}
struct Node{int k,i,j;};
vector<vector<Node>> T(1);vector<map<array<int,3>,int>> Id(1);
vector<vector<pair<int,int>>> E(1);
void gen(int n){T.resize(n+1);Id.resize(n+1);E.resize(n+1);T[1].push_back({0,0,0});for(int k=2;k<=n;k++){for(int i=1;i<k;i++)for(int x=0;x<(int)T[i].size();x++)for(int y=0;y<(int)T[k-i].size();y++){Id[k][{i,x,y}]=(int)T[k].size();T[k].push_back({i,x,y});}for(int x=0;x<(int)T[k].size();x++){auto t=T[k][x];int i=t.k,j=k-i;for(auto e:E[i])if(e.first==t.i)E[k].push_back({x,Id[k].at({i,e.second,t.j})});for(auto e:E[j])if(e.first==t.j)E[k].push_back({x,Id[k].at({i,t.i,e.second})});if(i>=2){auto a=T[i][t.i];int b=Id[k-a.k].at({i-a.k,a.j,t.j});int y=Id[k].at({a.k,a.i,b});E[k].push_back({x,y});}}
assert(E[k].size()==T[k].size()*(k-2)/2);set<pair<int,int>> unique;for(auto [a,b]:E[k])assert(unique.emplace(min(a,b),max(a,b)).second);
}}
// each word w of length k encoded base 4, lowest digit leftmost.
vector<vector<uint8_t>> values;
bool clique8(const array<uint16_t,16>& adj){for(int m=0;m<16;m++){int v[8];for(int i=0;i<4;i++){int j=(m>>i)&1;v[2*i]=4*i+j;v[2*i+1]=4*i+(3-j);}bool ok=true;for(int i=0;i<8&&ok;i++)for(int j=0;j<i;j++)if(!(adj[v[i]]&(1u<<v[j]))){ok=false;break;}if(ok)return true;}return false;}
int main(int argc,char**argv){int n=argc>1?atoi(argv[1]):8;assert(n>=2&&n<=9);for(int a=0;a<16;a++)for(int b=0;b<16;b++)op[a][b]=Q(a,b);gen(n);values.resize(n+1);values[1]={0,4,8,12};for(int k=2;k<=n;k++){uint32_t count=1u<<(2*k);int z=T[k].size();values[k].resize((size_t)count*z);int bad=0;uint32_t first=0;for(uint32_t w=0;w<count;w++){auto *r=&values[k][(size_t)w*z];for(int h=0;h<z;h++){auto t=T[k][h];int i=t.k,j=k-i;int a=w&((1u<<(2*i))-1),b=w>>(2*i);r[h]=op[values[i][(size_t)a*T[i].size()+t.i]][values[j][(size_t)b*T[j].size()+t.j]];}array<uint16_t,16> adj{};for(auto e:E[k]){int a=r[e.first],b=r[e.second];assert(a!=b);assert((a>>2)!=(b>>2)||(a^b)==3);adj[a]|=1u<<b;adj[b]|=1u<<a;}
if(k==7&&w==65){int color[16]={1,2,1,4,0,0,3,5,3,5,4,4,3,2,5,5};for(auto e:E[k])assert(color[r[e.first]]!=color[r[e.second]]);}
if(!clique8(adj)){if(bad==0)first=w;bad++;}}
cout<<"leaves="<<k<<" words="<<count<<" trees="<<z<<" edges="<<E[k].size()<<" no8clique="<<bad<<" first="<<first<<endl;
if(k==7)assert(bad==3840);
if(k==8)assert(bad==0);
if(!bad)break;}
return 0;}
