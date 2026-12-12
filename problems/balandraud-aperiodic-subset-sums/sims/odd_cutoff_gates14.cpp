// Independent finite gate replay for the mixed odd-order BGGH cutoff chain.
// Structural gates 57<=M<10000; later implications only for M>1125.
// All arithmetic exact, including integer square roots and quadratic minima.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <vector>
using I=std::int64_t;
I rt(I x){assert(x>=0);I l=0,r=x+1;while(r-l>1){I m=l+(r-l)/2;if(m<=x/m)l=m;else r=m;}return l;}
I F(I m){return 1+(m+1)*(m+1)/4;}
I T(I s){return s*(s+1)/2;}
I Q(I c,I b){c=std::max(I(0),c);assert(b>=1);I t=c/b,r=c%b;return 1+(b-r)*(F(t)-1)+r*(F(t+1)-1);}
I cap(I M,I h,I m){I B=std::min(h-1,(F(m)-1)/(M/h));assert(B>=1);return rt(4*B-1)-1;}
bool pay(I M,I h,I m,I a,I z){I q=M/h;return z>=q||q*F(a)+(h-F(a))*z>=F(m);}
constexpr int MAX=160000;
std::vector<int> ds[MAX],ps[MAX];
I basecap(I h){I L=h;for(I l:ps[h])L=std::min(L,l==3?h/3+1:h/l*rt(4*l-5));return L;}
I projection(I h,I m,I c,I a,bool sign,bool directional=true){
 c=std::max(I(0),c);I L=basecap(h);if(h==5&&a==2)L=2;
 I z=Q(c,sign?(L+1)/2:L);
 for(I l:ps[h]){
  I excess=l==3?(h==3&&a?0:1):l-2;
  if(l!=3&&(!directional||m<8*(l-1)))continue;
  I e=std::min(c,excess),b=h/l;
  if(sign)b=(b+1)/2;
  z=std::max(z,Q(c-e,b)+e);
  if(!sign)z=std::max(z,Q(c,h/l+e));
 }
 return z;
}
I budget(I h,I m,I c,I a,I den){
 c=std::max(I(0),c);I L=basecap(h);if(h==5&&a==2)L=2;I z=Q(c,L);
 for(I l:ps[h]){
  if(l!=3&&(den==5||m<10*(l-1)))continue;
  I e=std::min(c,l==3?(h==3&&a?0:1):l-2);
  z=std::max({z,Q(c-e,h/l)+e,Q(c,h/l+e)});
 }
 return z;
}
I amax(I M,I h,I m){I a=cap(M,h,m);if(ps[h].size()==1&&ps[h][0]==h)a=std::min(a,(rt(8*h-15)-1)/2);return a;}
I mlo(I M){I m=1;while(2*F(m)<=M+1)++m;return m;}
I pow2(I a){return I(1)<<std::min(a,I(30));}
I boundball(I U,I c,I y){I b=std::min(y,U-y),alpha=y-F(c-1),total=0;assert(alpha>=0);
 for(I j=1,rem=U-1;rem>0;++j){I n=std::min(2*c,rem);total+=n*std::min(j*alpha,b);rem-=n;}return total;}
