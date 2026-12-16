// Floating-point diagnostic. Compile with g++ -O3 -std=c++17.
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <vector>
using namespace std;
using R=long double;
int main(int argc,char**argv){
 int bmax=argc>1?atoi(argv[1]):6000;R e=powl((R)bmax,-1.L/3);
 for(R k:{-4.L,-2.L,-1.L,0.L,1.L,2.L,4.L}){
  R a=1+k*e,la=.5L+sqrtl(a*a+.25L);if(a<=0)continue;
  vector<R> v(bmax+2),u(bmax+2);v[0]=la/(la+a);
  for(int b=1;b<=bmax;b++){
   R sum=0,m1=0,m2=0;
   for(int l=b;l>=0;l--){R s=l?(l-1+a)*v[l-1]:0;s+=a*(l+1)*u[l+1];u[l]=s/(la+a+(1+a)*l);sum+=u[l];m1+=u[l]*l;m2+=u[l]*l*l;}
   if(b==bmax)printf("%.2Lf %.12Lf %.12Lf %.12Lf %.12Lf\n",k,a,logl(sum),(m1/sum)*e*e,(m2/sum-powl(m1/sum,2))/bmax);
   swap(u,v);u[b+1]=0;
  }
 }
}
