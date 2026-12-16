#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
using P=pair<int,int>;
int main(){for(int type=0;type<2;type++){
 vector<P> B; if(type==0){for(int i=0;i<5;i++)B.push_back({i,0});for(int i=0;i<4;i++)B.push_back({i,1});}else for(int i=0;i<3;i++)for(int j=0;j<3;j++)B.push_back({i,j});
 set<P> D;for(auto a:B)for(auto b:B)D.insert({a.first-b.first,a.second-b.second}); assert(D.size()==25);
 vector<P> L(D.begin(),D.end());uint32_t masks[25]={};for(int i=0;i<25;i++)for(int j=0;j<25;j++)if(!D.count({L[i].first-L[j].first,L[i].second-L[j].second}))masks[i]|=1u<<j;
 long long count=0;int best=1000;uint32_t bestmask=0;
 for(uint32_t s=(1u<<13)-1;s<(1u<<25);){int k=0;uint32_t z=s;while(z){int i=__builtin_ctz(z);z&=z-1;k+=__builtin_popcount(masks[i]&z);}if(k<best){best=k;bestmask=s;}count++;uint32_t u=s&-s,v=s+u;s=v+(((v^s)/u)>>2);}
 cout<<"type "<<type<<" count "<<count<<" minimum "<<best<<" witness";for(int i=0;i<25;i++)if(bestmask>>i&1)cout<<" ("<<L[i].first<<","<<L[i].second<<")";cout<<endl;
 }}
