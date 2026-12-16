#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using ll=long long;
bool prime(int x){if(x<2)return false;for(int d=2;d*d<=x;++d)if(x%d==0)return false;return true;}
ll mod(ll x,ll d){x%=d;return x<0?x+d:x;}
ll tri(ll s){return s*(s+1)/2;}
ll floor_sum(ll n,ll d){ll q=n/d;return d*q*(q-1)/2+q*(n%d+1);}
ll ceil_sum(ll n,ll d){return n+floor_sum(n-1,d);}
ll units(ll k,ll p){ll v=tri(k);for(ll i=p;i<=k;i+=p)v-=k-i+1;return v;}
ll lower(ll k,ll p,ll D){ll v=floor_sum(k,D);for(ll i=p;i<=k;i+=p)v-=(k-i+1)/D;return v;}
ll upper(ll k,ll p,ll D){ll v=ceil_sum(k,D);for(ll i=p;i<=k;i+=p)v-=(k-i+D)/D;return v;}
ll raw(ll k,ll D,ll J,ll l,ll p){ll v=0;for(ll i=1;i<=k;i++){if(i%p==0)continue;ll j=mod(J-i*l,D);if(i+j<=k)v+=(k-i-j)/D+1;}return v;}
ll interval_count(ll n,ll D,ll J){if(J>n)return 0;return (n-J)/D+1;}
ll singular(ll k,ll D,ll J,ll l,ll p){ll z=0;for(ll i=p;i<=k;i+=p)z+=interval_count(k-i,D,mod(J-i*l,D));return z;}
ll diag(ll k,ll D,ll J,ll p,int type){ll z=0,l=0;if(type==2){l=2;for(ll s=J;s<=2*k;s+=D)z+=max(0LL,s/2-max(1LL,s-k)+1);}else if(type==-1){l=D-1;for(ll s=J+((-k-J)/D-1)*D;s<=k-2;s+=D){if(s < -k)continue;z+=max(0LL,(k-s)/2-max(1LL,-s)+1);}}else{l=(D+1)/2;for(ll s=mod(2*J,D);s<=2*k;s+=D){ll n=min(s,2*k-s);z+=(n+(s%2))/2;}}return z-singular(k,D,J,l,p);}
ll outside_bound(ll k,ll D,ll e){ll z=0;for(ll i=e;i<=k;i+=e)z+=(k-i+D)/D;return z;}
ll gcd(ll x,ll y){return std::gcd(x,y);}
bool allowed_h(ll h,int p){if(h%p==0)return false;for(int q=3;q<=p;q+=2){if(!prime(q))continue;while(h%q==0)h/=q;}return h==1;}
int main(int argc,char**argv){int limit=argc>1?atoi(argv[1]):511;ll audit=0,dp=0,hs=0,js=0,pass=0,full=0,extra=0;for(int p=5;p<=limit;++p){if(!prime(p))continue;for(int r=1;r<p-1;++r){ll k=2*p+r,A=units(p+r,p),B=units(r,p);for(ll D=3;D<k;D+=2){if(D%p==0)continue;if(D%3==0&&k%3!=2)continue;ll lo=lower(k,p,D),hi=upper(k,p,D);assert(lo<=hi);ll Klo=max({(D-1)/2,2LL,(A-hi+B-1)/B}),Khi=(A-max(lo,1LL))/B;ll K=Klo+mod((D-1)/2-Klo,D);dp++;for(;K<=Khi;K+=D){ll h=2*K+1,M=A-K*B;if(2*k>p*h-3||!allowed_h(h,p))continue;if(h==5||h==7||prime(h))continue;if(h%3==0&&(k%3!=2||D%3!=0||(h/D)%3==0))continue;assert(M>=lo&&M<=hi&&M>0&&h%D==0);hs++;for(ll J=0;J<D;++J){if(h%3==0&&J%3!=1)continue;js++;ll a=diag(k,D,J,p,2);if(audit<100000 && (js%23==1)){assert(a==raw(k,D,J,2,p));assert(diag(k,D,J,p,-1)==raw(k,D,J,D-1,p));assert(diag(k,D,J,p,0)==raw(k,D,J,(D+1)/2,p));audit+=3;}if(a!=M||diag(k,D,J,p,-1)!=M||diag(k,D,J,p,0)!=M)continue;pass++;bool good=true;for(ll l=2;l<D;l++)if(raw(k,D,J,l,p)!=M){good=false;break;}if(!good)continue;full++;ll e=0;if(h>D){ll quotient=h/D;for(ll q=3;q<=quotient;q+=2)if(quotient%q==0){e=q;break;}assert(e>=3);if(M>outside_bound(k,D,e)){cout<<"EXCLUDED_BY_OUTSIDE_COSET p="<<p<<" r="<<r<<" h="<<h<<" D="<<D<<" J="<<J<<" M="<<M<<" e="<<e<<" cap="<<outside_bound(k,D,e)<<"\n";continue;}}extra++;cout<<"RAW_SURVIVOR p="<<p<<" r="<<r<<" h="<<h<<" D="<<D<<" J="<<J<<" M="<<M<<" e="<<e<<"\n";}}}}}
cout<<"D profiles="<<dp<<" h profiles="<<hs<<" J profiles="<<js<<" diagonal survivors="<<pass<<" complete raw survivors="<<full<<" outside surviving="<<extra<<" direct audits="<<audit<<"\n";assert(extra==0);}
