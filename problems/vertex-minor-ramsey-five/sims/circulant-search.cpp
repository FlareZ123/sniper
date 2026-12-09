// g++ -O3 -std=c++17 circulant-search.cpp -o vm && ./vm
#include <array>
#include <cstdint>
#include <iostream>
#include <algorithm>
#include <string>
using namespace std;using U=uint32_t;struct G{array<U,20>a{};U alive=0;};
void lc(G&g,int v){U b=g.a[v]&g.alive;for(U t=b;t;t&=t-1){int i=__builtin_ctz(t);g.a[i]^=b^(1u<<i);}}
void del(G&g,int v){g.alive^=1u<<v;for(U t=g.alive;t;t&=t-1)g.a[__builtin_ctz(t)]&=~(1u<<v);g.a[v]=0;}
bool has(G g,int k){while(g.alive){int v=-1,d=100;for(U t=g.alive;t;t&=t-1){int i=__builtin_ctz(t),x=__builtin_popcount(g.a[i]&g.alive);if(x<d){v=i;d=x;}}if(d==0){del(g,v);if(--k<=0)return true;continue;}if(__builtin_popcount(g.alive)<=k)return false;int w=__builtin_ctz(g.a[v]&g.alive);G h=g;del(h,v);if(has(h,k))return true;h=g;lc(h,v);del(h,v);if(has(h,k))return true;lc(g,v);lc(g,w);lc(g,v);del(g,v);return has(g,k);}return k<=0;}
void edge(G&g,int i,int j){g.a[i]^=1u<<j;g.a[j]^=1u<<i;}
G circ(int n,int mask){G g;g.alive=(1u<<n)-1;for(int i=0;i<n;i++)for(int j=0;j<i;j++)if(mask&(1<<(min(i-j,n-i+j)-1)))edge(g,i,j);return g;}
int main(){int count[18]={};long long exts=0;for(int n=13;n<=17;n++)for(int mask=0;mask<(1<<(n/2));mask++){
 G g=circ(n,mask);if(has(g,5))continue;cout<<"avoid "<<n<<" "<<mask<<endl;count[n]++;
 if(n!=14)continue;
 for(U a=1;a<(1u<<n);a++){
  bool canonical=true;U r=a;
  for(int i=1;i<n;i++){r=((r<<1)&((1u<<n)-1))|(r>>(n-1));if(r<a){canonical=false;break;}}
  if(!canonical)continue;exts++;G h=g;h.alive|=1u<<n;
  for(int i=0;i<n;i++)if(a&(1u<<i))edge(h,i,n);
  if(!has(h,5)){cout<<"COUNTEREXAMPLE "<<mask<<" "<<a<<endl;return 1;}
 }
 }
 for(int n=13;n<=17;n++)cout<<"count "<<n<<" "<<count[n]<<endl;
 cout<<"nonempty extensions "<<exts<<endl;
 return !(count[13]==8&&count[14]==24&&count[15]==0&&count[16]==0&&count[17]==0&&exts==28344);
}
