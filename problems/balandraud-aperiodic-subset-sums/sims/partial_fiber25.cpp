// Exact small-group regression for the clipped one-full-projection theorem.
// g++ -O3 -std=c++17 partial_fiber25.cpp -o partial_fiber25 && ./partial_fiber25
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <algorithm>
using U=uint32_t;
int pc(U x){return __builtin_popcount(x);}
int main(){
 for (auto v: std::vector<std::vector<int>>{{2,2},{2,3},{3,2},{3,3},{4,2},{5,2},{2,5},{4,3}}) {
  int q=v[0],p=v[1],n=q*p;
  for(int split=0;split<=1;split++){
   auto add=[&](int a,int b){return split ? ((a%q+b%q)%q)+q*((a/q+b/q)%p) : (a+b)%n;};
   U full=(1u<<n)-1;
   std::vector<U> fiber(q),proj(1u<<n); std::vector<std::vector<U>> rot(n);
   for(int a=0;a<n;a++) fiber[a%q]|=1u<<a;
   for(U s=1;s<=full;s++){int a=__builtin_ctz(s);proj[s]=proj[s&(s-1)]|(1u<<(a%q));}
   for(int a=0;a<n;a++){rot[a].resize(1u<<n);for(U s=1;s<=full;s++){int b=__builtin_ctz(s);rot[a][s]=rot[a][s&(s-1)]|(1u<<add(a,b));}}
   uint64_t pairs=0,aper=0,naive=0,graph=0,b2=0;
   for(U A=1;A<=full;A++) if(proj[A]==(1u<<q)-1){
    for(U B=1;B<=full;B++){
     ++pairs; U D=0; for(U b=B;b&&D!=full;b&=b-1)D|=rot[__builtin_ctz(b)][A];
     bool aperiodic=true; for(int a=1;a<n;a++) if(rot[a][D]==D){aperiodic=false;break;}
     if(!aperiodic) continue;
     ++aper; int c=p;for(int x=0;x<q;x++)c=std::min(c,pc(D&fiber[x]));
     int Uc=0,C=0,bmax=0,amax=0;for(int x=0;x<q;x++){Uc+=std::min(c,pc(A&fiber[x])); C+=std::min(c+1,pc(D&fiber[x])); bmax=std::max(bmax,pc(B&fiber[x]));amax=std::max(amax,pc(A&fiber[x]));}
     if(C<pc(A)+pc(B)-1)++naive;
     if(bmax==1 && amax==c && c<p-1)++graph;
     if(bmax==2 && amax==c && c<p-1)++b2;
     if(C<Uc+pc(B)-1){std::cerr<<"FAIL "<<q<<" "<<p<<" "<<split<<" "<<A<<" "<<B<<" "<<D<<"\n";return 1;}
    }
   }
   std::cout<<q<<" "<<p<<" "<<split<<" pairs="<<pairs<<" aperiodic="<<aper<<" naive_fail="<<naive<<" graph="<<graph<<" b2="<<b2<<"\n";
  }
 }
}
