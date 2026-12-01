// Directed fixed-point proof of finite parameter inequalities.  Every operation
// rounding a positive upper bound rounds UP; exp(-w) uses a lower Taylor sum.
#include <cstdint>
#include <iostream>
#include <algorithm>
#include <cassert>
using U=uint64_t; using W=__uint128_t;
constexpr U S=1000000000ULL;
U ceildiv(W x,U y){assert(y);return (x+y-1)/y;}
U rat(U n,U d=1){return ceildiv(W(n)*S,d);}
U mul(U x,U y){return ceildiv(W(x)*y,S);}
U divi(U x,U y){return ceildiv(W(x)*S,y);}
U power(U x,int n){U p=S;while(n){if(n&1)p=mul(p,x);n>>=1;if(n)x=mul(x,x);}return p;}
U powdown(U x,int n){U p=S;while(n){if(n&1)p=W(p)*x/S;n>>=1;if(n)x=W(x)*x/S;}return p;}
U expneg(U x){U a=S,sum=S;for(U i=1;i<=45;++i){a=W(a)*x/(S*i);sum+=a;}return divi(S,sum);}
U twoneg(int b){if(b<=0)return S;if(b>=40)return 1;return ceildiv(S,U(1)<<b);}
int main(int argc,char**argv){
 int start=argc>1?atoi(argv[1]):180,stop=argc>2?atoi(argv[2]):1999,block=argc>3?atoi(argv[3]):10;
 U maxbound=0;long long rows=0;int maxN=0,maxt=0,maxk=0;
 const U g=rat(7,3),h=2*S;
 for(int lo=start;lo<=stop;lo+=block){int hi=std::min(lo+block-1,stop);int jm=3*(lo+2)/11-1,jM=(hi+1)/2-2,m=jm+1;
  assert(jm>=3);assert(4*m>=lo);
  U pref=mul(S+rat(3,m),mul(S+rat(2,m),rat(hi-m,U(m)*(hi+1))));
  int tmax=std::min(359,jM+1);
  for(int k=0;k<350;++k){U wl=rat(k,50),wu=rat(k+1,50),a=expneg(wl);
   if(W(a)*hi<=3*S)continue;
   for(int t=3;t<=tmax+(jM+1<359);++t){U r=S+a,C=0,c=0,B=0;
    U wsum=wu;if(t<=tmax){wsum=std::min(wu,U(t)*(S-powdown(S-ceildiv(wu,U(t)*1000),1000)));}
    for(int rep=0;rep<4;++rep){
     C=2*g+ceildiv(W(2)*((jm+2)*r+4*h),jm-2);
     U y=ceildiv(mul(C,wsum)+g+S,jm),p=y>=S?S:divi(S,2*S-y);
     c= t>jM+1||2*t>hi?0:std::min({rat(2,3),power(p,t),twoneg(std::max(0,3*t-hi))});
     U ch= t<=jm?U(t)*(g+ceildiv(W(jm+2)*r+h+W(g)*t,jm+1-t)):U(jM+1)*S;
     B=mul(std::min(ch,U(jM+1)*S),c);
     U d=mul(a,std::min(S,ceildiv(mul(C,wsum)+B,m)));r=std::min(r,S+d);
    }
    U d=mul(C,wsum)+B;
    U z=divi(mul(mul(pref,a),mul(d,d)),S-c);
    U trivial=mul(mul(S+rat(3,m),a),rat(U(hi+2)*(hi+2),4ULL*(hi+1)));
    z=std::min(z,trivial);
    if(z>maxbound){maxbound=z;maxN=lo;maxt=t;maxk=k;}
    ++rows;
    if(z>=S){std::cerr<<"FAIL lo="<<lo<<" hi="<<hi<<" t="<<t<<" w-bin="<<k<<" bound="<<z<<"\n";return 1;}
   }
  }
 }
 std::cout<<"N="<<start<<".."<<stop<<" interval rows="<<rows<<" max upper="<<maxbound<<"/"<<S<<" at block "<<maxN<<", t="<<maxt<<", w-bin="<<maxk<<" PASS\n";
}
