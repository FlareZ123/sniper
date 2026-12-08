// Enumerate every positive solution in every adjacent-length Pell family
// h=1..H, retaining common interval sums N <= Nmax, then count ALL lengths
// for each candidate by the exact divisor-square criterion.
#include <algorithm>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <numeric>
#include <random>
#include <set>
#include <vector>
using namespace std;
using u64=uint64_t;
using u128=__uint128_t;
static mt19937_64 rng(0x5eed1234ULL);
static vector<int> spf;

static u64 mulmod(u64 a,u64 b,u64 m){return (u128)a*b%m;}
static u64 powmod(u64 a,u64 e,u64 m){
  u64 r=1;
  for(;e;e>>=1,a=mulmod(a,a,m)) if(e&1) r=mulmod(r,a,m);
  return r;
}
static bool prime(u64 n){
  if(n<2) return false;
  for(u64 p:{2ULL,3ULL,5ULL,7ULL,11ULL,13ULL,17ULL,19ULL,23ULL,29ULL,31ULL,37ULL})
    if(n%p==0) return n==p;
  u64 d=n-1,s=0;
  while(!(d&1)){d>>=1;++s;}
  for(u64 a:{2ULL,325ULL,9375ULL,28178ULL,450775ULL,9780504ULL,1795265022ULL}){
    if(a%n==0) continue;
    u64 x=powmod(a%n,d,n);
    if(x==1||x==n-1) continue;
    bool witness=true;
    for(u64 r=1;r<s;++r){
      x=mulmod(x,x,n);
      if(x==n-1){witness=false;break;}
    }
    if(witness) return false;
  }
  return true;
}
static u64 rho(u64 n){
  if(n%2==0) return 2;
  if(n%3==0) return 3;
  for(;;){
    u64 y=rng()%(n-1)+1,c=rng()%(n-1)+1,m=128,g=1,r=1,q=1,x=0,ys=0;
    auto f=[&](u64 v){return (u64)(((u128)mulmod(v,v,n)+c)%n);};
    while(g==1){
      x=y;
      for(u64 i=0;i<r;++i) y=f(y);
      u64 k=0;
      while(k<r&&g==1){
        ys=y;
        u64 lim=min(m,r-k);
        for(u64 i=0;i<lim;++i){
          y=f(y);
          u64 diff=x>y?x-y:y-x;
          q=mulmod(q,diff,n);
        }
        g=gcd(q,n);
        k+=lim;
      }
      r*=2;
    }
    if(g==n){
      do{
        ys=f(ys);
        u64 diff=x>ys?x-ys:ys-x;
        g=gcd(diff,n);
      }while(g==1);
    }
    if(g!=n) return g;
  }
}
static void factor_rec(u64 n,vector<u64>& f){
  if(n==1) return;
  if(prime(n)){f.push_back(n);return;}
  u64 d=rho(n);
  factor_rec(d,f);factor_rec(n/d,f);
}
static vector<pair<u64,int>> factor(u64 n){
  vector<u64> fs;factor_rec(n,fs);sort(fs.begin(),fs.end());
  vector<pair<u64,int>> out;u128 product=1;
  for(u64 p:fs){
    product*=p;
    if(out.empty()||out.back().first!=p) out.push_back({p,1});
    else ++out.back().second;
  }
  assert(product==n);
  for(auto [p,e]:out) assert(prime(p));
  return out;
}
static u64 isqrt128(u128 x){
  u64 r=(u64)sqrtl((long double)x);
  while((u128)r*r>x) --r;
  while((u128)(r+1)*(r+1)<=x) ++r;
  return r;
}
static u64 icbrt(u64 x){
  u64 r=(u64)cbrtl((long double)x);
  while((u128)r*r*r>x) --r;
  while((u128)(r+1)*(r+1)*(r+1)<=x) ++r;
  return r;
}
static void build_spf(int n){
  spf.assign(n+1,0);vector<int> ps;
  for(int i=2;i<=n;++i){
    if(!spf[i]){spf[i]=i;ps.push_back(i);}
    for(int p:ps){
      if(p>spf[i]||(u64)p*i>(u64)n) break;
      spf[p*i]=p;
    }
  }
}
static pair<u64,u64> squarefree_decomp(u64 n){
  u64 a=1,A=1;
  while(n>1){
    u64 p=spf[n];int e=0;
    do{n/=p;++e;}while(n%p==0);
    for(int j=0;j<e/2;++j) A*=p;
    if(e&1) a*=p;
  }
  return {a,A};
}
static pair<u64,u64> pell_fundamental(u64 D,u64 xbound,u64 ybound){
  u64 a0=isqrt128(D);
  assert(a0*a0<D);
  u64 m=0,den=1,a=a0;
  u128 p0=1,p1=a0,q0=0,q1=1;
  for(;;){
    if(p1*p1-(u128)D*q1*q1==1) return {(u64)p1,(u64)q1};
    m=den*a-m;
    den=(D-m*m)/den;
    a=(a0+m)/den;
    u128 p2=(u128)a*p1+p0,q2=(u128)a*q1+q0;
    assert(p2<=xbound&&q2<=ybound);
    p0=p1;p1=p2;q0=q1;q1=q2;
  }
}
struct Rep{u64 d,s;};
static void enum_divs(size_t j,const vector<pair<u64,int>>& f,u64 d,u64 S,u64 maxd,vector<Rep>& out){
  if(d>maxd) return;
  if(j==f.size()){
    u64 q=S/d;
    if((u128)q+1<(u128)d*d) return;
    u128 w=(u128)q-(u128)d*d+1;
    if(w%3) return;
    w/=3;
    u64 m=isqrt128(w);
    if((u128)m*m!=w||m<=d||!((m+d)&1)) return;
    out.push_back({d,(m-d+1)/2});
    return;
  }
  auto [p,e]=f[j];u64 power=1;
  for(int k=0;k<=e;++k){
    if(power>maxd/d) break;
    enum_divs(j+1,f,d*power,S,maxd,out);
    if(k<e){if(power>UINT64_MAX/p) break;power*=p;}
  }
}
static vector<Rep> representations(u64 N){
  u64 S=12*N,maxd=icbrt(S/4);
  auto fs=factor(S);vector<Rep> out;
  enum_divs(0,fs,1,S,maxd,out);
  sort(out.begin(),out.end(),[](auto a,auto b){return a.d<b.d;});
  return out;
}

