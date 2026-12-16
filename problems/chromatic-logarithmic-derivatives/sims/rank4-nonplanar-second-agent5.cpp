// Exact rank-four nonplanar second log-derivative certificate.
// g++ -O3 -std=c++17 rank4_nonplanar.cpp -lgmpxx -lgmp -o r4
#include <gmpxx.h>
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <vector>
using namespace std;
using I=__int128_t;using Z=mpz_class;
using W=array<int,9>;using P=vector<long long>;using Terms=vector<pair<int,long long>>;
constexpr int K=56,S=16,MAXM=57,B=4,FACT=8;
int root(array<int,6>&p,int i){while(i!=p[i])i=p[i];return i;}
int choose(int n,int k){int a=1;for(int j=0;j<k;j++)a=a*(n-j)/(j+1);return a;}
struct MaskTerm{int mask;array<int,5> co;vector<int> ix;};
vector<MaskTerm> flowterms(){array<int,512> rank{};for(int s=0;s<512;s++){
 array<int,6> p{0,1,2,3,4,5};for(int i=0;i<9;i++)if(s>>i&1)p[root(p,i/3)]=root(p,3+i%3);
 int c=0;for(int i=0;i<6;i++)c+=root(p,i)==i;rank[s]=__builtin_popcount(s)-6+c;
 }
 vector<MaskTerm> ts;int norm=0;for(int s=0;s<512;s++){array<int,5> f{},q{};int t=s;while(true){f[rank[t]]+=(__builtin_popcount(s^t)%2?-1:1);if(!t)break;t=(t-1)&s;}
 for(int j=0;j<=4;j++)for(int k=j;k<=4;k++)q[j]+=(j%2?-1:1)*choose(k,j)*f[k];
 bool nz=false;for(int j:q){nz|=j!=0;norm+=abs(j);}if(nz){MaskTerm a{s,q,{}};for(int i=0;i<9;i++)if(s>>i&1)a.ix.push_back(i);ts.push_back(move(a));}}
 assert(ts.size()==50&&norm==138);return ts;
}
Terms rpoly(const W&w,int m,const vector<MaskTerm>&ts){array<long long,MAXM+1> p{};for(auto&t:ts){int a=0;for(int j:t.ix)a+=w[j];for(int j=0;j<=4;j++)if(t.co[j]){assert(a>=j&&a-j<=m);p[a-j]+=t.co[j];}}
 Terms r;for(int i=0;i<=m;i++)if(p[i])r.push_back({i,p[i]});return r;}
bool canonical(const W&w){array<int,3> first{w[0],w[1],w[2]};for(int tr=0;tr<2;tr++){
 auto v=[&](int i,int j){return tr?w[3*j+i]:w[3*i+j];};
 for(int i=0;i<3;i++){array<int,3> s{v(i,0),v(i,1),v(i,2)};sort(s.begin(),s.end());if(s<first)return false;if(s>first)continue;
  array<int,3> cp{0,1,2};do{if(v(i,cp[0])!=first[0]||v(i,cp[1])!=first[1]||v(i,cp[2])!=first[2])continue;
   int x=(i+1)%3,y=(i+2)%3;array<int,3>a{v(x,cp[0]),v(x,cp[1]),v(x,cp[2])},b{v(y,cp[0]),v(y,cp[1]),v(y,cp[2])};if(b<a)swap(a,b);
   W t{first[0],first[1],first[2],a[0],a[1],a[2],b[0],b[1],b[2]};if(t<w)return false;
  }while(next_permutation(cp.begin(),cp.end()));
 }}return true;}
template<class Fun>void enumerate(int m,Fun f){for(int a=1;9*a<=m;a++)for(int b=a;a+2*b+6*a<=m;b++)for(int c=b;a+b+c+6*a<=m;c++)for(int d=a;a+b+c+d+5*a<=m;d++){
 if(d<b)continue;for(int g=d;a+b+c+d+g+4*a<=m;g++){if(d==b&&g<c)continue;
 for(int e=a;a+b+c+d+g+e+3*a<=m;e++)for(int ff=a;a+b+c+d+g+e+ff+2*a<=m;ff++)for(int h=a;a+b+c+d+g+e+ff+h+a<=m;h++){
 int i=m-a-b-c-d-g-e-ff-h;if(d==g&&(e>h||(e==h&&ff>i)))continue;
 W w{a,b,c,d,e,ff,g,h,i};if(canonical(w))f(w);
 }}}}
