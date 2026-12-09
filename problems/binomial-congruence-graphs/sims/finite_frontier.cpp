// Enumerate all remaining effective exponents, retaining only systems not
// excluded by analytic star tests. The retained systems require Horn checks.
#include <algorithm>
#include <iostream>
#include <numeric>
#include <vector>
#include <cstdint>
#include <cstdlib>
using I=int64_t;
I upper(int k){return k%2?5LL*k*k-2*k-2:5LL*k*k-k-1;}
I mod(I n,I m){I r=n%m;return r<0?r+m:r;}
I inverse(I a,I m){for(I x=0;x<m;x++)if(mod(a*x,m)==1%m)return x;std::abort();}
bool star2(I U,I V,I r,I t,I L){I d=V-U;
 return (d>=2*r-2*t+2&&d<=2*r-2*L+2*t&&V<=2*r) ||
    (d>0&&d+L+std::max<I>(0,U-r)<2*t);
}
bool star3(I U,I V,I r,I t,I L){I z=U-V;
 return 3*L<=5*t-2 && U<=2*r+t-1 && V<=3*t+r-L-2 &&
      z>=L+r-3*t+2 && z<=r+3*t-2*L-1;
}
bool star4m(I U,I V,I r,I t,I L,int m){
 return std::max(U,V)<=2*m*r+2*m*t-2*m && std::abs(U-V)<=m*(4*t-2*L-2);
}
bool impossible(I D,I a,I b,I g,I A,I B,I inv,I r,I t){
 // The unique nonnegative representation with v<A determines a zero edge.
 I h=0, L=r, nAux=0;
 if(D%g==0){
  I E=D/g,v=mod(E*inv,A),u=(E-B*v)/A;
  if(u>=0){
   if(u>=v||u>=A||v>=A)return true;
   I d=v-u;
   h=(b-a)*d;nAux=4;
   if(u+d*(v/d)>=A)return true;
   I P=r/d,Q=(A-1-r)/d;
   L=std::min({r,(Q+1)*d,A-P*d});
   if(L<t)return true;
  }
 }
 for(int n: {2,3,4,8,12}) for(int j=0;j<=nAux;j++){
   I val=(n-1)*D+j*h;
   if(val%g)continue;
   I X=val/g,v=mod(X*inv,A),u=(X-B*v)/A;
   // Every representation is (u+mB,v-mA). A bounded subset is enough
   // for this filter: any detected loop is valid, survivors go to Horn.
   for(int m=-2;m<=n+3;m++){
     I U=u+m*B,V=v-m*A;
     if(n==2&&(star2(U,V,r,t,L)||star2(V,U,r,t,L)))return true;
     if(n==3&&(star3(U,V,r,t,L)||star3(V,U,r,t,L)))return true;
     if(n>=4&&star4m(U,V,r,t,L,n/4))return true;
   }
 }
 return false;
}
int main(int argc,char**argv){int lo=argc>1?atoi(argv[1]):5,hi=argc>2?atoi(argv[2]):20;
 for(int k=lo;k<=hi;k++){
  I t=k-1,W=upper(k);uint64_t systems=0,stars=0,survivors=0,noncanonical=0;
  // Include D=W in order to classify any potential extremizers, not only lower bounds.
  for(I b=k+1;b*t<=W;b++)for(I a=k;a<b&&a*(t-1)+b*t<=W;a++){
   I g=std::gcd(a,b),A=a/g,B=b/g;
   if(A<k)continue;
   I inv=inverse(B,A);
   for(I D=a*(t-1)+b*t;D<=W;D++){
    // Universal lower bound and scaled bound if g divides D.
    if(D<4*t*t-t||D%g==0&&D/g<4*t*t-t)continue;
    systems++;
    I rr=std::min(A-1,(D-a*(t-1))/b);
    bool found=false;std::vector<I> allowed;
    for(I r=t;r<=rr;r++){
      stars++;
      if(!impossible(D,a,b,g,A,B,inv,r,t)){found=true;allowed.push_back(r);}
    }
    if(found){survivors++;bool canonical=(D==W&&a==2*k&&b==2*(k+1)&&allowed.size()==1&&allowed[0]==t);if(!canonical)noncanonical++;
      std::cout<<k<<' '<<D<<' '<<a<<' '<<b;for(I r:allowed)std::cout<<' '<<r;std::cout<<'\n';
    }
   }
  }
  std::cerr<<"k="<<k<<" systems="<<systems<<" stars="<<stars<<" survivors="<<survivors<<" noncanonical="<<noncanonical<<'\n';
 }
}
