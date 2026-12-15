// Independent bounded cubic profile enumeration: reduced cross ratio and CRT.
#include <algorithm>
#include <cassert>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using ll=long long; using I=__int128_t;
ll mod(ll a,ll m){ a%=m; return a<0?a+m:a; }
ll ceildiv(ll a,ll b){ assert(a>=0&&b>0); return (a+b-1)/b; }
ll inv(ll a,ll m){ if(m==1)return 0; ll r=m,s=mod(a,m),t=0,v=1; while(s){ll q=r/s;ll z=r-q*s;r=s;s=z;z=t-q*v;t=v;v=z;}assert(r==1);return mod(t,m); }
std::vector<int> spf;
std::vector<ll> divisors(ll n){std::vector<ll> ds{1};while(n>1){ll p=spf[n],pwr=1;size_t l=ds.size();while(n%p==0){n/=p;pwr*=p;for(size_t j=0;j<l;++j)ds.push_back(ds[j]*pwr);}}return ds;}
ll count[2]={},large=0;
void emit(ll X,ll d,ll x,ll y,ll k,ll G){
 if(std::gcd(x,y)!=1)return;
 ll b=d*y,a=k*y,Y=k*x,u=X-4,q=b+1;
 I prod=I(a+1)*q;if(prod%u)return;ll v=prod/u,g=Y-1-v;
 if(g<2||g>G||v<1||a<1||a>=Y||u+a==v+b||I(Y)*v%2)return;
 assert(X*a==Y*b&&I(u)*v==I(a+1)*q&&10*Y>=X&&b>=1&&(X<=16||4*b<3*X));
 ++count[g>1000];if(X>=80000)++large;
 std::cout<<X<<' '<<b<<' '<<a<<' '<<Y<<' '<<g<<' '<<v<<'\n';
}
int main(int argc,char**argv){ll G=argc>1?std::atoll(argv[1]):5000;assert(2<=G&&G<=5000);ll xmax=16*(10*(G+2)+5)/7;
 spf.resize(xmax+1);for(ll i=2;i<=xmax;++i)if(!spf[i])for(ll j=i;j<=xmax;j+=i)if(!spf[j])spf[j]=i;
 for(ll X=6;X<=xmax;X+=2){ll u=X-4,B=X<=16?X-1:(3*X-1)/4;while(B*(B+1)>=X*u)--B;ll Dmin=X*u-B*(B+1);assert(Dmin>0);auto du=divisors(u);
  for(ll d:divisors(X)){ll x=X/d,lo=1,hi=B/d;if(lo>hi)continue;
   ll kl=ceildiv(d,10),kh=I(d)*((G+1)*u+B+1)/Dmin;if(kl>kh)continue;
   if(hi-lo+1 <= (kh-kl+1)*(ll)du.size()){
    // Fix reduced y, solve the reciprocity congruence in k directly.
    for(ll y=lo;y<=hi;++y){if(std::gcd(x,y)!=1)continue;ll q=d*y+1,M=x*u-y*q,h=std::gcd(u,q),m=u/h;
     if(std::gcd(y,m)!=1)continue;ll k0=mod(-inv(y,m),m);
     ll l=std::max(kl,ceildiv(3*u+q,M)),r=std::min(kh,( (G+1)*u+q)/M);if(l>r)continue;
     for(ll k=l+mod(k0-l,m);k<=r;k+=m)emit(X,d,x,y,k,G);
    }
   }else{
    // Fix k, split u into h and u/h; solve the two linear congruences in y by CRT.
    for(ll k=kl;k<=kh;++k)for(ll h:du){ll w=u/h;if(std::gcd(d,h)!=1||std::gcd(k,w)!=1)continue;
     ll r=mod(-inv(d,h),h),s=mod(-inv(k,w),w),j=std::gcd(h,w);if((s-r)%j)continue;
     ll step=h*(w/j),y0=r+h*mod(((s-r)/j)*inv(h/j,w/j),w/j);
     for(ll y=lo+mod(y0-lo,step);y<=hi;y+=step){if(std::gcd(u,d*y+1)!=h)continue;emit(X,d,x,y,k,G);}
    }
   }
  }
 }
 std::cerr<<"G="<<G<<" xmax="<<xmax<<" degree_g_le1000="<<count[0]<<" degree_g_gt1000="<<count[1]<<" large_X="<<large<<'\n';
}
