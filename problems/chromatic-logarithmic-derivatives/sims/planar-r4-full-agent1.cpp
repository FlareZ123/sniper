#include <gmpxx.h>
#ifdef __AVX512DQ__
#include <immintrin.h>
#endif
#include <array>
#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <limits>
#include <vector>
using namespace std;
using I=__int128_t;using Z=mpz_class;using W=array<int,9>;using P=vector<long long>;using Terms=vector<pair<int,long long>>;
constexpr int MAXM=59,K=56,S=16;
// coordinates 01,02,03,04,12,13,14,23,24
constexpr array<pair<int,int>,9> edges={{{0,1},{0,2},{0,3},{0,4},{1,2},{1,3},{1,4},{2,3},{2,4}}};
array<int,5> degrees(const W&w){array<int,5>d{};for(int e=0;e<9;e++){auto [i,j]=edges[e];d[i]+=w[e];d[j]+=w[e];}return d;}
constexpr int ei[5][5]={{-1,0,1,2,3},{0,-1,4,5,6},{1,4,-1,7,8},{2,5,7,-1,-1},{3,6,8,-1,-1}};
int edgeidx(int i,int j){return ei[i][j];}
vector<array<int,9>> perms(){vector<array<int,9>>out;array<int,3>a={0,1,2};do{for(int b=0;b<2;b++){array<int,5>p={a[0],a[1],a[2],3+b,4-b};array<int,9>q{};for(int i=0;i<9;i++)q[i]=edgeidx(p[edges[i].first],p[edges[i].second]);out.push_back(q);}}while(next_permutation(a.begin(),a.end()));return out;}
const auto group=perms();
// Equator edges sorted. Pole columns lex sorted. For equal equator weights use full stabilizer.
// Compare in order 01,02,12,03,13,23,04,14,24.
constexpr array<int,9> ord={0,1,4,2,5,7,3,6,8};
bool canonical(const W&w){for(auto&p:group){for(int j:ord){if(w[p[j]]<w[j])return false;if(w[p[j]]>w[j])break;}}return true;}
// Full S5 reduction across all choices of the missing pair. First maximize
// the sorted equator triple, then minimize the pole columns lexicographically.
// This is an orbit-invariant total order on eligible labeled representatives.
bool fullcanonical(const W&w){
 const array<int,3> eq={w[0],w[1],w[4]};
 const array<int,6> poles={w[2],w[5],w[7],w[3],w[6],w[8]};
 auto get=[&](int a,int b){int k=ei[a][b];return k<0?0:w[k];};
 for(int e=0;e<9;e++)if(w[e]==0){
  auto [u,v]=edges[e];array<int,3> r;int k=0;for(int a=0;a<5;a++)if(a!=u&&a!=v)r[k++]=a;
  array<int,3> t={get(r[0],r[1]),get(r[0],r[2]),get(r[1],r[2])};sort(t.begin(),t.end());
  if(t>eq)return false;if(t<eq)continue;
  do{
   if(array<int,3>{get(r[0],r[1]),get(r[0],r[2]),get(r[1],r[2])}!=eq)continue;
   array<int,3> a={get(r[0],u),get(r[1],u),get(r[2],u)},b={get(r[0],v),get(r[1],v),get(r[2],v)};
   if(a>b)swap(a,b);array<int,6> c={a[0],a[1],a[2],b[0],b[1],b[2]};if(c<poles)return false;
  }while(next_permutation(r.begin(),r.end()));
 }
 return true;
}
struct Partition{int r;uint16_t mask;};
void recpart(vector<Partition>&out,array<int,5>&a,int j,int mx){if(j==5){uint16_t mask=0;for(int e=0;e<9;e++)if(a[edges[e].first]!=a[edges[e].second])mask|=1u<<e;out.push_back({mx+1,mask});return;}for(int k=0;k<=mx+1;k++){a[j]=k;recpart(out,a,j+1,max(mx,k));}}
vector<Partition> parts(){vector<Partition>out;array<int,5>a{};recpart(out,a,1,0);assert(out.size()==52);return out;}
const auto partitions=parts();
// Direct partition formulas: 15 bipartitions (singletons and pairs), 25 triples
// (one triple + two singletons, or two pairs + singleton), 10 four-block partitions,
// and the five-block partition. Include the missing edge as zero.
Terms rpoly(const W&w,int m,const array<int,5>&d){
 array<long long,MAXM+1> p{};p[0]=1;
 int mat[5][5]{};for(int e=0;e<9;e++){auto[i,j]=edges[e];mat[i][j]=mat[j][i]=w[e];}
 for(int i=0;i<5;i++){assert(d[i]>=3);--p[d[i]-1];}
 for(int i=0;i<5;i++)for(int j=i+1;j<5;j++){
  int cut=d[i]+d[j]-2*mat[i][j];assert(cut>=3);--p[cut-1];
  int u=m-mat[i][j];assert(u>=3);--p[u-3];p[u-2]-=3;p[u-1]-=2;
 }
 for(int i=0;i<5;i++)for(int j=i+1;j<5;j++)for(int k=j+1;k<5;k++){
  int u=m-mat[i][j]-mat[i][k]-mat[j][k];assert(u>=2);++p[u-2];++p[u-1];
 }
 for(int i=0;i<5;i++){
  int v[4],t=0;for(int j=0;j<5;j++)if(i!=j)v[t++]=j;
  for(int j=1;j<4;j++){
   int a=v[0],b=v[j],c,e;
   t=0;int q[2];for(int k=1;k<4;k++)if(k!=j)q[t++]=v[k];c=q[0];e=q[1];
   int u=m-mat[a][b]-mat[c][e];assert(u>=2);++p[u-2];++p[u-1];
  }
 }
 ++p[m-4];p[m-3]+=6;p[m-2]+=11;p[m-1]+=6;
 Terms r;for(int i=0;i<=m;i++)if(p[i])r.push_back({i,p[i]});return r;
}
Terms slowr(const W&w,int m){P p(m+1);for(auto part:partitions){int c=0;for(int e=0;e<9;e++)if(part.mask>>e&1)c+=w[e];P a{1};for(int j=0;j<part.r-1;j++){P b(a.size()+1);for(size_t k=0;k<a.size();k++){b[k]+=a[k];b[k+1]+=j*a[k];}a=move(b);}for(int i=0;i<(int)a.size();i++)if(a[i])p[c-part.r+1+i]+=(part.r%2?1:-1)*a[i];}Terms r;for(int i=0;i<=m;i++)if(p[i])r.push_back({i,p[i]});return r;}
P oldnumerator(const Terms&r,int m){P p(2*m+1);for(size_t i=0;i<r.size();i++)for(size_t j=i;j<r.size();j++){
 auto [a,c]=r[i];auto [b,d]=r[j];long long prod=c*d;long long t=prod*(i==j?m-a:2*m-(a-b)*(a-b)-a-b);long long sq=prod*(i==j?1:2);
 p[a+b]+=t-3*sq;p[a+b+1]-=2*t;p[a+b+2]+=t;
 }return p;}
