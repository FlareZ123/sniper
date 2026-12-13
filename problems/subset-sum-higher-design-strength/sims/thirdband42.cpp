#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using I=int64_t;
I U(int p,int n) { I a=n/p; return I(n)*(n+1)/2-a*(n+1)+I(p)*a*(a+1)/2; }
int mod(I a,int d){a%=d;return int(a<0?a+d:a);}
I row(int k,int i,int d,int j){return j>k-i?0:1+(k-i-j)/d;}
I raw(int p,int k,int d,int j,int w){I v=0;for(int i=1;i<=k;i++)if(i%p)v+=row(k,i,d,mod(j-I(i)*w,d));return v;}
int least_factor(I h){for(I q=2;q*q<=h;q++)if(h%q==0)return int(q);return int(h);}
bool allowed(I h,int p){for(I x=h;x>1;){int q=least_factor(x);if(q<5||q>=p)return false;while(x%q==0)x/=q;}return true;}
I sqrt_up(I x){I lo=0,hi=x+1;while(lo+1<hi){I m=(lo+hi)/2;if(m<=x/m)lo=m;else hi=m;}return lo*lo==x?lo:lo+1;}
int main(int argc,char**argv){int limit=argc>1?stoi(argv[1]):127;assert(7<=limit&&limit<=1024);I profiles=0,hprofiles=0,targets=0,diag=0,full=0,outside=0,survivors=0,primeH=0,rankprofiles=0;
for(int p=7;p<=limit;p+=2)if(least_factor(p)==p){
for(int r=1;r<=p;r++){int k=3*p+r;I A=U(p,k-p),B=U(p,k-2*p),C=U(p,k-3*p),T=U(p,k);assert(C>0);
I hmax=max(2+(6*B+C-1)/C,2+sqrt_up((12*T+C-1)/C));
for(int d=5;d<k;d+=2)if(d%3&&d%p&&allowed(d,p)){
++profiles;I lo=0,hi=0;for(int i=1;i<=k;i++)if(i%p){int len=k-i+1;lo+=len/d;hi+=(len+d-1)/d;}lo=max(I(1),lo);
for(I g=1;g*d<=hmax;g*=p)for(I h=d;g*h<=hmax;h+=d){if(!(h&1)||h%3==0||h%p==0||2*k>p*g*h-3)continue;
I x=g*h;I n=g*(6*A-3*(x-1)*B+(x-1)*(x-2)*C);if(n<6*lo||n>6*hi||n%6)continue;
if(!allowed(h,p))continue;
if(h==least_factor(h)){++primeH;}
if(g>1)++rankprofiles;
++hprofiles;I M=n/6;
for(int j=0;j<d;j++) {++targets;if(raw(p,k,d,j,2)!=M||raw(p,k,d,j,d-1)!=M||raw(p,k,d,j,(d+1)/2)!=M)continue;++diag;
bool ok=true;for(int w=2;w<d;w++)if(raw(p,k,d,j,w)!=M){ok=false;break;}if(!ok)continue;++full;
if(h>d){int e=least_factor(h/d);I upper=0;for(int i=e;i<=k;i+=e)if(i%p)upper+=(k-i+d)/d;if(M>upper){++outside;continue;}}
++survivors;cout<<"SURVIVOR p="<<p<<" k="<<k<<" d="<<d<<" h="<<h<<" g="<<g<<" J="<<j<<" M="<<M<<'\n';
}
}
}
}
}
cout<<"COMPLETE limit="<<limit<<" profiles="<<profiles<<" hprofiles="<<hprofiles<<" targets="<<targets<<" diag="<<diag<<" full="<<full<<" outside="<<outside<<" primeH="<<primeH<<" higher_rank_profiles="<<rankprofiles<<" survivors="<<survivors<<'\n';
return survivors ? 1 : 0;}
