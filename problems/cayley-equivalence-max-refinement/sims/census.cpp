#include <array>
#include <cstdint>
#include <vector>
#include <map>
#include <unordered_map>
#include <iostream>
#include <algorithm>
#include <cassert>
#include <cstdlib>
#include <string>
#include <chrono>
using U=uint64_t;
using Mask=uint32_t;
// packed patterns represented by base-16 digit vectors, alphabet 1..k.
int pack(const int* p,int n){int a=0;for(int i=0;i<n;++i)a=a*16+p[i];return a;}
int stdcode(int raw,int m){int vals[8];unsigned mask=0;for(int i=m-1;i>=0;--i){vals[i]=raw&15;mask|=1u<<vals[i];raw>>=4;}int out=0;for(int i=0;i<m;++i)out=out*16+__builtin_popcount(mask&((2u<<vals[i])-1));return out;}
int m,n;
std::vector<int> pats;
std::vector<int> lookup;
std::vector<U> cnt, seen;
std::vector<std::array<uint8_t,6>> combs;
U hosts=0;
int word[16];
void record(){
  ++hosts;
  for(const auto& ix:combs){
    int raw=0;for(int j=0;j<m;++j)raw=(raw<<4)|word[ix[j]];
    int p=lookup[raw];
    if(seen[p]!=hosts){seen[p]=hosts;++cnt[p];}
  }
}
void dfs(int k,int d,Mask used){
  if(d==n){record();return;}
  int missing=k-__builtin_popcount(used),rem=n-d;
  if(missing>rem)return;
  Mask choices=(1u<<k)-1;if(missing==rem)choices&=~used;
  while(choices){int x=__builtin_ctz(choices);choices&=choices-1;word[d]=x+1;dfs(k,d+1,used|(1u<<x));}
}
void comb(int d,int lo,std::array<uint8_t,6>& ix){if(d==m){combs.push_back(ix);return;}for(int x=lo;x<=n-(m-d);++x){ix[d]=x;comb(d+1,x+1,ix);}}
int main(int argc,char**argv){
  m=argc>1?atoi(argv[1]):5;int top=argc>2?atoi(argv[2]):9;assert(m>=1&&m<=6&&top<=12);
  int L=1<<(4*m);lookup.resize(L,-1);
  for(int raw=0;raw<L;++raw){if(stdcode(raw,m)==raw){pats.push_back(raw);lookup[raw]=pats.size()-1;}}
  for(int raw=0;raw<L;++raw){int x=stdcode(raw,m);assert(lookup[x]>=0);lookup[raw]=lookup[x];}
  std::cerr<<"m="<<m<<" patterns="<<pats.size()<<"\n";
  std::vector<std::vector<U>> sigs(pats.size());
  for(n=m;n<=top;++n){
    cnt.assign(pats.size(),0);seen.assign(pats.size(),0);hosts=0;
    combs.clear();std::array<uint8_t,6> ix{};comb(0,0,ix);
    auto t=std::chrono::steady_clock::now();
    for(int k=1;k<=n;++k)dfs(k,0,0);
    std::map<std::vector<U>,int> distinct;
    for(unsigned j=0;j<pats.size();++j){sigs[j].push_back(hosts-cnt[j]);++distinct[sigs[j]];}
    std::cerr<<"n="<<n<<" hosts="<<hosts<<" classes="<<distinct.size()<<" seconds="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-t).count()<<"\n";
  }
  for(unsigned j=0;j<pats.size();++j){std::cout<<std::hex<<pats[j]<<std::dec;for(U x:sigs[j])std::cout<<" "<<x;std::cout<<"\n";}
}
