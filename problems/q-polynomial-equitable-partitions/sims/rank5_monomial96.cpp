// Complete enumeration of undirected nonempty orbital masks on the D5 orbit.
// First generate Rank5D5Tables.h with rank5_monomial96.py.
#include <cassert>
#include <cstdio>
#include <numeric>
#include <initializer_list>
#include "Rank5D5Tables.h"
int isqrt(int n) { int lo=0, hi=1; while(hi*hi<=n) hi*=2; while(hi-lo>1){int m=(lo+hi)/2;if(m*m<=n)lo=m;else hi=m;}return lo; }
int main(){
 int t[4]={},b[9]={},q[3]={}; unsigned prev=0;
 long long c1=0,c2=0,c3=0,c4=0;
 for(unsigned v=1;v<(1u<<20);v++){
   unsigned mask=v^(v>>1),delta=mask^prev;prev=mask;int bit=__builtin_ctz(delta),sign=(mask&delta)?1:-1;
   for(int i=0;i<4;i++)t[i]+=sign*T[bit][i];for(int i=0;i<9;i++)b[i]+=sign*B[bit][i];for(int i=0;i<3;i++)q[i]+=sign*Q[bit][i];
   if(!t[1]||!t[2])continue;
   int disc=(t[0]-t[3])*(t[0]-t[3])+4*t[1]*t[2];if(disc<=0)continue;int ds=isqrt(disc);if(ds*ds!=disc)continue;
   for(int sd:{-1,1}){
     int doubled=t[0]+t[3]+sd*ds;if(doubled%2)continue;int lambda=doubled/2;
     int p=lambda-t[0],r=t[1];if(p*r<=0||p==r)continue;if(r<0){p=-p;r=-r;}int g=std::gcd(p,r);p/=g;r/=g;c1++;
     int l2=-2*q[0]+q[1]+q[2],l4=q[0]-2*q[1]+q[2],k=3*q[0]+6*q[1]+q[2];
     if(l2==l4||l2==lambda||l4==lambda||k==lambda||k==l2||k==l4)continue;c2++;
     long long mon[3]={1LL*r*r,1LL*p*r,1LL*p*p};bool ok=true;
     for(int i=0;i<3;i++){long long x=0;for(int j=0;j<3;j++)x+=b[3*i+j]*mon[j];if(x!=l2*mon[i])ok=false;}if(!ok)continue;c3++;
     int l3=t[0]+t[3]-lambda;
     long long inv[3]={1LL*p*p,1LL*p*r,1LL*r*r},h[3]={};
     for(int i=0;i<3;i++){for(int j=0;j<3;j++)h[i]+=b[3*i+j]*inv[j];h[i]-=l3*inv[i];}
     bool pass=h[1]*mon[0]==h[0]*mon[1]&&h[2]*mon[0]==h[0]*mon[2];if(pass)c4++;
     printf("candidate mask=%u t=%d/%d k=%d l1=%d l2=%d l3=%d l4=%d residual=(%lld,%lld,%lld) passes=%d\n",mask,p,r,k,lambda,l2,l3,l4,h[0],h[1],h[2],pass);
   }
 }
 printf("counts %lld %lld %lld %lld\n",c1,c2,c3,c4);
 assert(c1==141328&&c2==121962&&c3==4&&c4==0);
}
