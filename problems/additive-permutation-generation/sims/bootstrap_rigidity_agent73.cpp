#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <iostream>
#include <vector>
using U=uint64_t;
int r,n,t;
U full;
std::vector<U> ref_table;
U ref(U x){ U y=0; while(x){int i=std::countr_zero(x);x&=x-1;y|=U(1)<<(n-1-i);}return y; }
U negsum(U a,U b){ // reflected sumset within I: x,y indexed by x+r
 if(std::popcount(a)>std::popcount(b))std::swap(a,b);
 U rev=ref_table[b],z=0;
 while(a){int i=std::countr_zero(a);a&=a-1;int sh=r-i; z|=sh>=0?rev<<sh:rev>>(-sh);}
 return z&full;
}
std::array<U,3> closure(std::array<U,3> known,const std::array<U,3>&ret){
 while(true){auto old=known;for(int p=0;p<3;p++)if(known[p]!=ret[p]){if(r+1>2*t&&known[(p+1)%3]==ret[(p+1)%3]&&known[(p+2)%3]==ret[(p+2)%3])return ret;known[p]|=negsum(known[(p+1)%3],known[(p+2)%3])&ret[p];}if(known==old)return known;}
}
// Returns true if some seed from adjacent triples establishes exact affine rigidity.
bool bootstrap(const std::array<U,3>&ret){
 // seed A indices i,i+1, B j,j+1, C k,k+1, i+j+k=3r-2 or 3r-1.
 U a=ret[0]&(ret[0]>>1), b=ret[1]&(ret[1]>>1), c=ret[2]&(ret[2]>>1);
 // Choose central candidates first; rank seeds by max centered magnitude then total abs.
 std::vector<std::array<int,4>> seeds;
 U aa=a;while(aa){int i=std::countr_zero(aa);aa&=aa-1; U bb=b;while(bb){int j=std::countr_zero(bb);bb&=bb-1;for(int q:{1,2}){int k=3*r-q-i-j;if(k>=0&&k<n-1&&(c>>k&1)){int v=std::abs(2*i+1-2*r)+std::abs(2*j+1-2*r)+std::abs(2*k+1-2*r);seeds.push_back({v,i,j,k});}}}}
 std::sort(seeds.begin(),seeds.end());
 for(auto s:seeds){std::array<U,3> k={U(3)<<s[1],U(3)<<s[2],U(3)<<s[3]};if(closure(k,ret)==ret)return true;}
 return false;
}
// Fast first seed without allocating all seeds: central rank by scanning unit starts in
// order of distance from zero. Once one central seed fails, exhaustive seed fallback.
std::vector<int> order;
bool fastboot(const std::array<U,3>&ret){
 U a=ret[0]&(ret[0]>>1), b=ret[1]&(ret[1]>>1), c=ret[2]&(ret[2]>>1);
 for(int i:order) if(a>>i&1)for(int j:order)if(b>>j&1)for(int q:{1,2}){int k=3*r-q-i-j;if(k>=0&&k<n-1&&(c>>k&1)){
  std::array<U,3> known={U(3)<<i,U(3)<<j,U(3)<<k}; if(closure(known,ret)==ret)return true;return bootstrap(ret);
 }}return false;
}
// Preferred seeds for a fixed pair of supports. Keep the first seed for
// each C-start, preserving exactly the order used by fastboot.
std::vector<std::array<int,3>> preferred(U a,U b){
 a&=a>>1;b&=b>>1;U seen=0;std::vector<std::array<int,3>> out;out.reserve(n-1);
 for(int i:order)if(a>>i&1)for(int j:order)if(b>>j&1)for(int q:{1,2}){
  int k=3*r-q-i-j;if(k>=0&&k<n-1&&!(seen>>k&1)){seen|=U(1)<<k;out.push_back({i,j,k});if(std::popcount(seen)==n-1)return out;}
 }return out;
}
bool pairboot(const std::array<U,3>&ret,const std::vector<std::array<int,3>>&seeds){
 U c=ret[2]&(ret[2]>>1);for(auto s:seeds)if(c>>s[2]&1){std::array<U,3> known={U(3)<<s[0],U(3)<<s[1],U(3)<<s[2]};if(closure(known,ret)==ret)return true;return bootstrap(ret);}return false;
}
void print(U mask){for(int i=0;i<n;i++)if(mask>>i&1)std::cerr<<i-r<<",";}
int main(int argc,char**argv){r=atoi(argv[1]);t=atoi(argv[2]);int start=argc>3?atoi(argv[3]):0;int end=argc>4?atoi(argv[4]):999999;n=2*r+1;assert(n<=63);full=(U(1)<<n)-1;
 std::vector<U> masks;for(U x=(U(1)<<t)-1;x<=full;){masks.push_back(x);U y=x&-x,z=x+y;if(!z||z>full)break;x=z+(((z^x)/y)>>2);}for(int i=0;i<n-1;i++)order.push_back(i);std::sort(order.begin(),order.end(),[](int a,int b){return std::abs(2*a+1-2*r)<std::abs(2*b+1-2*r);});
 ref_table.resize(U(1)<<n);for(U x=1;x<ref_table.size();x++)ref_table[x]=(ref_table[x>>1]>>1)|((x&1)<<(n-1));
 int m=masks.size();end=std::min(end,m);std::vector<U> refl;for(U h:masks)refl.push_back(ref_table[h]);long long checked=0,bad=0;auto begin=std::chrono::steady_clock::now();
 for(int i=start;i<end;i++){
  if(refl[i]<masks[i])continue;
  std::vector<int> eligible;for(int j=i;j<m;j++)if(refl[j]>=masks[i])eligible.push_back(j);
  for(size_t jj=0;jj<eligible.size();jj++){
   int j=eligible[jj];auto seeds=preferred(full^masks[i],full^masks[j]);
   for(size_t kk=jj;kk<eligible.size();kk++){
    int k=eligible[kk];
    // All reflected masks are >= the smallest original mask by construction.
    // If strict, this is canonical. In a tie, compare the complete sorted triple.
    if(refl[i]==masks[i]||refl[j]==masks[i]||refl[k]==masks[i]){
      std::array<U,3> h={masks[i],masks[j],masks[k]},rh={refl[i],refl[j],refl[k]};std::sort(rh.begin(),rh.end());if(rh<h)continue;
    }
    std::array<U,3> ret={full^masks[i],full^masks[j],full^masks[k]};checked++;
    if(!pairboot(ret,seeds)){bad++;if(bad<=20){std::cerr<<"bootstrap failure "<<i<<","<<j<<","<<k<<" holes ";for(U x:{masks[i],masks[j],masks[k]}){print(x);std::cerr<<" / ";}std::cerr<<"\n";}if(bad>=1000){std::cout<<"stopped after 1000 failures; ";goto done;}}
   }
  }
  if(i%100==0)std::cerr<<"progress i="<<i<<" checked="<<checked<<" bad="<<bad<<" secs="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-begin).count()<<"\n";
 }
 done:std::cout<<"r="<<r<<" t="<<t<<" masks="<<m<<" i=["<<start<<","<<end<<") checked="<<checked<<" bad="<<bad<<" secs="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-begin).count()<<"\n";
}
