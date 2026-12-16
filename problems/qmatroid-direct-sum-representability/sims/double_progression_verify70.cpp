// Independent literal binary-polynomial verifier for the double-progression exclusion.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
constexpr int Q=2048, P=2053;
uint16_t prod[Q][Q], inv[Q];
int pmul(int a,int b){int z=0;for(int i=0;i<11;i++){if(b&(1<<i))z^=a;a<<=1;if(a&Q)a^=P;}return z;}
void initialize(){for(int a=0;a<Q;a++)for(int b=0;b<Q;b++){prod[a][b]=pmul(a,b);if(prod[a][b]==1){assert(!inv[a]);inv[a]=b;}}for(int a=1;a<Q;a++)assert(inv[a]);}
vector<int> orbit(int r,bool frob){vector<int>v;int x=r;for(int i=0;i<(frob?11:1);i++){int y=x^1;v.insert(v.end(),{x,y,inv[x],inv[y],inv[x]^1,inv[y]^1});x=prod[x][x];}return v;}
vector<int> representatives(bool f){bool seen[Q]={};vector<int>v;for(int a=2;a<Q;a++)if(!seen[a]){v.push_back(a);auto o=orbit(a,f);for(int x:o){assert(x>1&&!seen[x]);seen[x]=true;}}assert(v.size()==(f?31:341));return v;}
int rank10(array<int,10> d){int k=0;for(int i=0;i<11;i++){int j=k;while(j<10&&!(d[j]&(1<<i)))j++;if(j==10)continue;swap(d[k],d[j]);for(j=k+1;j<10;j++)if(d[j]&(1<<i))d[j]^=d[k];k++;}return k;}
using V=pair<int,int>;
int det(V a,V b){return prod[a.first][b.second]^prod[a.second][b.first];}
int main(){initialize();auto aa=representatives(true),rr=representatives(false);uint64_t cases=0,pairs=0,survivors=0;for(int a:aa){for(int b=2;b<Q;b++)if(b!=a){array<V,6>g;int x=1,y=1;for(int j=0;j<6;j++){g[j]={x,y};x=prod[x][a];y=prod[y][b];}array<V,64>all{};for(int u=1;u<64;u++){int i=__builtin_ctz(u);all[u]={all[u&(u-1)].first^g[i].first,all[u&(u-1)].second^g[i].second};}auto active=rr;for(int u=1;u<64&&!active.empty();u++){array<int,10>d{};int k=0;for(int j=0;j<6;j++)if(j!=__builtin_ctz(u))d[k++]=det(all[u],g[j]);vector<int>next;for(int r:active){for(int i=0;i<5;i++)d[i+5]=prod[r][d[i]];if(rank10(d)==10)next.push_back(r);}active.swap(next);}for(int r:active){cerr<<"SURVIVOR "<<a<<" "<<b<<" "<<r<<"\n";survivors++;}cases++;pairs+=rr.size();}cout<<"a="<<a<<" cases="<<cases<<" candidate triples="<<pairs<<" survivors="<<survivors<<"\n";}assert(cases==63395&&pairs==21617695&&survivors==0);cout<<"PASS\n";}
