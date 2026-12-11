// Exact bounded residual for the one-layer odd mixed-primary singleton theorem.
// g++ -O3 -std=c++17 zero_active33.cpp -o zero_active33 && ./zero_active33
#include <algorithm>
#include <cassert>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using boost::multiprecision::cpp_int;
long long tested=0, diagonals=0, raw_surv=0, outside_excluded=0, moments_excluded=0;
int mod(long long a,int d){int z=a%d;return z<0?z+d:z;}
bool prime(int x){if(x<2)return false;for(int a=2;a*a<=x;++a)if(x%a==0)return false;return true;}
int floor_sum(int k,int d){if(k<0)return 0;int l=k/d,t=k%d;return d*l*(l-1)/2+l*(t+1);}
int Q(int p,int r,int d,int j,int l){int x=mod(j-1LL*p*l,d);return (x<=r?(r-x)/d+1:0)+(r==p&&mod(j-2LL*p*l,d)==0);}
int U2(int k,int d,int j){int n=0;for(int s=mod(j,d);s<=2*k;s+=d)n+=max(0,s/2-max(1,s-k)+1);return n;}
int Umid(int k,int d,int j){int n=0;for(int s=mod(2LL*j,d);s<=2*k;s+=d)n+=(min(s,2*k-s)+1)/2;return n;}
int S(int p,int r,int d,int j,int l){int k=p+r,n=0;for(int i=1;i<=k;++i)if(i%p){int x=mod(j-1LL*i*l,d);if(x<=k-i)n+=(k-i-x)/d+1;}return n;}
int mobius(int n){int sign=1;for(int q=2;q*q<=n;++q)if(n%q==0){n/=q;sign=-sign;if(n%q==0)return 0;}return n>1?-sign:sign;}
vector<int> ramanujan(int e){vector<int> c(e);for(int x=0;x<e;++x){int g=gcd(x,e);for(int d=1;d<=g;++d)if(g%d==0)c[x]+=d*mobius(e/d);}return c;}
cpp_int choose(long long n,int s){assert(n>=s&&s>=0);cpp_int b=1;for(int a=1;a<=s;++a){b*=n-a+1;b/=a;}return b;}
cpp_int signed_H_moment(int p,int r,int d,int j,int alpha,int l){int k=p+r;long long P=1LL*p*alpha,N=P*d;cpp_int answer=N*Q(p,r,d,j,l);for(int e=3;e<=d;++e)if(d%e==0){auto c=ramanujan(e);for(int s=1;e*s<k;++s){int K=k-e*s;long long R=0;for(int i=1;i<=K;++i)for(int a=0;a<=K-i;++a)R+=c[mod(1LL*i*l+a-j,e)];cpp_int term=choose(N/e,s)*R;answer+=(s%2?-term:term);}}return answer;}
int main(int argc,char**argv){int maxp=argc>1?atoi(argv[1]):511;long long formula_checks=0;
// Deterministic independent interval/direct comparison (not used as a proof cutoff).
for(int p:{3,5,7,11,13,17,19})for(int r=1;r<=p;++r)for(int d=3;d<p+r;d+=2)if(d%p)for(int j=0;j<d;++j){int k=p+r;assert(U2(k,d,j)-Q(p,r,d,j,2)==S(p,r,d,j,2));assert(U2(k,d,k-j)-Q(p,r,d,j,d-1)==S(p,r,d,j,d-1));int l=(d+1)/2;assert(Umid(k,d,j)-Q(p,r,d,j,l)==S(p,r,d,j,l));formula_checks+=3;}
for(int p=3;p<=maxp;p+=2)if(prime(p))for(int r=1;r<=p;++r){int k=p+r,M=r*(r+1)/2-(r==p);for(int d=3;d<k;d+=2)if(d%p){int lo=floor_sum(k,d)-(r+1)/d,hi=floor_sum(k-1,d)+k-(r+d)/d-(r==p); // omit singular lengths r+1 and, if r=p, 1
for(int alpha:{1,p}){long long C=1LL*alpha*M;if(C<lo||C>hi)continue;for(int j=0;j<d;++j){++tested;if(U2(k,d,j)-Q(p,r,d,j,2)!=C||U2(k,d,k-j)-Q(p,r,d,j,d-1)!=C||Umid(k,d,j)-Q(p,r,d,j,(d+1)/2)!=C)continue;++diagonals;bool ok=true;for(int l=2;l<d;++l)if(S(p,r,d,j,l)!=C){ok=false;break;}if(!ok)continue;++raw_surv;
// Any nonidentity coset of <b> has odd order e>=3. Its mass is bounded by the unrestricted multiples-of-three row bound.
int out=0;for(int i=3;i<=k;i+=3)out+=(k-i+d)/d;assert(out<C);++outside_excluded;
// Thus H=<b>, and fixed nonzero active coordinate allows every H-coordinate.
cpp_int base=signed_H_moment(p,r,d,j,alpha,0);bool diff=false;int witness=-1;for(int l=1;l<d;++l)if(signed_H_moment(p,r,d,j,alpha,l)!=base){diff=true;witness=l;break;}assert(diff);++moments_excluded;
cout<<"raw survivor "<<p<<' '<<r<<' '<<d<<' '<<j<<' '<<alpha<<"; outside bound "<<out<<" < "<<C<<"; moment contrast 0,"<<witness<<'\n';
}}}}
cout<<"PASS primes <= "<<maxp<<": "<<formula_checks<<" interval/direct checks, "<<tested<<" bounded target profiles, "<<diagonals<<" diagonal survivors, "<<raw_surv<<" raw survivors, "<<outside_excluded<<" outside exclusions, "<<moments_excluded<<" exact moment exclusions\n";
}
