#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using U=uint64_t; using W=__uint128_t;
constexpr U MOD=(U(1)<<61)-1;
U mul(U a,U b){ W t=W(a)*b; U s=(U(t)&MOD)+U(t>>61); return s>=MOD?s-MOD:s; }
struct Rec { U val; uint32_t k,r; bool operator<(const Rec&b) const {return val<b.val;} };
int main(int argc,char**argv){
 unsigned N=argc>1?std::atoi(argv[1]):10000;
 std::vector<U> inv(N+1);inv[1]=1;
 for(unsigned i=2;i<=N;i++)inv[i]=MOD-mul(MOD/i,inv[MOD%i]);
 std::vector<Rec> a;a.reserve((uint64_t(N+1)*(N+1))/4+1);
 for(unsigned k=1;k<=N;k++){U h=k;for(unsigned r=0;r<=(k-1)/2;r++){a.push_back({h,k,r});if(r<(k-1)/2)h=mul(mul(h,k-1-r),inv[r+1]);}if(k%2000==0)std::cerr<<"generated "<<k<<" / "<<N<<" records="<<a.size()<<"\n";}
 std::cerr<<"sorting "<<a.size()<<" records\n";std::sort(a.begin(),a.end());std::cerr<<"sorted\n";uint64_t pairs=0;for(size_t i=0;i<a.size();){size_t j=i+1;while(j<a.size()&&a[j].val==a[i].val)j++;for(size_t x=i;x<j;x++)for(size_t y=x+1;y<j;y++)if(a[x].k!=a[y].k){auto u=a[x],v=a[y];if(u.k>v.k)std::swap(u,v);std::cout<<u.k<<' '<<u.r<<' '<<v.k<<' '<<v.r<<'\n';pairs++;}i=j;}std::cerr<<"pairs="<<pairs<<"\n";
}
