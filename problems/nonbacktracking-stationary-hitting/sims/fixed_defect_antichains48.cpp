// Enumerate one representative of every antichain of nonempty proper subsets
// of r labels, up to relabeling. Output only representatives covering all labels.
// Breadth-first extension and exact orbit marking provide completeness.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <unordered_set>
#include <vector>
using U=std::uint64_t;
int main(int argc,char**argv){
 int r=argc>1?std::atoi(argv[1]):6;assert(r>=2&&r<=6);
 int full=(1<<r)-1;
 std::vector<std::vector<int>> perms;
 std::vector<int> p(r);for(int i=0;i<r;i++)p[i]=i;
 do{
   std::vector<int> mp(full+1);for(int a=1;a<full;a++)for(int i=0;i<r;i++)if(a&(1<<i))mp[a]|=1<<p[i];
   perms.push_back(std::move(mp));
 }while(std::next_permutation(p.begin(),p.end()));
 U avail=0;std::vector<U> compatible(full+1,0);
 for(int a=1;a<full;a++){
   avail|=U(1)<<a;
   for(int b=1;b<full;b++)if((a&b)!=a&&(a&b)!=b)compatible[a]|=U(1)<<b;
 }
 std::unordered_set<U> seen; if(r==6)seen.reserve(8000000);else seen.reserve(10000);
 std::vector<U> reps{0};seen.insert(0);std::size_t covered=0;
 for(std::size_t t=0;t<reps.size();t++){
   U S=reps[t],can=avail;int un=0;
   for(U x=S;x;x&=x-1){int a=__builtin_ctzll(x);can&=compatible[a];un|=a;}
   if(un==full){++covered;std::cout<<S<<"\n";}
   for(U x=can;x;x&=x-1){
     int a=__builtin_ctzll(x);U child=S|(U(1)<<a);
     if(seen.count(child))continue;
     // Mark the whole orbit before queuing the representative.
     std::vector<int> bits;for(U y=child;y;y&=y-1)bits.push_back(__builtin_ctzll(y));
     for(const auto&mp:perms){U image=0;for(int b:bits)image|=U(1)<<mp[b];seen.insert(image);}
     reps.push_back(child);
   }
 }
 std::cerr<<"r="<<r<<" labelled_antichains="<<seen.size()<<" representatives="<<reps.size()<<" covering_representatives="<<covered<<" permutations="<<perms.size()<<"\n";
}
