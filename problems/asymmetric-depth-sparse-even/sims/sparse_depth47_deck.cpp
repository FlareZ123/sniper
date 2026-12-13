#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <unordered_map>
#include <vector>
using U=uint64_t;
U mix(U x) { x ^= x>>30; x*=UINT64_C(0xbf58476d1ce4e5b9); x ^= x>>27; x*=UINT64_C(0x94d049bb133111eb); x ^= x>>31; return x; }
int main(int argc,char**argv){
 int n,d,iters;std::cin>>n;d=std::stoi(argv[1]);iters=std::stoi(argv[2]);assert(n<=63);U all=(U(1)<<n)-1;
 std::vector<U> adj(n);std::vector<std::vector<int>> nbr(n);for(int i=0;i<n;++i){std::cin>>adj[i];for(int j=0;j<n;++j)if(adj[i]>>j&1)nbr[i].push_back(j);}
 std::unordered_map<U,U> seen;U bad=0,amb=0,total=0;U del=(U(1)<<d)-1;
 for(;del<=all;){U keep=all^del;std::array<U,64>a{},b{};for(int v=0;v<n;++v)if(keep>>v&1)a[v]=1;
 for(int t=0;t<iters;++t){for(int v=0;v<n;++v)if(keep>>v&1){U s=0;for(int w:nbr[v])if(keep>>w&1)s+=mix(a[w]);b[v]=mix(a[v]+UINT64_C(0x9e3779b97f4a7c15)*s);}a=b;}
 U h=0;std::vector<U> vals;for(int v=0;v<n;++v)if(keep>>v&1){h+=mix(a[v]);vals.push_back(a[v]);}std::sort(vals.begin(),vals.end());if(std::adjacent_find(vals.begin(),vals.end())!=vals.end()){if(!amb)std::cerr<<"first ambiguous "<<del<<"\n";++amb;}auto [i,ok]=seen.emplace(h,del);if(!ok){if(!bad)std::cerr<<"first collision "<<del<<" "<<i->second<<"\n";++bad;}++total;
 U x=del&-del,y=del+x;if(!y||y>all)break;del=y|(((del^y)>>2)/x);
 }
 std::cout<<"total="<<total<<" ambiguous="<<amb<<" hash_collisions="<<bad<<"\n";
 return amb||bad;
}
