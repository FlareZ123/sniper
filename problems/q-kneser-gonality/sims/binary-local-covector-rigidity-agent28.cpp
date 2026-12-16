// Exact dimension-four covector rigidity census. C++20, no dependencies.
// Compile: g++ -O3 -std=c++20 binary-local-covector-rigidity-agent28.cpp -o check
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <map>
#include <algorithm>
using namespace std;
using Mask=uint16_t;
int main(){
 constexpr int A=16;
 array<Mask,A> lin{};
 for(int f=0;f<A;f++) for(int w=0;w<A;w++)
   if(popcount(unsigned(f&w))&1) lin[f]|=Mask(1u<<w);
 array<vector<Mask>,4> opt;
 for(int i=0;i<4;i++){
   int u=1<<i;
   for(int f=1;f<A;f++){
     if(!(f&u)) opt[i].push_back(lin[f]);
     else for(int v=1;v<A;v++)
       if(!(popcount(unsigned(f&v))&1))
         opt[i].push_back(lin[f]^Mask(1u<<u)^Mask(1u<<v));
   }
   sort(opt[i].begin(),opt[i].end());
   opt[i].erase(unique(opt[i].begin(),opt[i].end()),opt[i].end());
   assert(opt[i].size()==63);
 }
 // Normalize a basis of admissible directions, then join exactly on
 // ell(w)(w)=0, computed as XOR of the four coordinate contributions.
 map<Mask,vector<Mask>> bylast;
 for(auto g:opt[3]) bylast[g&lin[8]].push_back(g);
 uint64_t orth=0,perm=0,passes=0,linear=0;
 map<pair<int,int>,uint64_t> passhist;
 for(auto a:opt[0])for(auto b:opt[1])for(auto c:opt[2]){
  Mask need=(a&lin[1])^(b&lin[2])^(c&lin[4]);
  auto it=bylast.find(need);
  if(it==bylast.end())continue;
  for(auto e:it->second){
   orth++;
   array<Mask,4> gs={a,b,c,e};
   unsigned used=0;bool ok=true;
   for(int w=0;w<A;w++){
    int v=0;for(int i=0;i<4;i++) v|=((gs[i]>>w)&1)<<i;
    assert((popcount(unsigned(v&w))&1)==0);
    if(used&(1u<<v)){ok=false;break;}
    used|=1u<<v;
   }
   if(!ok)continue;
   perm++;
   array<Mask,A> g{};int t=0,id=0,nlin=0;
   for(int u=1;u<A;u++){
    g[u]=g[u&(u-1)]^gs[countr_zero(unsigned(u))];
    bool found=false;
    for(int f=1;f<A;f++){
      Mask err=g[u]^lin[f];
      int fu=popcount(unsigned(f&u))&1;
      if(!err&&!fu){nlin++;found=true;break;}
      if(fu && (err&(1u<<u)) && popcount(unsigned(err))==2){
        id++;found=true;break;
      }
    }
    if(found)t++;
   }
   // Necessity from the exact aggregate 0/w incidence count.
   if(id<15-t)continue;
   passes++;passhist[{t,id}]++;
   if(nlin==15)linear++;
  }
 }
 cout<<"orthogonal tuples "<<orth<<", permutations "<<perm
     <<", passed incidence "<<passes<<", linear "<<linear
     <<", nonlinear "<<passes-linear<<"\n";
 for(auto [p,n]:passhist)
   cout<<"t="<<p.first<<" id="<<p.second<<" count="<<n<<"\n";
 assert(orth==9001 && perm==52 && passes==28 && linear==28);
 cout<<"PASS\n";
}
