#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using U=uint32_t;
int rems[4]={2,3,3,4};
int lists[4][4];
int mask[12];
uint64_t total=0, conditional_ok=0, chain=0, residual=0;
array<uint64_t,13> resdepth{};
inline bool dom(U a,U b){
 if(a==b)return false;
 for(int j=0;j<4;++j)if(((a>>(5*j))&31u)>((b>>(5*j))&31u))return false;
 return true;
}
void eval(int n){
 ++total;
 for(int i=0;i<2;++i)for(int j=0;j<3;++j){
  int x=lists[0][i],z=lists[2][j];
  int del=__builtin_popcount(mask[x]&10)+(x!=z?__builtin_popcount(mask[z]&10):0);
  if(del<=1){++conditional_ok;return;}
 }
 U words[72];int k=0;
 for(int x:array<int,2>{lists[0][0],lists[0][1]})for(int iy=0;iy<3;++iy){
  int y=lists[1][iy];if(x==y)continue;
  for(int iz=0;iz<3;++iz){int z=lists[2][iz];if(y==z)continue;
   for(int iw=0;iw<4;++iw){int w=lists[3][iw];if(w==z||w==x)continue;
    int a[4]={x,y,z,w};sort(a,a+4);words[k++]=U(a[0])+(U(a[1])<<5)+(U(a[2])<<10)+(U(a[3])<<15);
   }
  }
 }
 sort(words,words+k);k=int(unique(words,words+k)-words);
 unsigned char dp[72];
 for(int j=0;j<k;++j){int best=1;for(int i=0;i<j;++i)if(dp[i]>=best&&dom(words[i],words[j]))best=dp[i]+1;
  if(best>=5){++chain;return;}dp[j]=static_cast<unsigned char>(best);
 }
 ++residual;++resdepth[n];
 if(residual<=100){cout<<"residual "<<n<<" masks";for(int i=0;i<n;++i)cout<<' '<<mask[i];cout<<" words";for(int i=0;i<k;++i)cout<<' '<<words[i];cout<<'\n';}
}
void go(int n){
 int avail=0;for(int i=0;i<4;++i)if(rems[i])avail|=1<<i;
 if(!avail){eval(n);return;}
 const int cap[4]={2,3,3,4};
 for(int s=avail;s;s=(s-1)&avail){
  mask[n]=s;
  for(int j=0;j<4;++j)if(s>>j&1){lists[j][cap[j]-rems[j]]=n;--rems[j];}
  go(n+1);
  for(int j=0;j<4;++j)if(s>>j&1)++rems[j];
 }
}
int main(){go(0);cout<<"total "<<total<<" conditional_ok "<<conditional_ok<<" chain "<<chain<<" residual "<<residual<<'\n';for(int i=0;i<=12;++i)if(resdepth[i])cout<<i<<' '<<resdepth[i]<<'\n';assert(total==7518431);assert(conditional_ok==7496241);assert(chain==22190);assert(residual==0);}
