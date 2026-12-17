#define main parity36_main
#include "parity_couple36.cpp"
#undef main
#include <climits>
#include <random>
#include "density27.hpp"
vector<vector<U>> fibres;
int main(int argc,char**argv){int r=argc>1?atoi(argv[1]):5;prepare(r);fibres.resize(NS);for(U a=(1u<<K)-1;a<=ALL;a=nextm(a))fibres[floorid[rankm(a)]].push_back(a);mt19937 rng(2700426);int n=0,nontrivial=0;for(int z=0;z<5000;z++){U e=outs[rng()%outs.size()].e;int a=rng()%NS,b=rng()%NS;if(z%2){U c=ALL^e;c^=1u<<(31-__builtin_clz(c));U p=_pdep_u32(splits[rng()%splits.size()],c),q=c^p;a=(rng()%2?floorid:ceilid)[rankm(p)];b=(rng()%2?floorid:ceilid)[rankm(q)];}
 auto blocks=hd27::conditional(e,a,b);int wa=weight[a],wb=weight[b];assert((int)fibres[a].size()==wa&&(int)fibres[b].size()==wb);vector<pair<int,int>> prices={{1,1},{1,2},{2,1},{int(rng()%5+1),int(rng()%5+1)}};for(auto [p,q]:blocks)prices.push_back({q*wa,p*wb});
 for(auto [u,v]:prices){int sc=u*wb,tc=v*wa,g=gcd(sc,tc);sc/=g;tc/=g;int s=wa+wb,t=s+1;hd27::Flow f(t+1);for(int i=0;i<wa;i++)f.add(s,i,sc);for(int j=0;j<wb;j++)f.add(wa+j,t,tc);for(int i=0;i<wa;i++)for(int j=0;j<wb;j++)if(mv(e,fibres[a][i],fibres[b][j]))f.add(i,wa+j,wa*sc+wb*tc+1);int exact=f.maxflow(s,t),prod=0;for(auto [p,q]:blocks)prod+=min(sc*p,tc*q);assert(exact==prod);if(u==1&&v==1&&exact>0&&exact<wa*sc)nontrivial++;n++;}
 }cout<<"Exact parity density: "<<n<<" independently enumerated scaled literal-flow comparisons, "<<nontrivial<<" partial at unit scales\n";}