I rows[12]={};
void require(bool ok,const char*tag,I M,I m,I h,I a,I s=0){if(!ok){std::printf("FAIL %s M=%lld m=%lld h=%lld a=%lld s=%lld\n",tag,(long long)M,(long long)m,(long long)h,(long long)a,(long long)s);std::fflush(stdout);std::abort();}}
void small(){
 for(I M=57;M<10000;M+=6){
  if(ps[M].size()<2)continue;
  I k=rt(M),m0=mlo(M),mmax=rt(4*M-5);
  for(I m=m0;m<=mmax;++m){
   ++rows[0];
   for(I h:ds[M])if(h>1&&h<M){
    I a0=cap(M,h,m),q=M/h;
    for(I a=0;a<=a0;++a){
     if(h%3==0){
      if(a>=1&&m-a>=2){++rows[1];require(pay(M,h,m,a,std::max(I(1),Q(m-a,h)-2)),"E3 occupied",M,m,h,a);}
      if((h!=3||a==0)&&m-a>=3){++rows[1];require(pay(M,h,m,a,Q(m-a-2,h)),"E3 triple",M,m,h,a);}
      if((h!=3||a==0)&&m-a>=4){++rows[1];require(pay(M,h,m,a,Q(m-a-4,2*h/3)),"E3 doubles",M,m,h,a);}
     }
     if(M%5==0&&h%5==0&&cap(M,5,m)>=2&&a>=2&&(h!=5||a==2)){
      I b=3*h/5;if(h%3==0)b=std::min(b,h/3+1);
      ++rows[2];require(pay(M,h,m,a,Q(m-a-2,b)),"adaptive five",M,m,h,a);
     }
     for(I den:{5,4}){++rows[3];I c=m-a-m/den;require(pay(M,h,m,a,budget(h,m,c,a,den)),"extraction budget",M,m,h,a,den);}
    }
    if(M<=1125)continue;
    if(h%9==0){
     for(I a=0;a<=cap(M,9,m);++a){I t=a+2*std::max(I(9)-F(a),I(3));if(t<=m/4)continue;
      for(I ap=a;ap<=(h==9?a:a0);++ap){++rows[4];I z=projection(h,m,m-ap-t,ap,false);require(pay(M,h,m,ap,z),"E9",M,m,h,ap,t);}
     }
    }
    if(q==3)continue;
    I A=amax(M,h,m);
    if(q>=5&&h>=5){
     for(I s=std::max(I(1),m/2-1);s<=std::min(k-1,(m+1)/2);++s){
      for(I a=0;a<=std::min(A,s);++a){
       ++rows[5];I z=projection(h,m,s-a,a,true);
       if(z>=q||a==0)continue;
       I B=h+1;
       for(I dd:ds[h])if(dd>1&&pow2(a)>dd/2){
        I rr=1;while(pow2(rr)<=dd/2)++rr;
        I bd=(dd+1)/2;
        if(ps[dd].size()==1&&ps[dd][0]==dd)bd=std::max(bd,T(rr)+1);
        if(rr>=3)bd=std::max(bd,rr+4);
        B=std::min(B,h/dd*bd);
       }
       if(B==h+1)continue;
       I C=F(a);if(ps[h].size()==1&&ps[h][0]==h)C=std::max(C,T(a)+1);if(a>=3)C=std::max(C,a+4);
       require(z*std::max(B,C)>=T(s)+1,"strong triangle",M,m,h,a,s);
      }
     }
    }
    if(m>=2*k-1){
     for(I a=0;a<=A;++a){++rows[6];I z=projection(h,m,k-1-a,a,true);require(2*z>=q+2,"endpoint overlap",M,m,h,a);
      if(h>=5&&M==k*k+k+1&&k%2==1&&q>=13){++rows[7];require(z>=q,"proper direction full",M,m,h,a);}
     }
    }
   }
   if(M<=1125)continue;
   for(I p:ps[M])if(p>=5){++rows[8];require(m/2-1>cap(M,M/p,m),"generation",M,m,M/p,0);}
   if(m>=2*k-1)for(I h:ds[M])if(h>1&&h<M){I A=amax(M,h,m),L=basecap(h);
    for(I s=k;s<=k+1&&s<=m;++s){I e=std::max(I(2),2*((s-A+L-1)/L));++rows[9];require(e*h>2*s+2,"envelope",M,m,h,A,s);}
   }
  }
  if(M<=1125)continue;
  I U=M/3;
  for(I c=m0/2-2;c<=k-2;++c){
   I s=c+1,lo=std::max(m0,2*c+1),hi=std::min(mmax,2*c+5);if(lo>hi)continue;
   I target=(T(s)+2)/2;
   for(I y=F(c);y<target;++y){++rows[10];require(boundball(U,c,y)<y*(U-y),"faithful line",M,hi,3,c,y);}
   for(I n:ds[U])if(n>1&&n<c){
    ++rows[11];I h=3*n,j=(c-1)/n,a=std::min((n-1)/2,cap(M,h,hi)-1);I v=a+j*n;
    if(n%3==0)v=std::min(v,a+j*(n/3)+7);
    for(I l:ps[n])if(l>=5){v=std::min(v,a+j*(h/l)*rt(4*l-5));if(lo>=8*(l-1))v=std::min(v,a+j*(h/l)+l-2);
     I b=j*(h/l),tt=std::min(lo/4,c-a);assert(b>0&&tt>=0);
     I u=tt/b,r=tt%b,weight=(b-r)*(u*u/4)+r*((u+1)*(u+1)/4);if(weight>=l-1)v=c-1;
    }
    if(v<c)continue;
    for(I N:ds[U])if(N<U&&N%n==0){
     I ap=std::min({(N-1)/2,cap(M,3*N,hi)-1,c});if(N==n)ap=std::min(ap,a);
     I q=U/N;if(q==3||q==5||q==7)ap=std::min(ap,c-(q+1));
     if(ap<0)continue; // robust split itself excludes this origin profile
     I z=std::max(I(1),Q(c-ap,N)-2);require(z>=q||N*z+1>=target,"nonfaithful line",M,hi,N,ap,c);
    }
   }
  }
 }
 std::printf("small rows");for(I n:rows)std::printf(" %lld",(long long)n);std::puts(" PASS");
}
I fd(I a,I b){assert(b>0);return a>=0?a/b:-((-a+b-1)/b);}
I minpoly(I A,I B,I C,I lo,I hi){auto val=[&](I s){return A*s*s+B*s+C;};I x=std::min(val(lo),val(hi));if(A>0){I r=fd(-B,2*A);for(I y:{r,r+1})if(y>=lo&&y<=hi)x=std::min(x,val(y));}return x;}
I highproj(I c,I h,I l,I m){c=std::max(I(0),c);I L=l==3?h/3+1:h/l*rt(4*l-5),z=Q(c,(L+1)/2);if(m>=8*(l-1)){I e=std::min(c,l-2);z=std::max(z,Q(c-e,(h/l+1)/2)+e);}return z;}
bool hightri(I h,I l,I m,I a,I lo,I hi){if(lo>hi)return true;I B=(h+1)/2;
 for(I mode:{0,1}){if(mode&&m<8*(l-1))continue;I e=mode?l-2:0,L=l==3?h/3+1:h/l*rt(4*l-5),b=mode?(h/l+1)/2:(L+1)/2,d=a+e;if(d>=lo)continue;
  if(minpoly(B-2*b,2*b*B-2*B*d-2*b,4*b*B*(1+e)+B*d*d-2*b*B*d-4*b,lo,hi)>=0)return true;
 }return false;}
