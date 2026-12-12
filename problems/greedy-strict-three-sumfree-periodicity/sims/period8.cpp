// Exact suffix-gap Z-function search, with candidate characteristic certificate.
#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <string>
#include <vector>
using U=uint32_t;using W=uint64_t;
int main(int argc,char**argv){
 if(argc!=3){std::cerr<<"usage: period8 terms.bin exclusive_cutoff\n";return 2;}
 W N=std::stoull(argv[2]);std::ifstream f(argv[1],std::ios::binary|std::ios::ate);auto bytes=f.tellg();
 if(bytes<16||bytes%4!=0)throw std::runtime_error("invalid term file");
 std::vector<U>a(size_t(bytes)/4);f.seekg(0);f.read(reinterpret_cast<char*>(a.data()),bytes);
 if(!f||!std::is_sorted(a.begin(),a.end())||std::adjacent_find(a.begin(),a.end())!=a.end()||a.back()>=N)throw std::runtime_error("invalid terms");
 size_t n=a.size()-1;if(n>std::numeric_limits<U>::max())throw std::runtime_error("too many terms");
 auto gap=[&](size_t i)->U{return a[n-i]-a[n-i-1];};
 std::vector<U>z(n);size_t l=0,r=0,best=0;std::vector<size_t>ps;
 for(size_t i=1;i<n;i++){
  size_t v=i<r?std::min<size_t>(r-i,z[i-l]):0;
  while(i+v<n&&gap(v)==gap(i+v))v++;
  z[i]=U(v);if(i+v>r)l=i,r=i+v;
  if(v>=2*i)ps.push_back(i);
  if(v&&(!best||W(v)*best>W(z[best])*i))best=i;
 }
 std::cout<<"N="<<N<<" terms="<<a.size()<<" max="<<a.back()<<" suffix_three_periods="<<ps.size();
 if(best)std::cout<<" best_p="<<best<<" best_matching_gaps="<<z[best]<<" best_ratio="<<double(z[best])/best;
 std::cout<<"\n";
 for(size_t p:ps){
  W M=W(a.back())-a[n-p];size_t i=std::upper_bound(a.begin(),a.end(),N-1-M)-a.begin(),j=a.size();
  W K=0;bool mismatch=false;
  while(i||j){
   if(j&&a[j-1]<M)j=0;
   if(!i&&!j)break;
   W x=i?a[i-1]:0,y=j?W(a[j-1])-M:0;
   if(i&&j&&x==y){--i;--j;continue;}
   K=std::max(x,y);mismatch=true;break;
  }
  W t=mismatch?K+1:0,T=3*t+5*M-2,B=std::max({W(a[2])+1,t,T});
  std::cout<<"gap_period="<<p<<" numeric="<<M<<" onset="<<t<<" required_exclusive="<<B+M<<" certificate="<<(N>=B+M?"PASS":"not-yet")<<"\n";
 }
}
