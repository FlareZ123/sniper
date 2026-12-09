// Exact rank-three chromatic log-curvature certificate.
// g++ -O3 -std=c++17 rank3_cert.cpp -lgmpxx -lgmp -o rank3_cert
#include <gmpxx.h>
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <vector>
using namespace std;
using I=__int128_t;using U=__uint128_t;using Z=mpz_class;
using W=array<int,6>;using P=vector<long long>;using Terms=vector<pair<int,long long>>;
constexpr int K=56,S=16,MAXM=65;
array<int,7> cuts(const W&w){auto [a,f,b,e,c,d]=w;return {a+b+c,a+d+e,b+d+f,c+e+f,b+c+d+e,a+c+d+f,a+b+e+f};}
Terms rpoly(const W&w,int m){auto c=cuts(w);P p(m+1);p[0]=1;for(int u:c)p[u-1]--;for(int u:w){assert(m-u>=3);p[m-u-2]++;p[m-u-1]++;}p[m-3]--;p[m-2]-=3;p[m-1]-=2;Terms r;for(int i=0;i<=m;i++)if(p[i])r.push_back({i,p[i]});return r;}
vector<W> weights(int m){vector<W> ans;for(int a=0;a<=m/6;a++)for(int f=a; a+f+4*a<=m;f++)for(int b=a;b<=m/4;b++)for(int e=(b==a?max(b,f):b);a+f+b+e+2*b<=m;e++)for(int c=b;c<=m-a-f-b-e;c++){
 int d=m-a-f-b-e-c;if(c>d||(c==b&&d<e))continue;
 W w={a,f,b,e,c,d};auto z=cuts(w);if(*min_element(z.begin(),z.end())>=3)ans.push_back(w);
 if(a!=f&&b!=e&&c!=d){swap(w[4],w[5]);z=cuts(w);if(*min_element(z.begin(),z.end())>=3)ans.push_back(w);}
 }return ans;}
P numerator(const Terms&r,int m){P p(2*m+1);for(size_t i=0;i<r.size();i++)for(size_t j=i;j<r.size();j++){
 auto [a,c]=r[i];auto [b,d]=r[j];long long prod=c*d;long long t=prod*(i==j?m-a:2*m-(a-b)*(a-b)-a-b);long long sq=prod*(i==j?1:2);
 p[a+b]+=t-2*sq;p[a+b+1]-=2*t;p[a+b+2]+=t;
 }return p;}
