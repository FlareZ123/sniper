#include <cassert>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <algorithm>
using I=int64_t;
using U=uint64_t;
template<U P> U check(I s,I delta,I r){
  I a=s-2*r;
  U pre=1,cur=(U(delta)%P)*(U(2*a+1)%P)%P;
  for(I j=1;j<r;j++){
    U l=U(2*j+2*a+1)%P;
    U n=U(j)%P*(U(j+2*a)%P)%P*(U(s-j+1)%P)%P*(U(j+2*a+s+1)%P)%P;
    U nxt=((U(delta)%P)*l%P*cur%P+P-n*pre%P)%P;
    pre=cur;cur=nxt;
  }
  return cur;
}
int main(int argc,char**argv){
  I R=argc>1?std::atoll(argv[1]):1000;
  assert(1<=R && R<=10000);
  I n=0,second=0,maxz=0;
  for(I r=1;r<=R;r++){
    for(I x=1;x<=8*r;x++){
      I low=-6*(r-1)/x, high=8*r/x+8*r/(x*x*x)+1;
      for(I t=low;t<=high;t++){
        I T=8*x+t;
        if(T<=2*x)continue;
        I d2=T*t+12*(r-1);
        if(d2<=0)continue;
        I d=std::sqrt((long double)d2);
        while((d+1)*(d+1)<=d2)d++;
        while(d*d>d2)d--;
        if(d*d!=d2 || (T-d)%2)continue;
        I y=(T-d)/2,z=(T+d)/2;
        if(!(x<y && y<z))continue;
        I A=x*y+1,B=x*z+1,C=y*z+1,s=A+B,delta=B-A;
        assert(2*s-C==3*r);
        if(s<2*r || (__int128)delta*delta>(__int128)8*r*s)continue;
        n++;maxz=std::max(maxz,z);
        if(!check<1000000007ULL>(s,delta,r)){
          second++;
          if(!check<998244353ULL>(s,delta,r)){
            std::printf("UNRESOLVED r=%lld x=%lld y=%lld z=%lld\n",(long long)r,(long long)x,(long long)y,(long long)z);return 1;
          }
        }
      }
    }
    if(r%100==0){std::printf("r=%lld finite=%lld second=%lld maxz=%lld\n",(long long)r,(long long)n,(long long)second,(long long)maxz);std::fflush(stdout);}
  }
  std::printf("PASS R=%lld finite=%lld second=%lld maxz=%lld\n",(long long)R,(long long)n,(long long)second,(long long)maxz);
}