int main(int argc,char**argv){
  u64 H=argc>1?strtoull(argv[1],nullptr,10):1000000ULL;
  u64 Nmax=argc>2?strtoull(argv[2],nullptr,10):1000000000000000000ULL;
  if(H<1||H>1000000||Nmax<1||Nmax>1000000000000000000ULL) return 2;
  build_spf((int)H+1);
  set<u64> seen;
  u64 validPairs=0,uniqueN=0,checked=0,maxrep=0;
  for(u64 h=1;h<=H;++h){
    auto [a,A]=squarefree_decomp(h);
    auto [b,B]=squarefree_decomp(h+1);
    u64 D=a*b;
    assert(D>1&&gcd(a,b)==1);
    u64 x0=2*h+1,y0=2*A*B;
    assert((u128)x0*x0-(u128)D*y0*y0==1);
    auto [x,y]=pell_fundamental(D,x0,y0);
    assert((u128)x*x-(u128)D*y*y==1);
    u64 maxM=isqrt128((u128)12*Nmax/h);
    u64 u=B,v=A;
    bool stopped=false;
    for(int j=1;j<=128;++j){
      u128 un=(u128)x*u+(u128)a*y*v;
      u128 vn=(u128)b*y*u+(u128)x*v;
      if(un>UINT64_MAX||vn>UINT64_MAX){stopped=true;break;}
      u=(u64)un;v=(u64)vn;
      u128 m=(u128)b*B*u,n=(u128)a*A*v;
      if(m>maxM){stopped=true;break;}
      if(m>=h+1&&n>=h+2&&((m+h)&1)&&((n+h+1)&1)){
        u128 num=(u128)h*(3*m*m+(u128)h*h-1);
        u128 num2=(u128)(h+1)*(3*n*n+(u128)(h+1)*(h+1)-1);
        assert(num%12==0&&num==num2);
        u128 Nwide=num/12;
        if(Nwide>Nmax){stopped=true;break;}
        ++validPairs;
        u64 N=(u64)Nwide;
        if(seen.insert(N).second){
          ++uniqueN;
          auto rr=representations(N);
          ++checked;
          if(rr.size()>maxrep) maxrep=rr.size();
          if(rr.size()>=4){
            printf("N=%llu count=%zu reps",(unsigned long long)N,rr.size());
            for(auto z:rr)
              printf(" [%llu,%llu](L=%llu)",
                (unsigned long long)z.s,
                (unsigned long long)(z.s+z.d-1),
                (unsigned long long)z.d);
            printf("\n");fflush(stdout);
          }
          if(rr.size()>=5){
            fprintf(stderr,"FOUND FIVE N=%llu\n",(unsigned long long)N);
            return 0;
          }
        }
      }
    }
    assert(stopped);
    if(h%100000==0)
      fprintf(stderr,"h=%llu validPairs=%llu uniqueN=%llu checked=%llu maxrep=%llu\n",
        (unsigned long long)h,(unsigned long long)validPairs,
        (unsigned long long)uniqueN,(unsigned long long)checked,
        (unsigned long long)maxrep);
  }
  fprintf(stderr,"done H=%llu Nmax=%llu validPairs=%llu uniqueN=%llu checked=%llu maxrep=%llu\n",
    (unsigned long long)H,(unsigned long long)Nmax,
    (unsigned long long)validPairs,(unsigned long long)uniqueN,
    (unsigned long long)checked,(unsigned long long)maxrep);
}
