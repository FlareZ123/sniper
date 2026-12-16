#include <array>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
int main(){
 vector<pair<int,int>> E={{0,1},{0,3},{0,4},{0,5},{1,2},{1,5},{2,3},{2,5},{3,4},{3,5},{5,6}};
 for(int kind=0;kind<2;kind++){
  array<vector<int>,14> N;
  for(int v=0;v<14;v++)N[v].push_back(v);
  for(auto [u,v]:E){bool neg=(u==1&&v==5)||(u==2&&v==3)||(u==2&&v==5)||(kind&&(u==3&&v==4||u==3&&v==5));
   for(int a=0;a<2;a++){int x=u+7*a,y=v+7*(a^neg);N[x].push_back(y);N[y].push_back(x);}
  }
  int limit=1;for(int v=0;v<14;v++)limit*=3;
  map<int,int> count;array<int,14> f{};
  for(int z=0;z<limit;z++){int a=z,w=0;for(int v=0;v<14;v++){f[v]=a%3-1;a/=3;w+=f[v];}
   bool ok=true;for(int v=0;v<14;v++){int sum=0;for(int u:N[v])sum+=f[u];if(sum){ok=false;break;}}
   if(ok)count[w]++;
  }
  cout<<(kind?"G0":"G+")<<" examined "<<limit<<" functions;";for(auto [w,c]:count)cout<<" weight "<<w<<": "<<c;cout<<"\n";
 }
}
