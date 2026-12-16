#include <array>
#include <cassert>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
constexpr int M=5;
int main(){
 vector<bool> seen(1u<<(M*(M-1)));
 vector<array<int,M>> perms; array<int,M> p{0,1,2,3,4}; do{perms.push_back(p);}while(next_permutation(p.begin(),p.end()));
 unsigned long long all=0, cls=0, reject=0, good=0;
 for(unsigned k=0;k<seen.size();k++){
  array<unsigned,M> row{}; bool nz=true; int pos=0;
  for(int i=0;i<M;i++){for(int j=0;j<M;j++)if(i!=j){if(k>>pos&1)row[i]|=1u<<j;pos++;} if(!row[i])nz=false;}
  if(!nz)continue; all++; if(seen[k])continue; cls++;
  for(auto &p:perms){unsigned h=0; int b=0;for(int i=0;i<M;i++)for(int j=0;j<M;j++)if(i!=j){if(row[p[i]]>>p[j]&1)h|=1u<<b;b++;}seen[h]=true;}
  bool bad=false;for(int i=0;i<M;i++)for(int j=0;j<M;j++)if(i!=j&&(row[j]>>i&1)&&((row[i]&row[j])==row[i]))bad=true;
  if(bad){reject++;continue;}good++;cout<<k<<'\n';
 }
 assert(all==759375 && cls==6874 && reject==5487 && good==1387);
 cerr<<"all="<<all<<" classes="<<cls<<" row inclusion rejected="<<reject<<" survivors="<<good<<'\n';
}
