#include <cassert>
#include <cstdint>
#include <iostream>
using namespace std;
// Independent diagnostic: enumerate actual canonical words and ALL legal deletions.
struct Check {
 int n,w[14],memo[128]; uint64_t count[8]{};
 int solve(int alive){
  if(!alive)return 0;
  int&ans=memo[alive];if(ans>=0)return ans;
  int a[14],m=0;for(int i=0;i<2*n;i++)if(alive&(1<<w[i]))a[m++]=w[i];
  ans=__builtin_popcount((unsigned)alive);
  for(int s=alive;s;s=(s-1)&alive){
   int l=__builtin_popcount((unsigned)s),p[14],j=0;for(int i=0;i<m;i++)if(s&(1<<a[i]))p[j++]=i;
   if(p[l-1]-p[0]!=l-1||p[2*l-1]-p[l]!=l-1)continue;
   int seen=0;bool forward=true,back=true;for(int i=0;i<l;i++){seen|=1<<a[p[i]];forward &= a[p[i]]==a[p[l+i]];back &= a[p[i]]==a[p[2*l-1-i]];}
   if(seen!=s||(!forward&&!back))continue;
   int candidate=1+solve(alive^s);if(candidate<ans)ans=candidate;if(ans==1)break;
  }
  return ans;
 }
 void enumerate(int unused,int label){if(!unused){for(int i=0;i<(1<<n);i++)memo[i]=-1;count[solve((1<<n)-1)]++;return;}
  int i=__builtin_ctz((unsigned)unused);unused^=1<<i;for(int x=unused;x;x&=x-1){int j=__builtin_ctz((unsigned)x);w[i]=w[j]=label;enumerate(unused^(1<<j),label+1);}}
};
int main(){for(int n=1;n<=7;n++){Check c;c.n=n;c.enumerate((1<<(2*n))-1,0);cout<<n;for(int k=1;k<=n;k++)cout<<" "<<c.count[k];cout<<endl;}}
