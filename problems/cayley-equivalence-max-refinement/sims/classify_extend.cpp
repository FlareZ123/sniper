#include <array>
#include <cstdint>
#include <vector>
#include <map>
#include <iostream>
#include <algorithm>
#include <cassert>
#include <cstdlib>
#include <chrono>
using U=uint64_t;
using Mask=uint32_t;
constexpr int MAXM=6;
int m=6,n=10,k0=1,k1=9;
int rawbase,looklen;
std::vector<int> pats;
std::vector<uint16_t> lookup;
struct Rec { uint16_t p; uint32_t mask; };
struct Ext { std::array<Rec,2*MAXM+1> rs; uint8_t count; };
std::vector<Ext> ext;
std::vector<std::array<uint8_t,MAXM>> combs, short_combs;
std::vector<U> count;
std::vector<Mask> hits;
std::vector<uint16_t> touched;
U prefixes=0,hosts=0;
int word[16];
int stdcode(int raw,int m){int vals[8];unsigned mask=0;for(int i=m-1;i>=0;--i){vals[i]=raw&15;mask|=1u<<vals[i];raw>>=4;}int out=0;for(int i=0;i<m;++i)out=out*16+__builtin_popcount(mask&((2u<<vals[i])-1));return out;}
void prepare(){
 int L=1<<(4*m);lookup.resize(L,65535);
 for(int raw=0;raw<L;++raw)if(stdcode(raw,m)==raw){assert(pats.size()<65535);lookup[raw]=pats.size();pats.push_back(raw);}
 for(int raw=0;raw<L;++raw){int x=stdcode(raw,m);assert(lookup[x]!=65535);lookup[raw]=lookup[x];}
 ext.resize(1<<(4*(m-1)));
 // Precompute extension masks for each (m-1)-tuple; the last letter
 // may be an existing rank (odd bit index) or inserted rank (even).
 for(int raw=0;raw<(int)ext.size();++raw){
  int x=raw;std::array<int,MAXM> a{};unsigned mask=0;
  for(int j=m-2;j>=0;--j){a[j]=x&15;mask|=1u<<a[j];x>>=4;}
  if(mask&1||mask>>n)continue; // actual ranks at most n-1
  int s=__builtin_popcount(mask);std::vector<int> vals;
  while(mask){int i=__builtin_ctz(mask);mask&=mask-1;vals.push_back(i);}
  int code=stdcode(raw,m-1);
  auto& e=ext[raw];e.count=0;
  for(int r=1;r<=s;++r){
   int p=lookup[(code<<4)|r];e.rs[e.count++]={uint16_t(p),1u<<(2*vals[r-1]-1)};
  }
  for(int r=0;r<=s;++r){
   int p=0;int t=code;int b[MAXM];for(int j=m-2;j>=0;--j){b[j]=t&15;t>>=4;}
   for(int j=0;j<m-1;++j)p=p*16+(b[j]+(b[j]>r));p=p*16+r+1;
   int lo=r==0?0:2*vals[r-1],hi=r==s?2*(n-1):2*vals[r]-2;
   Mask h=((1u<<(hi+1))-1)^((1u<<lo)-1);
   e.rs[e.count++]={lookup[p],h};
  }
  assert(e.count==2*s+1);
 }
}
void comb(int d,int lo,int len,std::array<uint8_t,MAXM>&ix,std::vector<std::array<uint8_t,MAXM>>&out){
 if(d==len){out.push_back(ix);return;}for(int x=lo;x<=n-1-(len-d);++x){ix[d]=x;comb(d+1,x+1,len,ix,out);}
}
inline void add(int p,Mask h){if(!hits[p])touched.push_back(p);hits[p]|=h;}
void record(int k){
 ++prefixes;Mask all=(1u<<(2*k+1))-1;hosts+=2*k+1;
 for(const auto& ix:combs){int raw=0;for(int j=0;j<m;++j)raw=(raw<<4)|word[ix[j]];add(lookup[raw],all);}
 for(const auto& ix:short_combs){int raw=0;for(int j=0;j<m-1;++j)raw=(raw<<4)|word[ix[j]];const Ext&e=ext[raw];for(int j=0;j<e.count;++j)add(e.rs[j].p,e.rs[j].mask);}
 for(int p:touched){count[p]+=__builtin_popcount(hits[p]&all);hits[p]=0;}touched.clear();
}
void dfs(int k,int d,Mask used){if(d==n-1){record(k);return;}int missing=k-__builtin_popcount(used),rem=n-1-d;if(missing>rem)return;Mask choices=(1u<<k)-1;if(missing==rem)choices&=~used;while(choices){int x=__builtin_ctz(choices);choices&=choices-1;word[d]=x+1;dfs(k,d+1,used|(1u<<x));}}
int main(int argc,char**argv){m=argc>1?atoi(argv[1]):6;n=argc>2?atoi(argv[2]):10;k0=argc>3?atoi(argv[3]):1;k1=argc>4?atoi(argv[4]):n-1;assert(m>=2&&m<=MAXM&&m<=n&&n<=15&&1<=k0&&k0<=k1&&k1<n);
 auto t=std::chrono::steady_clock::now();prepare();std::cerr<<"prepared "<<pats.size()<<" patterns seconds="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-t).count()<<std::endl;
 count.assign(pats.size(),0);hits.assign(pats.size(),0);touched.reserve(pats.size());std::array<uint8_t,MAXM> ix{};comb(0,0,m,ix,combs);comb(0,0,m-1,ix,short_combs);
 for(int k=k0;k<=k1;++k){dfs(k,0,0);std::cerr<<"prefix max="<<k<<" prefixes="<<prefixes<<" hosts="<<hosts<<" seconds="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-t).count()<<std::endl;}
 for(unsigned j=0;j<pats.size();++j)std::cout<<std::hex<<pats[j]<<std::dec<<" "<<hosts-count[j]<<"\n";
}
