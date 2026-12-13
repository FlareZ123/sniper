// Exact multiplicative-norm sieve for reverse-arm prefix arithmetic progressions.
// C++17, GMP. Arguments: A_low A_high (inclusive).
#include <gmpxx.h>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <unordered_map>
#include <vector>
using Z=mpz_class;
using P=std::vector<long>;
const int M=1089;
int mod(long x,int n){int r=x%n;return r<0?r+n:r;}
int invint(int a,int n){for(int i=1;i<n;i++)if((long)a*i%n==1)return i;assert(false);return 0;}
std::vector<int> divs(int n){std::vector<int>d;for(int i=1;i<=n;i++)if(n%i==0)d.push_back(i);return d;}
int phi(int n){int a=n;for(int p=2;p<=n;p++)if(n%p==0){a-=a/p;while(n%p==0)n/=p;}return a;}
Z normmod(Z a,const Z&n){a%=n;if(a<0)a+=n;return a;}
Z mul(const Z&a,const Z&b,const Z&n){return (a*b)%n;}
Z inv(const Z&a,const Z&n){Z r;assert(mpz_invert(r.get_mpz_t(),a.get_mpz_t(),n.get_mpz_t()));return r;}
Z powm(const Z&a,unsigned long k,const Z&n){Z r;mpz_powm_ui(r.get_mpz_t(),a.get_mpz_t(),k,n.get_mpz_t());return r;}
std::map<int,Z> cv;
Z cyclo2(int n){if(cv.count(n))return cv[n];Z a=(Z(1)<<n)-1;for(int d:divs(n))if(d<n){Z b=cyclo2(d);assert(a%b==0);a/=b;}return cv[n]=a;}
std::map<int,P> cp;
P cyclopoly(int n){if(cp.count(n))return cp[n];P a(n+1);a[0]=-1;a[n]=1;for(int d:divs(n))if(d<n){P b=cyclopoly(d),q(a.size()-b.size()+1);for(int i=(int)q.size()-1;i>=0;i--){q[i]=a[i+b.size()-1];for(unsigned j=0;j<b.size();j++)a[i+j]-=q[i]*b[j];}for(long x:a)assert(!x);a=q;}return cp[n]=a;}
struct R{
 int A,K,h,t,v,hs,hc,ph;Z N,c;std::vector<Z> powers,norms,inorms;std::map<std::pair<int,int>,Z> fc;
 R(int A):A(A),K(3630+A),h(std::gcd(M,K)),t(K/h),v(M/h),hs(1),hc(h){
  for(int p:{3,11})if(t%p==0)while(hc%p==0){hc/=p;hs*=p;}ph=phi(hc);
  N=cyclo2(t);for(;;){Z g;mpz_gcd_ui(g.get_mpz_t(),N.get_mpz_t(),K);if(g==1)break;N/=g;}assert(N>1);
  c=powm(Z(2),(long)invint(v,t)*invint(hc,t)%t,N);assert(powm(c,t,N)==1);
  powers.resize(t);powers[0]=1;for(int i=1;i<t;i++)powers[i]=mul(powers[i-1],c,N);
  norms.resize(K);inorms.resize(K);for(int e=1;e<K;e++){
   int g=std::gcd(hs,e),d=hc/std::gcd(hc,e),k=mod(e/g,t);auto key=std::make_pair(d,k);
   if(!fc.count(key)){
    Z val;if(d==1)val=normmod(1-powers[k],N);else{val=0;P p=cyclopoly(d);for(int j=0;j<(int)p.size();j++)if(p[j])val+=p[j]*powers[(long)j*k%t];val=normmod(val,N);}fc[key]=val;
   }
   norms[e]=powm(fc[key],g*ph/phi(d),N);inorms[e]=inv(norms[e],N);
  }
 }
 Z target(int w){return mul(mul(powers[mod(-(long)(M+w)*ph,t)],norms[mod(-A,K)],N),inorms[mod(-A-M-w,K)],N);}
 Z ratio(int w,int s){return mul(norms[mod(-s-w,K)],inorms[mod(M-s,K)],N);}
};
// Hash is only a prefilter. Every match is checked against the complete mpz integer.
uint64_t key(const Z&z){return mpz_get_ui(z.get_mpz_t());}
bool allowed(int A,int first,int last,int d){
 auto has=[&](int p){return first<=p&&p<=last&&(p-first)%d==0;};
 return (A<=242||has(121))&&(A<=363||has(363));
}
int main(int argc,char**argv){int lo=argc>1?atoi(argv[1]):43,hi=argc>2?atoi(argv[2]):484;for(int A=lo;A<=hi;A++){
 if(A<=42||A==99||A==121||A==363)continue;R r(A);unsigned long long tested=0,hits=0;
 for(int w=1;w<=121;w++){
  if(w==120||(w==121&&A>241))continue;
  auto T=r.target(w);std::vector<Z> ratios(A);for(int s=1;s<A;s++)ratios[s]=r.ratio(w,s);
  for(int d=1;d<=(A-2)/4;d++){
   if(A>363&&242%d)continue;
   for(int a=1;a<=d&&a<A;a++){
    if(A>242&&mod(121-a,d))continue;
    int L=(A-1-a)/d+1;if(L<5)continue;
    std::vector<Z> pre(L+1),tar(L+1);pre[0]=1;tar[0]=T;
    for(int j=1;j<=L;j++){pre[j]=mul(pre[j-1],ratios[a+(j-1)*d],r.N);tar[j]=mul(tar[j-1],ratios[a+(j-1)*d],r.N);}
    std::unordered_multimap<uint64_t,int> hash;hash.reserve(L);
    for(int j=5;j<=L;j++){
     int i=j-5;hash.emplace(key(tar[i]),i);tested+=j-4;
     auto range=hash.equal_range(key(pre[j]));for(auto it=range.first;it!=range.second;++it){int k=it->second;if(tar[k]!=pre[j])continue;
      int first=a+k*d,last=a+(j-1)*d;if(!allowed(A,first,last,d))continue;
      std::cout<<"H "<<A<<' '<<w<<' '<<first<<' '<<last<<' '<<d<<'\n';hits++;
     }
    }
   }
  }
 }
 std::cout<<"D "<<A<<' '<<tested<<' '<<hits<<'\n'<<std::flush;
 }}
