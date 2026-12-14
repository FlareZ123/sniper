#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using U=uint64_t;
using A4=std::array<int,4>;
using I=int64_t;
I C(int n,int k){if(k<0||n<k||n<0)return 0; I ans=1;for(int j=1;j<=k;++j)ans=ans*(n-j+1)/j;return ans;}
int pc(U x){return __builtin_popcountll(x);}
bool closed(int g,const A4 &a){for(int i=0;i<4;i++)for(int j=i;j<4;j++)if(a[i]+a[j]<=g&&!std::binary_search(a.begin(),a.end(),a[i]+a[j]))return false;return true;}
I countA(int g,const A4 &a){
  U forbidden=0; for(int i=0;i<4;i++)for(int j=i;j<4;j++){int z=a[i]+a[j]-g;if(z>=1&&z<g)forbidden|=U(1)<<z;}
  std::array<U,64> principal{}; U mins=0, uppers=0; std::vector<U> upper;
  for(int z=1;z<g;++z){
    if(forbidden&(U(1)<<z))continue;
    U m=U(1)<<z;bool ok=true;
    for(int x:a){if(z<=x)break;if(!principal[z-x]){ok=false;break;}m|=principal[z-x];}
    if(!ok||pc(m)>4)continue;
    principal[z]=m;
    if(z<=a[0])mins|=U(1)<<z;else{uppers|=U(1)<<z;upper.push_back(m);}
  }
  I res=C(pc(mins),4);
  auto finish=[&](U m,int k){if(pc(m&uppers)!=k||pc(m)>4)return I(0);int l=pc(m&mins);assert(pc(m)==k+l);return C(pc(mins)-l,4-k-l);};
  for(int i=0;i<(int)upper.size();i++){
    res+=finish(upper[i],1);
    for(int j=i+1;j<(int)upper.size();j++){
      U u=upper[i]|upper[j];if(pc(u)>4)continue;res+=finish(u,2);
      for(int k=j+1;k<(int)upper.size();k++)res+=finish(u|upper[k],3);
    }
  }
  return res;
}
I literal(int g,const A4&a){
 I cnt=0;for(int i=1;i<g;i++)for(int j=i+1;j<g;j++)for(int k=j+1;k<g;k++)for(int l=k+1;l<g;l++){
   U gaps=0;for(int x=1;x<=g;x++)if(!std::binary_search(a.begin(),a.end(),x))gaps|=U(1)<<x;
   for(int z:{i,j,k,l})gaps|=U(1)<<(g+z);
   bool ok=true;for(int x=1;x<2*g&&ok;x++)if(!(gaps&(U(1)<<x)))for(int y=x;x+y<2*g;y++)if(!(gaps&(U(1)<<y))&&(gaps&(U(1)<<(x+y)))){ok=false;break;}
   cnt+=ok;
 }return cnt;
}
int main(){I prev=0;int last=0;for(int g=1;g<=51;g++){
 I total=0;int nA=0;for(int a=1;a<=g;a++)for(int b=a+1;b<=g;b++)for(int c=b+1;c<=g;c++)for(int d=c+1;d<=g;d++){
   A4 x{a,b,c,d};if(!closed(g,x))continue;++nA;I n=countA(g,x);if(g<=15)assert(n==literal(g,x));total+=n;
 }
 assert(total>=prev);if(g>=2)assert((total==prev)==(g<=7||g==9));
 std::cout<<g<<" "<<nA<<" "<<total<<" "<<total-prev<<"\n";if(total==prev)last=g;prev=total;
 }std::cout<<"last equal upper genus "<<last<<"\n";
}
