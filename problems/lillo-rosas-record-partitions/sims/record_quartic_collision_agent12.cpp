#include <iostream>
#include <array>
#include <cstdlib>
#include <numeric>
using namespace std;using ll=long long;using i128=__int128_t;using Poly=array<ll,5>;
Poly coefficients(ll k,ll r,int kind){
 if(kind==2){ll d=r;return {2*(d+3),2*(d*d+d*k+3*d+6*k),(d+k)*(d*d+d*k+4*d+9*k+3),2*k*(d+k+1)*(2*d+2*k+1),k*(d+k)*(d+k+1)*(d+k+2)};}
 if(kind==0)return {(r+1)*(r+2),2*(r+1)*(4*k+r+2),4*k*k*r+12*k*k+4*k*r*r+8*k*r+12*k+r*r+3*r+2,4*k*(k+1)*(2*k+2*r+1),2*k*(k+1)*(k+r)*(k+r+1)};
 return {2*(r+1)*(r+2),2*(r+1)*(6*k+r+2),2*k*(2*k*r+7*k+2*r*r+2*r+5),2*k*(k+1)*(4*k+4*r+1),2*k*(k+1)*(k+r)*(k+r+1)};
}
bool equal(const Poly&a,const Poly&b){for(int i=1;i<5;i++)if((i128)a[i]*b[0]!=(i128)b[i]*a[0])return false;return true;}
int cmp(i128 a,i128 b){return a<b?-1:a>b?1:0;}
int main(int argc,char**argv){ll N=argc>1?atoll(argv[1]):1000;if(N>10000||N<2)return 2;ll hits[4]={};
 for(int kind=0;kind<3;kind++)for(ll k=1;k<=N;k++)for(ll r=kind==2?1:2;r<=N;r++){
  Poly p=coefficients(k,r,kind);ll A=p[0],B=p[1],C=p[2];
  if(B%A==0){ll K=B/A;if(K>=2&&(i128)C*2==(i128)A*K*(K+1)&& (i128)p[3]*6==(i128)A*K*(K+1)*(K+2)&& (i128)p[4]*24==(i128)A*K*(K+1)*(K+2)*(K+3)){cout<<"stem4 "<<kind<<' '<<k<<' '<<r<<' '<<K<<'\n';hits[3]++;}}
  if(kind==0){
   ll u=B-A,v=6*A,g=gcd(u,v);u/=g;v/=g;if(u>0){ll lo=2,hi=N;while(lo<=hi){ll s=(lo+hi)/2;
      i128 num=(i128)9*u*u*(s+1)+(i128)u*(u+v)*(2*s*(s+1)+5),den=(i128)v*v*(s+1);
      int t=cmp(num*A,(i128)C*den);if(t<0)lo=s+1;else if(t>0)hi=s-1;else{if((i128)u*(s+2)%v==0){ll K=(i128)u*(s+2)/v;if(K>=1&&K<=N&&equal(p,coefficients(K,s,1))){cout<<"0-1 "<<k<<' '<<r<<' '<<K<<' '<<s<<'\n';hits[0]++;}}break;}
   }}}
  if(kind<=1&&B>A){
   ll g=gcd(B,A),u=B/g,v=A/g;ll lo=1,hi=min(N,(u-1)/v);
   while(lo<=hi){ll d=(lo+hi)/2;
    i128 num=((i128)u*d+3*(i128)u+3*(i128)v*d)*((i128)u*d+9*(i128)u-2*(i128)v*d+6*(i128)v);
    i128 den=(i128)2*v*v*(d+6)*(d+6);
    int t=cmp(num*A,(i128)C*den);if(t<0)lo=d+1;else if(t>0)hi=d-1;else{ i128 kn=((i128)u-v*d)*(d+3),kd=(i128)v*(d+6);if(kn%kd==0){ll K=kn/kd;if(K>=1&&K<=N&&equal(p,coefficients(K,d,2))){cout<<kind<<"-2 "<<k<<' '<<r<<' '<<K<<' '<<d<<'\n';hits[kind+1]++;}}break;}
   }
  }
 }
 cerr<<"N="<<N<<" collisions ";for(ll h:hits)cerr<<h<<' ';cerr<<'\n';
 for(ll h:hits)if(h)return 1;
}
