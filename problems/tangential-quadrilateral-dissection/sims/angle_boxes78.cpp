// Reproducible selection of componentwise maximal certified good upper boxes.
// Completeness/maximality of this selection is NOT needed by the SAT proof.
#include <array>
#include <cstdint>
#include <iostream>
using I=int64_t; using W=__int128_t;
using Box=std::array<int,4>;
I sn[60],cs[60],tn[120];
constexpr int M=120; constexpr I D=1000000000;
bool good(Box p) {
  auto [a,b,c,d]=p;
  if(a<0||b<0||c<0||d<0||a+b>=M||c+d>=M) return false;
  int u=a+1,y=b+1,x=c+1,w=d+1,e=x+y;
  if(2*e>=M||u>=M||w>=M) return false;
  I f=cs[x]+cs[e]-I((W(sn[e])*tn[u]+D-1)/D);
  I g=cs[y]+cs[e]-I((W(sn[e])*tn[w]+D-1)/D);
  return f>0 && g>0 && W(f)*g>=W(sn[x])*sn[y];
}
int main(){
  int m; I scale;
  if(!(std::cin>>m>>scale)||m!=M||scale!=D) return 2;
  for(auto &x:sn) if(!(std::cin>>x)||x<0||x>D+1) return 2;
  for(auto &x:cs) if(!(std::cin>>x)||x<0||x>D+1) return 2;
  for(auto &x:tn) if(!(std::cin>>x)||x<0||x>100*D) return 2;
  int count=0;
  for(int a=0;a<M;++a)for(int b=0;b<M-a;++b)
  for(int c=0;c<M;++c)for(int d=0;d<M-c;++d){
    Box p={a,b,c,d}; if(!good(p))continue;
    bool maximal=true;
    for(int k=0;k<4;++k){ ++p[k]; if(good(p)) maximal=false; --p[k]; }
    if(maximal){ std::cout<<a<<' '<<b<<' '<<c<<' '<<d<<'\n'; ++count; }
  }
  std::cerr<<"Selected "<<count<<" good boxes\n";
}
