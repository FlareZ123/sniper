#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <algorithm>
using ll=long long; using i128=__int128_t;
i128 binom(ll n,ll k){assert(k>=0&&k<=n);i128 c=1;for(ll j=1;j<=k;j++)c=c*(n-j+1)/j;return c;}
i128 N(ll r,ll m,ll s,ll a){return (i128)(m-2)*((i128)a*(a-1)*(m-1-s)+(i128)(r-a)*(r-a-1)*s)-(i128)2*r*(r-1)*s*(m-1-s);}
int main(){
 const ll P0=200,RMAX=17999;
 std::vector<bool> prime(RMAX+1,true);prime[0]=prime[1]=false;
 for(ll p=2;p*p<=RMAX;p++)if(prime[p])for(ll q=p*p;q<=RMAX;q+=p)prime[q]=false;
 ll profiles=0,modpass=0,exact=0,near=0,maxL=0,phasefail=0;
 for(ll r=7*P0/16+1;r<=RMAX;r++)if(prime[r]){
  ll m0=std::max(r,(P0*P0+r-1)/r);m0|=1;
  for(ll m=m0;(i128)m*m*m<=(i128)400000*r*r;m+=2){
   for(ll s=7;s<=15;s++){
    ++profiles;ll R3=m-3-m/3,T3=s-1-s/3,R5=m-3-m/5,T5=s-1-s/5;
    i128 V3=binom(R3,T3),factor=(i128)2*s*(m-1-s);
    ll L;
    if(s<=9){i128 V5=binom(R5,T5),X=factor*r*r*(s+1)*(s+3),Y=factor*r*r*m*(s+1);L=(ll)(X/V3+Y/V5+1);}
    else L=(ll)(factor*r*r*(m+s+1)*(s+1)/V3);
    if(L>=s*(m-1-s)){++phasefail;std::cout<<"PHASEFAIL "<<r<<' '<<m<<' '<<s<<' '<<L<<'\n';continue;}
    if(!L)continue;maxL=std::max(maxL,L);
    ll res=(ll)(((i128)2*r*(r-1)*s*(s-1))%(m-2));
    if(std::min(res,m-2-res)>L)continue;++modpass;
    ll amin=s*(r-1)/(m-1)+1;
    assert(N(r,m,s,1)<-L&&N(r,m,s,amin)<-L);assert(N(r,m,s,r)>L);
    ll lo=amin,hi=r;
    while(hi-lo>1){ll a=(hi+lo)/2;if(N(r,m,s,a)<0)lo=a;else hi=a;}
    for(ll a=lo;a>=amin && N(r,m,s,a)>=-L;--a){
     auto x=N(r,m,s,a);assert(x<0);++near;std::cout<<"NEAR "<<r<<' '<<m<<' '<<s<<' '<<a<<' '<<(ll)x<<' '<<L<<'\n';
    }
    for(ll a=hi;a<=r && N(r,m,s,a)<=L;++a){
     auto x=N(r,m,s,a);
     if(x==0){++exact;std::cout<<"EXACT "<<r<<' '<<m<<' '<<s<<' '<<a<<'\n';}
     else{++near;std::cout<<"NEAR "<<r<<' '<<m<<' '<<s<<' '<<a<<' '<<(ll)x<<' '<<L<<'\n';}
    }
   }
  }
 }
 std::cout<<"profiles "<<profiles<<" modpass "<<modpass<<" exact "<<exact<<" near "<<near<<" phasefail "<<phasefail<<" maxL "<<maxL<<'\n';
 assert(profiles==188970300&&modpass==55171&&exact==1&&near==0&&phasefail==0&&maxL==916);
}
