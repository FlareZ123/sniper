#include <cassert>
#include <iostream>
#include <vector>
using namespace std;
int main(){vector<pair<int,int>> E;for(int u=0;u<7;u++)for(int v=u+1;v<7;v++)E.emplace_back(u,v);int tested=0,best=0;for(unsigned mask=0;mask<(1u<<21);mask++){if(__builtin_popcount(mask)!=11)continue;int I[7]={},A[7]={};for(int i=0;i<21;i++)if(mask>>i&1){auto [u,v]=E[i];I[u]|=1<<v;I[v]|=1<<u;}bool ok=true;for(int u=0;u<7;u++)if(__builtin_popcount(I[u])<3)ok=false;if(!ok)continue;tested++;int count=0;bool ch=true;while(ch){ch=false;for(auto[u,v]:E)if(!((I[u]|A[u])>>v&1)){int ii=__builtin_popcount(I[u]&I[v]),ia=__builtin_popcount((I[u]&A[v])|(A[u]&I[v]));if((A[u]&A[v])||ii>=3||ia>=4||(ia>=2&&ii>=1)){A[u]|=1<<v;A[v]|=1<<u;count++;ch=true;}}}best=max(best,count);assert(count<10);}cout<<"tested="<<tested<<" max optimistic additions="<<best<<" / 10\n";}
