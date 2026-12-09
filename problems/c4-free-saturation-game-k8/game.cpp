#include <iostream>
#include <vector>
#include <array>
#include <cstdint>
#include <cassert>
using namespace std;
constexpr unsigned N=8,M=N*(N-1)/2;
vector<uint8_t> memo(1u<<M,255);
unsigned adj[N],u[M],v[M];
uint64_t countByEdges[M+1]={};uint64_t byNimber[M+1]={};
unsigned sg(unsigned s){auto &r=memo[s];if(r!=255)return r;unsigned seen=0;unsigned reach2[N]={};for(unsigned x=0;x<N;x++){unsigned nb=adj[x];while(nb){unsigned i=__builtin_ctz(nb);nb&=nb-1;reach2[x]|=adj[i];}}for(unsigned e=0;e<M;e++)if(!(s>>e&1)){unsigned x=u[e],y=v[e];if(reach2[x]&adj[y])continue;adj[x]^=1u<<y;adj[y]^=1u<<x;unsigned g=sg(s|(1u<<e));adj[x]^=1u<<y;adj[y]^=1u<<x;seen|=1u<<g;}r=__builtin_ctz(~seen);countByEdges[__builtin_popcount(s)]++;byNimber[r]++;return r;}
int main(){unsigned i=0;for(unsigned x=0;x<N;x++)for(unsigned y=x+1;y<N;y++){u[i]=x;v[i++]=y;}unsigned g=sg(0);cout<<"initial nimber "<<g<<"\n";assert(g==1);uint64_t total=0;for(unsigned j=0;j<=M;j++)if(countByEdges[j]){cout<<"edges "<<j<<" "<<countByEdges[j]<<"\n";total+=countByEdges[j];}cout<<"total "<<total<<"\n";assert(total==4599908);for(unsigned j=0;j<=M;j++)if(byNimber[j])cout<<"nimber "<<j<<" "<<byNimber[j]<<"\n";}
