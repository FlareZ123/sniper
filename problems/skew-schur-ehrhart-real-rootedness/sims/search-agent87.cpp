// Exact counterexample search: literal Jacobi--Trudi evaluations, Ehrhart
// transform at sharp free-coordinate dimension, signed GMP Sturm counts.
// Randomness selects input shapes only; every root count is exact.
#include <gmpxx.h>
#include <algorithm>
#include <cassert>
#include <chrono>
#include <iostream>
#include <numeric>
#include <random>
#include <set>
#include <sstream>
#include <string>
#include <vector>
using namespace std;
using Z=mpz_class;
using P=vector<Z>;
static Z C(long n,unsigned k){ if(n<0||n<long(k))return 0; Z z;mpz_bin_uiui(z.get_mpz_t(),n,k);return z;}
static int sg(const Z&z){return mpz_sgn(z.get_mpz_t());}
static void trim(P&p){while(!p.empty()&&p.back()==0)p.pop_back();}
static void primitive(P&p){Z g=0;for(auto&v:p){mpz_gcd(g.get_mpz_t(),g.get_mpz_t(),v.get_mpz_t());if(g==1)return;}if(g>1)for(auto&v:p)mpz_divexact(v.get_mpz_t(),v.get_mpz_t(),g.get_mpz_t());}
static P derivative(const P&p){P q;for(size_t i=1;i<p.size();++i)q.push_back(p[i]*i);return q;}
static P negrem(P a,const P&b){
  Z lc=b.back(),L=abs(lc);int s=sg(lc);
  while(a.size()>=b.size()){
    size_t off=a.size()-b.size();Z v=s*a.back();
    for(Z&x:a)x*=L;
    for(size_t j=0;j<b.size();++j)a[off+j]-=v*b[j];
    trim(a);if(!a.empty())primitive(a);
  }
  for(Z&x:a)x=-x;return a;
}
static void var(int v,int&p,int&n){if(v){if(p&&p!=v)++n;p=v;}}
static int realmult(P a){
  if(a.size()<2)return 0;
  const int deg=a.size()-1;
  P b=derivative(a);primitive(a);primitive(b);
  int vm=0,v0=0,pm=0,p0=0;
  auto rec=[&](const P&q){var((q.size()%2==0?-1:1)*sg(q.back()),pm,vm);var(sg(q.front()),p0,v0);};
  rec(a);rec(b);
  while(true){P p=negrem(a,b);if(p.empty())break;rec(p);a=move(b);b=move(p);}
  int d=vm-v0;
  assert(0<=d&&d<=deg);
  if(b.size()>1){assert(int(b.size())-1<deg);d+=realmult(b);}
  return d;
}
static Z det(vector<P>a){
  int n=a.size(),sign=1;Z p=1;
  if(n==0)return 1;
  for(int j=0;j<n-1;++j){
    if(a[j][j]==0){int i=j+1;while(i<n&&a[i][j]==0)++i;if(i==n)return 0;swap(a[j],a[i]);sign=-sign;}
    Z q=a[j][j];
    for(int i=j+1;i<n;++i){
      for(int l=j+1;l<n;++l){
        Z v=a[i][l]*q-a[i][j]*a[j][l];
        assert(mpz_divisible_p(v.get_mpz_t(),p.get_mpz_t()));
        mpz_divexact(a[i][l].get_mpz_t(),v.get_mpz_t(),p.get_mpz_t());
      }
      a[i][j]=0;
    }
    p=q;
  }
  return sign*a.back().back();
}
struct Shape{int k;vector<int>lam,mu;};
static int dim(const Shape&s){
  const int r=s.lam.size(),k=s.k;int d=0;
  for(int i=0;i<r;++i)for(int j=1;j<k;++j){
    int lo=max(s.mu[i],i+k-j<r?s.lam[i+k-j]:0);
    int hi=min(s.lam[i],i-j>=0?s.mu[i-j]:s.lam[0]);
    if(lo>hi)return -1;
    d+=lo<hi;
  }
  return d;
}
static Z ehr(const Shape&s,int n){
  int r=s.lam.size(),k=s.k;
  vector<P>a(r,P(r));
  for(int i=0;i<r;++i)for(int j=0;j<r;++j){
    long m=long(n)*(s.lam[i]-s.mu[j])+j-i;
    a[i][j]=m<0?Z(0):C(m+k-1,k-1);
  }
  return det(move(a));
}
static P hstar(const Shape&s,int d){
  P v(d+2),bin(d+2),h(d+2);
  for(int n=0;n<=d+1;++n){v[n]=ehr(s,n);assert(v[n]>0);bin[n]=C(d+1,n);if(n&1)bin[n]=-bin[n];}
  for(int n=0;n<=d+1;++n){for(int i=0;i<=n;++i)h[n]+=bin[i]*v[n-i];assert(h[n]>=0);}
  assert(h[0]==1&&h[d+1]==0);
  trim(h);
  for(auto&x:h)assert(x>0); // Ehrhart h* may have gaps in general: this search aborts, never asserts RR from gaps.
  return h;
}
static string repr(const Shape&s){ostringstream o;o<<"k="<<s.k<<" lam=";for(int x:s.lam)o<<x<<",";o<<" mu=";for(int x:s.mu)o<<x<<",";return o.str();}
static mt19937_64 gen;
static int R(int a,int b){assert(a<=b);return uniform_int_distribution<int>(a,b)(gen);}
static Shape rows(int r,int k,int wmax,int mode){
  vector<int>w(r),o(r-1),l(r),m(r);
  for(int&i:w)i=R(1,wmax);
  for(int i=0;i<r-1;++i){
    if(mode==0)o[i]=R(1,min(w[i],w[i+1]));
    if(mode==1)o[i]=1;
    if(mode==2)o[i]=max(1,min(w[i],w[i+1])-R(0,1));
  }
  l[r-1]=w[r-1];
  for(int i=r-2;i>=0;--i){m[i]=l[i+1]-o[i];l[i]=m[i]+w[i];}
  return {k,l,m};
}
static Shape cols(int k,int W){
  int a=0,b=R(1,k);vector<int>u{a},v{b};
  for(int i=1;i<W;++i){
    int nexta=a+R(0,b-a-1);
    int nextb=R(b,nexta+k);
    a=nexta;b=nextb;u.push_back(a);v.push_back(b);
  }
  vector<int>l(b),m(b);
  for(int i=1;i<=b;++i){for(int x:v)l[i-1]+=x>=i;for(int x:u)m[i-1]+=x>=i;}
  return {k,l,m};
}
static Shape two(int k,int rr,int x,int y){return{k,{rr+x+y,rr+y},{y,0}};}
int main(int argc,char**argv){
  assert(argc==4);
  int shard=atoi(argv[1]),goal=atoi(argv[2]),cap=atoi(argv[3]);
  assert(shard>=0&&shard<=3&&goal>0&&cap>=10&&cap<=160);
  gen.seed(0x87f0cafeULL+uint64_t(shard)*0x1000193ULL);
  // Independent small literal sanity checks.
  Shape single{3,{1},{0}};assert(dim(single)==2);assert(ehr(single,0)==1&&ehr(single,1)==3&&ehr(single,2)==6);assert(hstar(single,2)==P{Z(1)});
  Shape sq{3,{2,2},{0,0}};assert(ehr(sq,1)==6);assert(dim(sq)==2);
  set<string>seen;int done=0,bad=0,rejected=0,maxd=0,maxdeg=0;
  long long evals=0;
  auto start=chrono::steady_clock::now();
  for(int trial=0;done<goal&&trial<goal*200;++trial){
    Shape s;
    if(shard==0){s=rows(R(3,5),R(6,25),R(2,7),R(0,2));}
    if(shard==1){s=rows(R(5,12),R(4,17),R(2,5),R(0,2));}
    if(shard==2){s=cols(R(4,14),R(2,7));}
    if(shard==3){s=two(R(16,cap/2+1),R(1,7),R(1,8),R(1,12));if(trial%3==0)s=rows(3,R(10,cap/3+1),R(2,4),R(0,2));}
    int d=dim(s);
    if(d<6||d>cap||s.lam.size()>18||!seen.insert(repr(s)).second){++rejected;continue;}
    P h=hstar(s,d);evals+=d+2;
    int deg=h.size()-1,rr=realmult(h);assert(rr<=deg);
    ++done;maxd=max(maxd,d);maxdeg=max(maxdeg,deg);
    if(rr<deg){
      ++bad;
      cout<<"NONREAL "<<repr(s)<<" dim="<<d<<" degree="<<deg<<" negativeMultiplicity="<<rr<<"\n";
      cout<<"H=";for(auto&x:h)cout<<x<<",";cout<<"\n"<<flush;
      return 2;
    }
    if(done%10==0)cout<<"progress shard="<<shard<<" done="<<done<<" evaluations="<<evals<<" maxDimension="<<maxd<<" sec="<<chrono::duration_cast<chrono::seconds>(chrono::steady_clock::now()-start).count()<<endl;
  }
  assert(done==goal);
  cout<<"PASS shard="<<shard<<" exactShapes="<<done<<" rejected="<<rejected<<" determinantEvaluations="<<evals<<" maxDimension="<<maxd<<" maxDegree="<<maxdeg<<" nonreal="<<bad<<endl;
}
