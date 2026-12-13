// Diagnostic for the exact subcritical leaf-PA ordinary-degree phase diagram.
// g++ -std=c++17 -O3 leafpa_subcritical101.cpp -o leafpa101; ./leafpa101 6000
#include <algorithm>
#include <cassert>
#include <cmath>
#include <cstdlib>
#include <iomanip>
#include <iostream>
#include <vector>
using namespace std;
using R = long double;
R lambda(R a){return (1+sqrtl(1+4*a*a))/2;}
R mu(R a){return lambda(a)-a*(a-1)/2;}
R threshold(){R lo=3,hi=4;for(int i=0;i<80;i++){R m=(lo+hi)/2;if(mu(m)>0)lo=m;else hi=m;}return (lo+hi)/2;}
int main(int argc,char** argv){
 int N=argc>1?atoi(argv[1]):6000;
 R pi=acosl(-1.L), Astar=threshold();
 cout<<setprecision(16)<<"threshold "<<Astar<<" mu "<<mu(Astar)<<"\n";
 vector<R> pars={1.2L,1.5L,2.L,2.5L,3.L,Astar,3.5L,4.L,5.L,10.L};
 for(R a:pars){
  R c=(a+1)/2,d=(a-1)/2,lam=lambda(a),m=mu(a),z=c*c/a,h=1/c+1/d,C=2*a*pi*pi/(c*c*c*d),rho=z;
  int regime=(fabsl(m)<1e-14L?0:(m>0?1:-1));
  if(regime<0){R g=-m/a;rho=(c*c-g*g)/a;}
  vector<R> p(N+1),q(N+1);p[0]=lam/(lam+a);
  cout<<"a="<<a<<" regime="<<regime<<" radius="<<rho<<"\n";
  for(int b=1;b<=N;b++){
   R sum=0;R next=0;
   for(int l=b;l>=0;l--){R incoming=l>0?rho*(l-1+a)*p[l-1]:0;R out=(incoming+a*(l+1)*next)/(lam+(1+a)*l+a);q[l]=out;sum+=out;next=out;}
   swap(p,q);
   if(b==100 || b==500 || b==1000 || b==2000 || b==4000 || b==N){
    R logpred;
    if(regime>0){R s=powl(2*pi*pi*b/(m*c*c),1.L/3),logK=logl(lam)-lgammal(a)+a*logl(C)+m*h+.5L*logl(2*pi/(3*m));logpred=logK+(a-1)*logl(b)+(.5L-3*a)*logl(s)-1.5L*m*s;}
    else if(regime==0){R logK=logl(lam)+lgammal(a/2)+a*logl(a)-logl(2*sqrtl(pi)*c)-a*logl(d);logpred=logK-(a+1)/2*logl(b);}
    else {R g=-m/a, AA=(1+(c-rho)/g)/2;logpred=logl(lam)+logl(2*g/(a*a*rho))-a*logl(AA);}
    cout<<"  b="<<b<<" ratio="<<expl(logl(sum)-logpred)<<" scaled_mass="<<sum<<"\n";
   }
  }
 }
}
