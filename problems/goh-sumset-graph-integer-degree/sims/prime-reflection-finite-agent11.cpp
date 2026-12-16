#include <algorithm>
#include <cassert>
#include <cmath>
#include <iostream>
using namespace std;
using I=long long; using W=__int128_t;
bool prime(int p){for(int i=2;i*i<=p;i++)if(p%i==0)return false;return true;}
bool energy(int p,int c,int d,int u){
 if(u<d || u>=p) return false;
 int a=max(1,2*d-u);
 if(a>c || I(p-1)*a>I(c)*(c-1))return false;
 I E=I(c)*c*(c+a)-I(p)*a*c;
 I t=max(I(0),I(c)*(I(p)*d-I(u)*c));
 return (W(p)*E-W(c)*c*c*c)*u*(p-u)>=W(t)*t;
}
int main(int argc,char**argv){int N=argc>1?atoi(argv[1]):1000;I cnt=0,nn[2]={},res[2]={};for(int p=29;p<N;p+=2){if(!prime(p))continue;int m=(p+1)/2;I f=0,q=1;for(int e=1;e<=m/3;e++){I z=I(e)*(m-2*e),r=p-2*e;if(z*q>f*r){f=z;q=r;}}
 for(int c=2;c<p;c++)for(int d=1;d<=min(c-1,43*c/100);d++){
  ++cnt;int g=c-d;
  int lo=d;
  int k=int(sqrt(double(c)*g));while(I(k+1)*(k+1)<=I(c)*g)++k;while(I(k)*k>I(c)*g)--k;
  for(int j:{max(1,k),min(c,k+1),max(1,min(c,2*c-p))})lo=max(lo,min(p,2*c-j)-c*g/j);
  for(int mode=0;mode<2;mode++){
   if(mode==0 && (c>(p-1)/2||40*d>17*c))continue;
   int l=lo,r=p-c; if(l>r)continue;
   auto pass=[&](int u){if(mode==0){return I(u)*(2*c-max(0,2*d-u))>=2LL*c*d;}else{return energy(p,c,d,u);}};
   if(!pass(r))continue;while(l<r){int u=(l+r)/2;if(pass(u))r=u;else l=u+1;}
   int s=p-l; if(s<=c)continue;
   ++nn[mode];
   bool fail=false;
   for(int S:{s,s-1}){if(S<=c)continue;int b=(S-c+1)/2;
    if(I(b)*d*q>=f*S){fail=true;if(res[mode]<100)cout<<"res "<<mode<<" "<<p<<" "<<b<<" "<<c<<" "<<d<<" "<<S<<" "<<p-S<<" "<<f<<"/"<<q<<"\n";}
   }
   if(fail)++res[mode];
  }
 }
}cerr<<"pairs="<<cnt<<" retained="<<nn[0]<<","<<nn[1]<<" residual="<<res[0]<<","<<res[1]<<"\n";return (res[0]||res[1])?1:0;}
