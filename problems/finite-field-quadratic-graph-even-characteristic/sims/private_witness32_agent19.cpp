#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
using U=uint32_t;using L=uint64_t;constexpr L M=0x10000008dULL,N=1ULL<<32;
U mul(U a,U b){U z=0;while(b){if(b&1)z^=a;b>>=1;bool high=a>>31;a<<=1;if(high)a^=U(M);}return z;}
U power(U a,L k){U z=1;while(k){if(k&1)z=mul(z,a);a=mul(a,a);k>>=1;}return z;}
L gcd(L a,L b){while(b){while(a&&__builtin_clzll(a)<=__builtin_clzll(b))a^=b<<(__builtin_clzll(b)-__builtin_clzll(a));L t=a;a=b;b=t;}return a;}
U tr(U a,unsigned d){U z=0;for(unsigned i=0;i<32;i+=d){z^=a;for(unsigned j=0;j<d;++j)a=mul(a,a);}return z;}
int main(){assert(power(2,N)==2&&gcd(power(2,1<<16)^2,M)==1);U r=1;for(U a=2;r==1;++a)r=power(a,(N-1)/5);assert(power(r,5)==1);U b=r^power(r,N-2),u=1905;std::cout<<std::hex<<"M="<<M<<" r="<<r<<" b="<<b<<std::endl;std::vector<U> rp(5,1);for(int i=1;i<5;++i)rp[i]=mul(rp[i-1],r);for(unsigned i=1;i<=1000000;++i){u^=u<<13;u^=u>>17;u^=u<<5;bool ok=true;for(U ri:rp){U w=mul(u,ri);if(w==1){ok=false;break;}U a=tr(power(1^w,N-2),4);if((a^mul(a,a))!=1){ok=false;break;}}if(!ok)continue;std::cout<<"u="<<u<<" attempts="<<std::dec<<i<<std::hex<<std::endl;std::vector<U> xs;std::set<U> C;for(U ri:rp){U w=mul(u,ri),x=mul(w^power(w,N-2),power(b,N-2));xs.push_back(x);for(U rj:rp)C.insert(mul(x,rj));}assert(C.size()==25);for(U x:C){bool active=false;for(U y:xs)if(x==y)active=true;assert((tr(power(mul(b,x),N-2),1)==0)==active);}for(unsigned j=0;j<5;++j){U x=xs[j],y=xs[(j+1)%5];assert(x!=y&&(mul(x,x)^mul(b,mul(x,y))^mul(y,y))==1);}std::cout<<"cycle:";for(U x:xs)std::cout<<" "<<x;std::cout<<"\ncomponent:";for(U x:C)std::cout<<" "<<x;std::cout<<"\nPASS\n";return 0;}assert(false);}
