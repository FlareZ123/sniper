// Exhaustive census of binary orthogonal permutations admitting d-1 independent
// rank-one directions, after simultaneous coordinate normalization.
// g++ -std=c++20 -O3 binary-covector-span-census-agent23.cpp -o check && ./check
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <unordered_map>
#include <vector>
using namespace std;
using Mask=uint32_t;
struct Opt {Mask g; bool id;};
void census(int d){
 int A=1<<d,H=A/2,r=d-1;
 vector<Mask> lin(A);
 for(int f=1;f<A;f++) for(int w=1;w<A;w++)if(popcount(unsigned(f&w))&1)lin[f]|=Mask(1)<<w;
 vector<vector<Opt>> opts(A);
 vector<unordered_map<Mask,bool>> admiss(A);
 for(int u=1;u<A;u++)for(int f=1;f<A;f++){
  if(!(popcount(unsigned(f&u))&1))opts[u].push_back({lin[f],false});
  else for(int v=1;v<A;v++)if(!(popcount(unsigned(f&v))&1))opts[u].push_back({lin[f]^(Mask(1)<<u)^(Mask(1)<<v),true});
 }
 for(int u=1;u<A;u++){
  for(auto x:opts[u])assert(admiss[u].emplace(x.g,x.id).second);
  assert(opts[u].size()==size_t(H*H-1));
 }
 Mask sub=(Mask(1)<<H)-1;
 int split=r/2;
 struct Tuple{array<Mask,4> g{};};
 vector<vector<Tuple>> table(1<<H);
 Tuple curr;
 uint64_t orth=0,balanced=0,forced=0,perms=0;
 map<array<int,3>,uint64_t> hist;
 int max_weight=0;
 auto eval=[&](Mask last){
  perms++;
  unsigned seen=0;
  for(int w=0;w<A;w++){
   int z=((last>>w)&1)<<r;for(int i=0;i<r;i++)z|=((curr.g[i]>>w)&1)<<i;
   assert(!(seen&(1u<<z)));seen|=1u<<z;
   assert(!(popcount(unsigned(z&w))&1));if(!w)assert(!z);
  }
  array<Mask,32> g{};int nil=0,id=0,rank=0;array<int,5> basis{};
  for(int u=1;u<A;u++){
   int i=countr_zero(unsigned(u));g[u]=g[u&(u-1)]^(i==r?last:curr.g[i]);
   auto it=admiss[u].find(g[u]);if(it==admiss[u].end())continue;
   if(it->second)id++;else nil++;
   int v=u;for(int j=d-1;j>=0;j--)if(v&(1<<j)){if(basis[j])v^=basis[j];else{basis[j]=v;rank++;break;}}
  }
  assert(rank>=r);
  hist[{rank,nil,id}]++;
  if(nil!=A-1)max_weight=max(max_weight,2*(nil*(A/4-3)+id*(A/4-2)));
 };
 auto check=[&](){
  orth++;
  array<array<int,2>,16> inv{};array<int,16> cnt{};
  for(int w=0;w<A;w++){
   int z=0;for(int i=0;i<r;i++)z|=((curr.g[i]>>w)&1)<<i;
   if(cnt[z]==2)return;inv[z][cnt[z]++]=w;
  }
  balanced++;
  Mask last=0;vector<pair<int,int>> free;
  for(int z=0;z<H;z++){
   assert(cnt[z]==2);int u=inv[z][0],v=inv[z][1];
   bool fu=u>=H,fv=v>=H;int bu=popcount(unsigned(z&u))&1,bv=popcount(unsigned(z&v))&1;
   if(!fu)assert(!bu);if(!fv)assert(!bv);
   if(fu&&fv){if(bu==bv)return;last|=(Mask(1)<<(bu?u:v));}
   else if(fu){if(!bu&&v==0)return;last|=(Mask(1)<<(bu?u:v));}
   else if(fv){if(!bv&&u==0)return;last|=(Mask(1)<<(bv?v:u));}
   else if(u==0)last|=(Mask(1)<<v);
   else if(v==0)last|=(Mask(1)<<u);
   else free.emplace_back(u,v);
  }
  forced++;
  for(unsigned s=0;s<(1u<<free.size());s++){
   Mask m=last;for(unsigned i=0;i<free.size();i++)m|=Mask(1)<<((s>>i&1)?free[i].first:free[i].second);
   assert(!(m&1));eval(m);
  }
 };
 auto left=[&](auto&& self,int i,Mask key)->void{
  if(i==split){table[key].push_back(curr);return;}
  for(auto x:opts[1<<i]){curr.g[i]=x.g;self(self,i+1,key^(x.g&lin[1<<i]&sub));}
 };
 auto right=[&](auto&& self,int i,Mask key)->void{
  if(i==r){for(auto t:table[key]){for(int j=0;j<split;j++)curr.g[j]=t.g[j];check();}return;}
  for(auto x:opts[1<<i]){curr.g[i]=x.g;self(self,i+1,key^(x.g&lin[1<<i]&sub));}
 };
 left(left,0,0);right(right,split,0);
 cout<<"d="<<d<<" orth="<<orth<<" balanced="<<balanced<<" forced="<<forced<<" perms="<<perms<<" max_nonlinear_weight="<<max_weight<<"\n";
 for(auto [k,n]:hist)cout<<"rank="<<k[0]<<" nil="<<k[1]<<" id="<<k[2]<<" count="<<n<<"\n";
 if(d==4){
  assert(orth==15541&&balanced==676&&forced==172&&perms==368&&max_weight==24);
  assert((hist==map<array<int,3>,uint64_t>{{{3,7,0},196},{{4,0,4},96},{{4,0,6},48},{{4,15,0},28}}));
 }else{
  assert(orth==1236265&&balanced==3328&&forced==768&&perms==768&&max_weight==60);
  assert((hist==map<array<int,3>,uint64_t>{{{4,0,4},384},{{4,0,5},384}}));
 }
}
int main(){census(4);census(5);}