I flordiv(I a,I b){assert(b>0);return a>=0?a/b:-((-a+b-1)/b);}
long long fall6(int x){long long t=1;for(int j=0;j<6;j++)t*=x-j;return t;}
struct Basis{int d,n;long long num;vector<vector<uint64_t>> floorb;vector<Z> fac;
 explicit Basis(int m):d(2*m),n(d-6),num(fall6(d)),floorb(n+1,vector<uint64_t>(n+1)),fac(n+1){
  Z unit=Z(1)<<K;for(int i=0;i<=n;i++){Z u=unit,v=1;for(int j=0;j<=i;j++){Z q=u/v;floorb[i][j]=q.get_ui();u*=i-j;v*=d-j;}}
  fac[0]=1;for(int i=1;i<=n;i++)fac[i]=fac[i-1]*i;
 }
 vector<long long> lower(const P&p)const{
  vector<long long> b(n+1);long long neg=0,norm=0;for(long long v:p){neg+=v<0?-v:0;norm+=llabs(v);}assert(norm<(1LL<<25));
  for(int i=0;i<=n;i++){
   I a=-neg;const auto&f=floorb[i];for(int j=0;j<=i;j++)a+=(I)p[j]*f[j];
   I q=flordiv(a*num,(I)fall6(d-i)<<(K-S));
   if(q<-(I(1)<<61)||q>(I(1)<<61))return {}; // exact fallback
   b[i]=(long long)q;
  }return b;
 }
 vector<Z> exact(P p)const{
  // Divide (1-z)^6 by six prefix sums. Degree drops each time.
  for(int j=0;j<6;j++){I u=0;for(auto &v:p){u+=v;assert(u>numeric_limits<long long>::min()&&u<numeric_limits<long long>::max());v=(long long)u;}assert(p.back()==0);p.pop_back();}
  assert((int)p.size()==n+1);vector<Z>b(n+1);
  for(int i=0;i<=n;i++){Z t=fac[n];for(int j=0;j<=i;j++){
   if(p[j]>0)mpz_addmul_ui(b[i].get_mpz_t(),t.get_mpz_t(),p[j]);else if(p[j]<0)mpz_submul_ui(b[i].get_mpz_t(),t.get_mpz_t(),-p[j]);
   t*=i-j;t/=n-j?n-j:1;
  }}return b;
 }
};
long long leaves=0,splits=0,fastcount=0,exactcount=0,witnesses=0;int maxdepth=0;
bool fastcert(vector<long long>b,int depth=0){
 if(b.empty())return false;bool pos=false,nonneg=true;for(long long x:b){pos|=x>0;nonneg&=x>=0;}
 if(pos&&nonneg){leaves++;maxdepth=max(maxdepth,depth);return true;}
 if(depth>=12||b.front()<=0||b.back()<=0)return false;
 int n=b.size()-1;vector<long long>l(n+1),r(n+1);l[0]=b[0];r[n]=b[n];
 for(int j=1;j<=n;j++){for(int k=0;k<=n-j;k++){
   long long u=b[k]+b[k+1];b[k]=u>=0?u/2:-((-u+1)/2);
 }l[j]=b[0];r[n-j]=b[n-j];}
 if(l[n]<=0)return false;splits++;
 return fastcert(move(l),depth+1)&&fastcert(move(r),depth+1);
}
struct Result{int kind;uint64_t a,b;}; // 0 strict, 1 witness, 2 unresolved
Result exactcert(vector<Z>b,int depth=0,uint64_t j=0){
 if(b.front()<=0&&j>0)return {1,j,1ULL<<depth};
 if(b.back()<=0&&j+1<(1ULL<<depth))return {1,j+1,1ULL<<depth};
 bool pos=false,nonneg=true;for(auto &x:b){pos|=x>0;nonneg&=x>=0;}
 if(pos&&nonneg){leaves++;maxdepth=max(maxdepth,depth);return {0,0,0};}
 if(depth>=25)return {2,0,0};
 int n=b.size()-1;vector<Z>l(n+1),r(n+1);l[0]=b[0]<<n;r[n]=b[n]<<n;
 for(int h=1;h<=n;h++){for(int k=0;k<=n-h;k++)b[k]+=b[k+1];l[h]=b[0]<<(n-h);r[n-h]=b[n-h]<<(n-h);}
 if(l[n]<=0)return {1,2*j+1,1ULL<<(depth+1)};splits++;
 auto x=exactcert(move(l),depth+1,2*j);if(x.kind)return x;return exactcert(move(r),depth+1,2*j+1);
}
Z eval(const P&p,uint64_t a,uint64_t b){int n=p.size()-1;vector<Z>u(n+1),v(n+1);u[0]=v[0]=1;for(int i=1;i<=n;i++){u[i]=u[i-1]*a;v[i]=v[i-1]*b;}Z z=0;for(int i=0;i<=n;i++)if(p[i])z+=(long)p[i]*u[i]*v[n-i];return z;}
int main(int argc,char**argv){int lo=argc>1?atoi(argv[1]):6,hi=argc>2?atoi(argv[2]):MAXM;assert(6<=lo&&lo<=hi&&hi<=MAXM);long long total=0;
 for(int m=lo;m<=hi;m++){auto ws=weights(m);Basis bs(m);long long f0=fastcount,e0=exactcount,w0=witnesses,l0=leaves,s0=splits;
 for(auto&w:ws){auto p=numerator(rpoly(w,m),m);if(fastcert(bs.lower(p))){fastcount++;continue;}exactcount++;auto r=exactcert(bs.exact(p));if(r.kind==2){cerr<<"UNRESOLVED m="<<m<<" w=";for(int x:w)cerr<<x<<",";cerr<<"\n";return 1;}
  if(r.kind==1){assert(r.a>0&&r.a<r.b);Z v=eval(p,r.a,r.b);assert(v<=0);witnesses++;cout<<"WITNESS m="<<m<<" z="<<r.a<<"/"<<r.b<<" sign="<<mpz_sgn(v.get_mpz_t())<<" w=";for(int x:w)cout<<x<<",";cout<<"\n";}
 }
 total+=ws.size();cout<<"m="<<m<<" orbits="<<ws.size()<<" fast="<<fastcount-f0<<" exact="<<exactcount-e0<<" witnesses="<<witnesses-w0<<" leaves="<<leaves-l0<<" splits="<<splits-s0<<" maxdepth="<<maxdepth<<endl;
 }
 cout<<"PASS total="<<total<<" fast="<<fastcount<<" exact="<<exactcount<<" witnesses="<<witnesses<<" leaves="<<leaves<<" splits="<<splits<<" maxdepth="<<maxdepth<<endl;
}
