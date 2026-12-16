// Exact finite refinement excluding binary rank four for m>=434.
// g++ -O3 -std=c++17 binary_rank3_113.cpp -o rank3 && ./rank3
// Keep assertions enabled. Independent scalar certificate, no group enumeration.
#include <bits/stdc++.h>
using namespace std;using I=long long;
I F(I m){return 1+(m+1)*(m+1)/4;}
I isqrt(I n){assert(n>=0);I x=sqrt((long double)n);while((x+1)*(x+1)<=n)++x;while(x*x>n)--x;return x;}
I Q(I c,I L){I t=c/L,r=c%L;return 1+(L-r)*(F(t)-1)+r*(F(t+1)-1);}
vector<I> divisors(I M){vector<I> d{1};for(I p=2;p*p<=M;++p){if(M%p)continue;I power=1,n=d.size();while(M%p==0){M/=p;power*=p;for(I i=0;i<n;++i)d.push_back(d[i]*power);}}if(M>1){I n=d.size();for(I i=0;i<n;++i)d.push_back(d[i]*M);}return d;}
I minD(I m,I M){I lo=1,hi=m/2;auto good=[&](I d){return M/2+F(m-d-1)+F(d-1)-1<F(m);};if(!good(hi))return -1;while(lo<hi){I mid=(lo+hi)/2;if(good(mid))hi=mid;else lo=mid+1;}return lo;}
int main(){I profiles=0,nfail=0,maxnf=0,rows=0,lifail=0;map<I,I> nf;for(I m=64;m<2048;++m){I lo=F(m-1)+1,hi=(F(m)-1)*16/15;
 for(I M=(lo+15)/16*16;M<=hi;M+=16){if(m*16>2*(M-16))continue;I d=minD(m,M);if(d<0)continue;assert(d>m/4);++profiles;I u=m-2*d,n=max<I>(0,(d-u)/2);I ell=(1+isqrt(8*(M/16-3)+1))/2;while(3+ell*(ell-1)/2<=M/16)++ell;while(ell>2&&3+(ell-1)*(ell-2)/2>M/16)--ell;
 if(ell>n){assert(m<=433);++nfail;maxnf=max(maxnf,m);++nf[m];continue;}
 I b=ell+2;assert(d>ell&&ell>=2&&3+ell*(ell-1)/2>M/16&&(ell==2||3+(ell-1)*(ell-2)/2<=M/16));
 for(I h:divisors(M)){if(h%4||h==M)continue;I q=M/h,am=min(h/2-2,isqrt(4*min(h-1,(F(m)-1)/q)-1)-1);if(am<0)continue;I z=Q(max<I>(0,m-am-b),h/2);++rows;if(z>=q||h*z+q-z>=F(m))continue;for(I a=0;a<=am;++a){z=Q(max<I>(0,m-a-b),h/2);if(z<q&&h*z+(q-z)*F(a)<F(m)){++lifail;if(lifail<10)cout<<"lift fail "<<m<<" "<<M<<" "<<h<<" "<<a<<"\n";}}}
 }}assert(lifail==0);cout<<"profiles "<<profiles<<" n failures "<<nfail<<" max m fail "<<maxnf<<" lifts "<<rows<<" lift failures "<<lifail<<"\n";for(auto [m,n]:nf)if(m+10>=maxnf)cout<<m<<" "<<n<<"\n";
}
