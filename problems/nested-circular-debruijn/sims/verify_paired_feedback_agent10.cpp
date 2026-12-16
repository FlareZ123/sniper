// Exact, standalone replay: g++ -O3 -std=c++17 verify_paired_feedback_agent10.cpp -o replay
// ./replay < paired_feedback_agent10.cert
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using U=uint32_t;
int main(){
 int n,last=1; U c,k,t;
 while(std::cin>>n>>c>>k){
  assert(n==last+1 && n<=30); last=n;
  U m=U(1)<<n, mask=(m>>1)-1;
  std::vector<bool> toggle(m>>1), seen(m);
  auto base=[&](U x){return ((x<<1)&(m-1))|((x>>(n-1))^((x>>(n-2))&1)^U((x&mask)==0));};
  for(U j=0;j<k;j++){
   assert(std::cin>>t); assert(t<=mask && t<(mask^t));
   assert(!toggle[t]&&!toggle[mask^t]);
   toggle[t]=toggle[mask^t]=true;
  }
  U count=0;
  for(U x=0;x<m;x++)if(!seen[x]){
   ++count; U y=x;
   do{assert(!seen[y]);seen[y]=true;y=base(y);}while(y!=x);
  }
  assert(count==c && c==2*k+1);
  auto f=[&](U x){return base(x)^U(toggle[x&mask]);};
  for(int i=1;i<=n;++i){U r=((U(1)<<i)-1)<<(n-i);assert(!toggle[r&mask] && f(r)==((r<<1)&(m-1)));}
  assert(!toggle[0] && f(0)==1);
  U x=0,l=0;do{x=f(x);++l;}while(x&&l<=m);
  assert(x==0 && l==m);
  assert((f(0)^1)==0 && (f(m-1)^1)==m-1);
  x=1;l=0;do{x=f(x)^1;++l;assert(x && x!=m-1);}while(x!=1&&l<=m);
  assert(x==1 && l==m-2);
  std::cout<<"n="<<n<<" initial="<<c<<" switches="<<2*k<<" H="<<m<<" g_nonconstant="<<l<<" PASS\n";
 }
 assert(std::cin.eof() && last>=25);
}
