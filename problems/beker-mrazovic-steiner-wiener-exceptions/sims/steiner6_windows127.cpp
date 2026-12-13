// Exact path subset-sum and meet-in-the-middle windows for k=6.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using U=uint64_t;
U binom(U n,U k){if(n<k)return 0;U b=1;for(U i=1;i<=k;i++)b=b*(n-i+1)/i;return b;}
U f(U n,U a){return binom(n,6)-binom(a,6)-binom(n-a,6)-binom(n-1,5);}
U g(U n){return (n-1)*binom(n-1,5);}
void path(U n,U lower,U upper){
 std::vector<U> ws; U total=0;
 for(U a=2;2*a<=n;a++){U w=f(n,a);ws.push_back(w);total+=w;if(2*a<n){ws.push_back(w);total+=w;}}
 assert(lower>=g(n)&&upper-g(n)<=total);
 std::vector<U> dp(total/64+1);dp[0]=1;U hi=0;
 for(U w:ws){U q=w/64,s=w%64,newhi=hi+w;for(U j=newhi/64+1;j-->q;){U z=dp[j-q]<<s;if(s&&j>q)z|=dp[j-q-1]>>(64-s);dp[j]|=z;}hi=newhi;}
 for(U i=lower-g(n);i<=upper-g(n);i++)assert((dp[i>>6]>>(i&63))&1);
 std::cout<<"path "<<n<<" "<<lower<<" "<<upper<<std::endl;
}
std::vector<U> sums(const std::vector<U>&w){
 std::vector<U>s{0};for(U v:w){size_t z=s.size();s.reserve(3*z);for(U j=1;j<=2;j++)for(size_t i=0;i<z;i++)s.push_back(s[i]+j*v);}
 std::sort(s.begin(),s.end());s.erase(std::unique(s.begin(),s.end()),s.end());return s;
}
void mitm(U n,U m,U L,U target){
 assert(m+1<=n/2&&2*(m+1)<=n-1);std::vector<U>a,b;U tot=0;
 for(U i=0;i<m;i++){U w=f(n,i+2);tot+=2*w;(i%2?a:b).push_back(w);}
 auto A=sums(a),B=sums(b);U T=tot/2-L/2,hi=T+L-1;assert(T==target);
 std::vector<U>D((L+63)/64);U count=0;size_t l=B.size(),r=B.size();
 for(U x:A){
  while(l&&x+B[l-1]>=T)--l;
  while(r&&x+B[r-1]>hi)--r;
  for(size_t j=l;j<r;j++){U v=x+B[j]-T,bit=U(1)<<(v&63);assert(v<L);if(!(D[v>>6]&bit)){D[v>>6]|=bit;count++;}}
  if(count==L)break;
 }
 assert(count==L);std::cout<<"mitm "<<n<<" "<<m<<" "<<T<<" "<<hi<<" count="<<count<<std::endl;
}
int main(int argc,char**argv){
 U only=argc>1?std::strtoull(argv[1],nullptr,10):0;
 const U P[][3]={{42,76040310,115805578},{44,105048784,163241030},{46,133945281,235491369},
 {48,172595611,329002442},{52,275744099,614773361},{54,397401539,769330391},
 {60,648516919,1828213755},{68,1534023872,4507524784}};
 const U M[][4]={{76,24,16108764,2954862268},{82,24,24040016,4563456612},
 {90,26,2225895,8769486800},{94,26,2672670,11211887973},{100,26,3464840,15873161264},
 {108,28,4780230,27421232670},{120,28,7413705,49233816041},
 {140,28,14043870,114771443922},{160,28,24359335,236891895754},
 {200,28,1235780,783319892459},{240,28,2162940,2056594578207},
 {300,30,4278680,7503959123338}};
 for(auto &x:P)if(!only||only==x[0])path(x[0],x[1],x[2]);
 for(auto &x:M)if(!only||only==x[0])mitm(x[0],x[1],x[2],x[3]);
}