void high(){
 I orders=0,divrows=0,coarse=0,refine=0,faith=0,endpoint=0;
 for(I M=10005;M<MAX;M+=6){
  if(ps[M].size()<2)continue;
  ++orders;I k=rt(M),m0=mlo(M),mmax=rt(4*M-5);assert(m0>=140);
  for(I h:ds[M])if(h>=5&&h<M&&M/h>=5){
   ++divrows;I l=ps[h][0],q=M/h,A=amax(M,h,mmax),lo=m0/2-1;
   if(highproj(lo-A,h,l,m0)<q&&!hightri(h,l,m0,A,lo,k-1)){
    ++refine;for(I m=m0;m<=mmax;++m){I a=amax(M,h,m),s0=m/2-1;if(s0>k-1)continue;
     ++coarse;require(highproj(s0-a,h,l,m)>=q||hightri(h,l,m,a,s0,k-1),"high strong triangle",M,m,h,a,s0);}
   }
   I a=amax(M,h,std::min(2*k+1,mmax));++endpoint;require(highproj(k-1-a,h,l,2*k-1)>=q,"high full endpoint",M,mmax,h,a);
  }
  for(I c=m0/2-2;c<=k-2;++c){I lo=std::max(m0,2*c+1),hi=std::min(mmax,2*c+5);if(lo>hi)continue;
   for(I n:ds[M/3])if(n>1&&n<c){++faith;I h=3*n,j=(c-1)/n,a=cap(M,h,hi)-1,v=a+j*n;
    if(n%3==0)v=std::min(v,a+j*(n/3)+7);
    for(I l:ps[n])if(l>=5){v=std::min(v,a+j*(h/l)*rt(4*l-5));if(lo>=8*(l-1))v=std::min(v,a+j*(h/l)+l-2);
     I b=j*(h/l),t=std::min(lo/4,c-a);assert(b>0&&t>=0);I u=t/b,r=t%b;
     if((b-r)*(u*u/4)+r*((u+1)*(u+1)/4)>=l-1)v=c-1;
    }
    require(v<c,"high faithfulness",M,hi,n,a,c);
   }
  }
 }
 std::printf("high orders=%lld divisors=%lld refined_profiles=%lld refined_rows=%lld endpoints=%lld faithfulness=%lld PASS\n",(long long)orders,(long long)divrows,(long long)refine,(long long)coarse,(long long)endpoint,(long long)faith);
}
int main(){for(int i=1;i<MAX;++i)for(int j=i;j<MAX;j+=i)ds[j].push_back(i);for(int i=2;i<MAX;++i)if(ds[i].size()==2)for(int j=i;j<MAX;j+=i)ps[j].push_back(i);small();high();}
