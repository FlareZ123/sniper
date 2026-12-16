// Floating-point diagnostic; compile g++ -std=c++17 -O3 and run with argument 6000.
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <algorithm>
using namespace std;
using R=long double;
R lambda(R a){return .5L+sqrtl(a*a+.25L);}
R mu(R a){return lambda(a)-a*(a-1)/2;}
int main(int argc,char**argv){
 int bmax=argc>1?atoi(argv[1]):6000;
 R lo=3,hi=4;for(int i=0;i<100;i++){R m=(lo+hi)/2;if(mu(m)>0)lo=m;else hi=m;}
 R ac=(lo+hi)/2;
 vector<R> pars={1.5L,2.L,2.5L,3.L,ac,3.5L,4.L,5.L,10.L};
 for(R a:pars){
 R la=lambda(a),c=(a+1)/2,d=(a-1)/2,z=c*c/a,g=std::max(0.L,-mu(a)/a),rho=(c*c-g*g)/a;
 R p=(mu(a)>=0?c/a:rho/(c+g));
 R bcoef=(mu(a)>0?mu(a)/c:0);
 R mm=a*p/(1-p)+bcoef*p/powl(1-p,2),vv=a*p/powl(1-p,2)+bcoef*p*(1+p)/powl(1-p,3);
 R p0=powl(1-p,a)*expl(-bcoef*p/(1-p));
 vector<R> v(bmax+2),u(bmax+2);v[0]=la/(la+a);
 for(int b=1;b<=bmax;b++){
  R sum=0,m1=0,m2=0;
  for(int l=b;l>=0;l--){R s=l?(l-1+a)*rho*v[l-1]:0;s+=a*(l+1)*u[l+1];u[l]=s/(la+a+(1+a)*l);sum+=u[l];m1+=u[l]*l;m2+=u[l]*l*l;}
  if(b==bmax)printf("a=%.12Lf mean=%.8Lf pred=%.8Lf var=%.8Lf pred=%.8Lf p0=%.8Lf pred=%.8Lf\n",a,m1/sum,mm,m2/sum-powl(m1/sum,2),vv,u[0]/sum,p0);
  swap(u,v);u[b+1]=0;
 }
 }
 for(R k:{-3.L,-1.L,0.L,1.L,3.L}){
  R lo=2.5,hi=4.5;for(int i=0;i<100;i++){R m=(lo+hi)/2;if(mu(m)*sqrtl(bmax)>k)lo=m;else hi=m;}R a=(lo+hi)/2,la=lambda(a),c=(a+1)/2,z=c*c/a,C0=c-z;
  vector<R> v(bmax+2),u(bmax+2);v[0]=la/(la+a);
  for(int b=1;b<=bmax;b++){
   R sum=0;
   for(int l=b;l>=0;l--){R s=l?(l-1+a)*z*v[l-1]:0;s+=a*(l+1)*u[l+1];u[l]=s/(la+a+(1+a)*l);sum+=u[l];}
   if(b==bmax)printf("window kappa=%+.3Lf a=%.12Lf I_b=%.12Lf\n",k,a,sum*powl((R)b,(a+1)/2)*powl(C0,a)/la);
   swap(u,v);u[b+1]=0;
  }
 }
}