P numerator(const Terms&r,int m){P p(2*m+1);for(size_t i=0;i<r.size();i++)for(size_t j=i;j<r.size();j++){
 auto [a,c]=r[i];auto [b,d]=r[j];long long prod=c*d;long long t=prod*(i==j?m-a:2*m-(a-b)*(a-b)-a-b);long long sq=prod*(i==j?1:2);
 p[a+b]+=t-(B-1)*sq;p[a+b+1]-=2*t;p[a+b+2]+=t;
 }return p;}
I flordiv(I a,I b){assert(b>0);return a>=0?a/b:-((-a+b-1)/b);}
long long fall(int x){long long t=1;for(int j=0;j<FACT;j++)t*=x-j;return t;}
struct Basis{int d,n;long long num;vector<vector<uint64_t>> floorb;vector<Z> fac;
 explicit Basis(int m):d(2*m),n(d-FACT),num(fall(d)),floorb(n+1,vector<uint64_t>(n+1)),fac(n+1){
  Z unit=Z(1)<<K;for(int i=0;i<=n;i++){Z u=unit,v=1;for(int j=0;j<=i;j++){Z q=u/v;floorb[i][j]=q.get_ui();u*=i-j;v*=d-j;}}
  fac[0]=1;for(int i=1;i<=n;i++)fac[i]=fac[i-1]*i;
 }
 vector<long long> lower(const P&p)const{
  vector<long long> b(n+1);long long neg=0,norm=0;for(long long v:p){neg+=v<0?-v:0;norm+=llabs(v);}assert(norm<(1LL<<30));
  const I limit=((I(1)<<126)-1)/num;
  for(int i=0;i<=n;i++){
   I a=-neg;const auto&f=floorb[i];for(int j=0;j<=i;j++)a+=(I)p[j]*f[j];
   if(a>limit||a<-limit)return {};
   I q=flordiv(a*num,(I)fall(d-i)<<(K-S));
   if(q<-(I(1)<<61))return {};
   b[i]=(long long)min(q,I(1)<<61);
  }return b;
 }
 vector<Z> exact(P p)const{
  for(int j=0;j<FACT;j++){I u=0;for(auto &v:p){u+=v;assert(u>numeric_limits<long long>::min()&&u<numeric_limits<long long>::max());v=(long long)u;}assert(p.back()==0);p.pop_back();}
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
int main(int argc,char**argv){int lo=argc>1?atoi(argv[1]):9,hi=argc>2?atoi(argv[2]):MAXM;assert(9<=lo&&lo<=hi&&hi<=MAXM);long long total=0;auto ts=flowterms();
 for(int m=lo;m<=hi;m++){Basis bs(m);long long f0=fastcount,e0=exactcount,w0=witnesses,l0=leaves,s0=splits,ct=0;
 enumerate(m,[&](const W&w){ct++;auto p=numerator(rpoly(w,m,ts),m);if(fastcert(bs.lower(p))){fastcount++;return;}exactcount++;auto r=exactcert(bs.exact(p));if(r.kind==2){cerr<<"UNRESOLVED m="<<m<<" w=";for(int x:w)cerr<<x<<",";cerr<<"\n";exit(1);}
  if(r.kind==1){assert(r.a>0&&r.a<r.b);Z v=eval(p,r.a,r.b);assert(v<=0);witnesses++;cout<<"WITNESS m="<<m<<" z="<<r.a<<"/"<<r.b<<" sign="<<mpz_sgn(v.get_mpz_t())<<" w=";for(int x:w)cout<<x<<",";cout<<"\n";}
 });
 total+=ct;cout<<"m="<<m<<" orbits="<<ct<<" fast="<<fastcount-f0<<" exact="<<exactcount-e0<<" witnesses="<<witnesses-w0<<" leaves="<<leaves-l0<<" splits="<<splits-s0<<" maxdepth="<<maxdepth<<endl;
 }
 cout<<"PASS total="<<total<<" fast="<<fastcount<<" exact="<<exactcount<<" witnesses="<<witnesses<<" leaves="<<leaves<<" splits="<<splits<<" maxdepth="<<maxdepth<<endl;
}
