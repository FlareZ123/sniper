#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <array>
#include <climits>
#include "energy800.h"
using ll=long long;using I=__int128_t;
ll F(ll m){return 1+(m+1)*(m+1)/4;}
ll Q(ll s){return s*(s+1)/2;}
ll cd(I a,I b){assert(a>=0&&b>0);return (a+b-1)/b;}
ll zlow(ll c,ll L){assert(c>=0&&L>=1);ll k=c/L,r=c%L;return 1+(L-r)*(F(k)-1)+r*(F(k+1)-1);}
std::vector<int> root(4*F(799)+1);
int aq(int m,int q){int f=(F(m)-1)/q;return f?root[4*f-1]-1:-1;}
int ah(int h){int a=root[4*h-5]-1;return h%2?a:std::min(a,h/2-1);}
bool strong(int m,int x,int s){if(m<256||s<97||2*F(x)<F(m)||F((2*m/7)/2)<2*s+1)return false;ll D=Q(x-s)+1;return I(D)*1000000000000LL>I(energy[s])*F(m)*(F(m)-D);}
int deltaMax(int m,int u){ll al=(m+1)/2-1,s=(m+u)/2;bool st=strong(m,m,s);ll g=st?239*(2*s+1)/200:2*s+2,e=st?g-2*s:3,c=g+2*e-2;
 ll lo=0,hi=F(m)-1;
 while(lo<hi){ll d=(lo+hi+1)/2;if(I(8)*g*d*d<=I(al)*(I(4*d+c)*(4*d+c)+(st?0:8*g)))lo=d;else hi=d-1;}
 return lo;}
std::vector<ll> growth(int m,int k,int u,bool enhanced){
 std::vector<ll> z(m-k-29);z[0]=1;
 for(int i=0;i+1<(int)z.size();i++){
  ll b=z[i],x=m-k-i;ll a=LLONG_MAX;int s0=(x+std::max(0,u-k-i)+1)/2;
  for(int s=s0;s<=x;s++){
   ll g=2*s,e=0;
   if(enhanced&&strong(m,x,s)){g=239*(2*s+1)/200;e=g-2*s;}
   ll c=4*b+2*e+g-2;
   a=std::min(a,cd(I(8)*g*b*b,I(c)*c));
  }
  if(b<=x+1)a=std::max(a,cd(I(b)*(x-b+1),x));
  z[i+1]=std::max(b+a,F(i+1));
 }
 return z;
}
std::vector<std::vector<int>> divs(2*F(799));
int budget(int m,int M,int k){int vp=M&-M,q0=(vp==2?6:vp);int b=std::min(m-k-30,m-k-aq(m,q0));for(int h:divs[M]){
  int q=M/h,L=h/2,a=std::min(ah(h),aq(m,q));
  int lo=0,hi=std::min(m,q-1);
  while(lo<hi){int c=(lo+hi)/2;if(c>=q-1||M+h*zlow(c,L)>=2*F(m))hi=c;else lo=c+1;}
  if(lo>=q-1||M+h*zlow(lo,L)>=2*F(m))b=std::min(b,m-a-lo);else return -1;
 }
 return b;
}
int main(int argc,char**argv){
 bool enhanced=argc<2||atoi(argv[1]);
 for(int x=1,r=0;x<(int)root.size();x++){while((r+1)*(r+1)<=x)r++;root[x]=r;}
 for(int h=2;h<(int)divs.size()/3;h+=2)for(int M=3*h;M<(int)divs.size();M+=h)divs[M].push_back(h);
 ll rows=0,excluded=0;int last=0;
 for(int m=256;m<800;m++){
  int u=m%2?1:2,dmax=0;for(int u0=u;u0<=m;u0+=2)dmax=std::max(dmax,deltaMax(m,u0));int lo=2*((F(m-1)+2)/2),hi=2*((F(m)-1+dmax)/2);hi=std::min<ll>(hi,2*F(m)-2);
  auto z1=growth(m,1,u,enhanced),z2=growth(m,2,u,enhanced);
  int bad=0,firstM=0,lastM=0;
  for(int M=lo;M<=hi;M+=2){++rows;int b1=budget(m,M,1),b2=budget(m,M,2);
   if(b1>=0&&b2>=0&&2*z1.at(b1)>M&&2*z2.at(b2)>M){++excluded;continue;}
   bad++;if(!firstM)firstM=M;lastM=M;
  }
  if(bad){last=m;}
  if(m%20==0||m>=760)std::cout<<m<<" "<<bad<<" M="<<firstM<<".."<<lastM<<" max "<<hi<<"\n";
 }
 std::cout<<"rows "<<rows<<" excluded "<<excluded<<" last residual "<<last<<"\n";
 if(enhanced)assert(rows==967200&&excluded==407028&&last==540);
}