P numerator(const Terms&r,int m){
 // U_i=(M-i(i+1)/2)[z^i]R^2+2[z^i](DR)^2.
 // Compute two sparse convolutions, then one linear pass.
 array<long long,2*MAXM+1> rr{},dd{};
 for(size_t j=0;j<r.size();j++){
  auto [a,c]=r[j];rr[2*a]+=c*c;dd[2*a]+=a*a*c*c;
  for(size_t k=j+1;k<r.size();k++){auto[b,d]=r[k];long long t=2*c*d;rr[a+b]+=t;dd[a+b]+=a*b*t;}
 }
 P p(2*m+1);for(int i=0;i<2*m-1;i++){
  long long u=(m-i*(i+1)/2)*rr[i]+2*dd[i];p[i]+=u-3*rr[i];p[i+1]-=2*u;p[i+2]+=u;
 }return p;
}
I flordiv(I a,I b){assert(b>0);return a>=0?a/b:-((-a+b-1)/b);}
long long fall8(int x){long long t=1;for(int j=0;j<8;j++)t*=x-j;return t;}
struct Basis{int d,n;long long num;vector<vector<uint64_t>> floorb;vector<Z> fac;
 int blocks;vector<int64_t> coarse,coarse30;
 explicit Basis(int m):d(2*m),n(d-8),num(fall8(d)),floorb(n+1,vector<uint64_t>(n+1)),fac(n+1),blocks((n+8)/8),coarse((n+1)*blocks*8),coarse30((n+1)*blocks*8){
  Z unit=Z(1)<<K;for(int i=0;i<=n;i++){Z u=unit,v=1;for(int j=0;j<=i;j++){Z q=u/v;floorb[i][j]=q.get_ui();u*=i-j;v*=d-j;}}
  fac[0]=1;for(int i=1;i<=n;i++)fac[i]=fac[i-1]*i;
  for(int i=0;i<=n;i++)for(int j=0;j<=i;j++){int k=(i/8*(n+1)+j)*8+i%8;coarse[k]=floorb[i][j]>>(K-32);coarse30[k]=floorb[i][j]>>(K-30);}
 }
 // Lower bounds for P's degree-d Bernstein coefficients at indices 0..n.
 // The positive quotient factor preserves their signs. This path avoids
 // multiplication/division by falling factorials unless bisection is needed.
 bool direct(const P&p)const{
  long long neg=0,norm=0;for(long long v:p){neg+=v<0?-v:0;norm+=llabs(v);}assert(norm<(1LL<<30));
  bool positive=false;
  for(int block=0;block<blocks;block++){
   int lo=block*8,hi=min(n,lo+7);const auto* f=coarse.data()+block*(n+1)*8;
   alignas(64) int64_t a[8];
#if defined(__AVX512IFMA__)
   // Accumulate products modulo 2^52. The norm bound ensures the signed
   // representative is the *exact* dot product, with no floating arithmetic.
   if(norm<(1LL<<21)){
    const auto* ff=(norm<(1LL<<19)?coarse.data():coarse30.data())+block*(n+1)*8;
    __m512i v=_mm512_set1_epi64((-neg)&((1LL<<52)-1));
    for(int j=0;j<=hi;j++)if(p[j])v=_mm512_madd52lo_epu64(v,_mm512_set1_epi64(p[j]),_mm512_loadu_si512(ff+8*j));
    v=_mm512_srai_epi64(_mm512_slli_epi64(v,12),12);
    _mm512_store_si512(a,v);
   }else{
    __m512i v=_mm512_set1_epi64(-neg);
    for(int j=0;j<=hi;j++)if(p[j])v=_mm512_add_epi64(v,_mm512_mullo_epi64(_mm512_set1_epi64(p[j]),_mm512_loadu_si512(f+8*j)));
    _mm512_store_si512(a,v);
   }
#elif defined(__AVX512DQ__)
   __m512i v=_mm512_set1_epi64(-neg);
   for(int j=0;j<=hi;j++)if(p[j])v=_mm512_add_epi64(v,_mm512_mullo_epi64(_mm512_set1_epi64(p[j]),_mm512_loadu_si512(f+8*j)));
   _mm512_store_si512(a,v);
#else
   for(int k=0;k<8;k++)a[k]=-neg;
   for(int j=0;j<=hi;j++)if(p[j])for(int k=0;k<8;k++)a[k]+=p[j]*f[8*j+k];
#endif
   for(int i=lo;i<=hi;i++){
    if(a[i-lo]>0){positive=true;continue;}if(a[i-lo]==0)continue;
    I b=-neg;const auto&f56=floorb[i];for(int j=0;j<=i;j++)b+=(I)p[j]*f56[j];
    if(b<0)return false;positive|=b>0;
   }
  }
  return positive;
 }
 vector<long long> lower(const P&p)const{
  vector<long long> b(n+1);long long neg=0,norm=0;for(long long v:p){neg+=v<0?-v:0;norm+=llabs(v);}assert(norm<(1LL<<32));
  for(int i=0;i<=n;i++){
   I a=-neg;const auto&f=floorb[i];for(int j=0;j<=i;j++)a+=(I)p[j]*f[j];
   if(a>((I(1)<<125)/num)||a<-(I(1)<<125)/num)return {};
   I q=flordiv(a*num,(I)fall8(d-i)<<(K-S));
   if(q<-(I(1)<<61))return {};if(q>(I(1)<<61))q=I(1)<<61;
   b[i]=(long long)q;
  }return b;
 }
 vector<Z> exact(P p)const{
  for(int j=0;j<8;j++){I u=0;for(auto &v:p){u+=v;assert(u>numeric_limits<long long>::min()&&u<numeric_limits<long long>::max());v=(long long)u;}assert(p.back()==0);p.pop_back();}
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
struct Result{int kind;uint64_t a,b;};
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
long long orbits=0;bool failed=false;int minA=0,maxA=MAXM;
void check(const W&w,int m,const Basis&bs){
 auto d=degrees(w);if(*min_element(d.begin(),d.end())<3)return;
 for(int i=0;i<5;i++)for(int j=i+1;j<5;j++){int e=edgeidx(i,j);if(d[i]+d[j]-2*(e<0?0:w[e])<3)return;}
 if((w[0]==w[1]||w[1]==w[4])&&!canonical(w))return;
 if(!fullcanonical(w))return;
 ++orbits;auto r=rpoly(w,m,d);if(orbits<=1000)assert(r==slowr(w,m));auto p=numerator(r,m);if(orbits<=1000)assert(p==oldnumerator(r,m));if(bs.direct(p)){fastcount++;leaves++;return;}if(fastcert(bs.lower(p))){fastcount++;return;}exactcount++;auto v=exactcert(bs.exact(p));if(v.kind==2){cerr<<"UNRESOLVED m="<<m<<" w=";for(int x:w)cerr<<x<<",";cerr<<"\n";failed=true;return;}
 if(v.kind==1){assert(v.a>0&&v.a<v.b);Z t=eval(p,v.a,v.b);assert(t<=0);witnesses++;cout<<"WITNESS m="<<m<<" z="<<v.a<<"/"<<v.b<<" sign="<<mpz_sgn(t.get_mpz_t())<<" w=";for(int x:w)cout<<x<<",";cout<<"\n";}
}
void run(int m,const Basis&bs){
 W w{};
 // Sort equator edge weights by S3. Sort columns (03,13,23) <= (04,14,24).
 for(int a=minA;a<=min(maxA,m/3);a++)for(int b=a;a+2*b<=m;b++)for(int c=b;a+b+c<=m;c++){
  w[0]=a;w[1]=b;w[4]=c;int r=m-a-b-c;
  for(int p=0;2*p<=r;p++)for(int q=p;p+q<=r;q++){
   w[2]=p;w[3]=q;int r2=r-p-q;
   for(int s=0;s<=r2;s++)for(int t=(p==q?s:0);s+t<=r2;t++){
    w[5]=s;w[6]=t;int r3=r2-s-t;
    for(int u=0;u<=r3;u++){
     int v=r3-u;if(p==q&&s==t&&u>v)break;w[7]=u;w[8]=v;check(w,m,bs);if(failed)return;
    }
   }
  }
 }
}
int main(int argc,char**argv){int lo=argc>1?atoi(argv[1]):8,hi=argc>2?atoi(argv[2]):MAXM;minA=argc>3?atoi(argv[3]):0;maxA=argc>4?atoi(argv[4]):MAXM;assert(8<=lo&&lo<=hi&&hi<=MAXM);assert(0<=minA&&minA<=maxA);
 for(int m=lo;m<=hi;m++){Basis bs(m);long long o0=orbits,f0=fastcount,e0=exactcount,w0=witnesses,l0=leaves,s0=splits;auto start=chrono::steady_clock::now();run(m,bs);if(failed)return 1;
 cout<<"m="<<m<<" a="<<minA<<".."<<maxA<<" orbits="<<orbits-o0<<" fast="<<fastcount-f0<<" exact="<<exactcount-e0<<" witnesses="<<witnesses-w0<<" leaves="<<leaves-l0<<" splits="<<splits-s0<<" maxdepth="<<maxdepth<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
 }
 cout<<"PASS total="<<orbits<<" fast="<<fastcount<<" exact="<<exactcount<<" witnesses="<<witnesses<<" leaves="<<leaves<<" splits="<<splits<<" maxdepth="<<maxdepth<<endl;
}
