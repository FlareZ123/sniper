// Exact two-row skew-cell h* root census using GMP integers; no floating point.
// Build: g++ -O3 -std=c++17 two_row_census76.cpp -lgmpxx -lgmp -o census76
// Run: ./census76 FIRST_TOTAL LAST_TOTAL
#include <gmpxx.h>
#include <vector>
#include <iostream>
#include <algorithm>
#include <cassert>
#include <cstdlib>
using Z=mpz_class;
using P=std::vector<Z>; // ascending coefficients
static void trim(P& p){while(!p.empty() && p.back()==0)p.pop_back();}
static void primitive(P& p){
  Z g=0;
  for(const Z& v:p){mpz_gcd(g.get_mpz_t(),g.get_mpz_t(),v.get_mpz_t());if(g==1)return;}
  if(g>1)for(Z& v:p)mpz_divexact(v.get_mpz_t(),v.get_mpz_t(),g.get_mpz_t());
}
static P deriv(const P& p){P q;for(size_t i=1;i<p.size();++i)q.push_back(p[i]*i);return q;}
static int sg(const Z& z){return mpz_sgn(z.get_mpz_t());}
// Returns an integer polynomial equal to a positive rational multiple of
// the negative ordinary rational remainder. The gcd normalization is positive.
static P negrem(P r,const P& q){
  assert(!q.empty()); const Z lc=q.back(), L=abs(lc); const int s=sg(lc);
  while(r.size()>=q.size()){
    const size_t k=r.size()-q.size(); Z a=s*r.back();
    for(auto& v:r)v*=L;
    for(size_t j=0;j<q.size();++j)r[k+j]-=a*q[j];
    trim(r); if(!r.empty())primitive(r);
  }
  for(auto& v:r)v=-v;
  return r;
}
static void variation(int sign,int& prev,int& v){if(sign!=0){if(prev!=0&&sign!=prev)++v;prev=sign;}}
struct Count{int distinct,multiplicity,gcdDegree;};
static Count rootcount(P p){
  if(p.size()<2)return {0,0,0};
  P a=p,b=deriv(p); primitive(a); primitive(b);
  int vm=0,v0=0,pm=0,p0=0;
  auto record=[&](const P& f){variation((f.size()%2==0?-1:1)*sg(f.back()),pm,vm);variation(sg(f[0]),p0,v0);};
  record(a); record(b);
  while(true){P r=negrem(a,b);if(r.empty())break;record(r);a=std::move(b);b=std::move(r);}
  int d=vm-v0, gd=int(b.size())-1; assert(d>=0&&d<=int(p.size())-1);
  if(gd>0){assert(gd<int(p.size())-1);return {d,d+rootcount(b).multiplicity,gd};}
  return {d,d,0};
}
static std::vector<std::vector<Z>> C;
static Z choose(int n,int k){return n<0||k<0||k>n?Z(0):C.at(n).at(k);}
static P poly(int s,int b,int c){P h;for(int k=0;k<=b;++k){Z v=choose(s,k)*choose(b,k)-choose(s+c-1,k-1)*choose(b-c+1,k+1);assert(v>=0);h.push_back(v);}assert(h[0]==1);trim(h);return h;}
int main(int argc,char**argv){
  assert(argc==3);int lo=atoi(argv[1]),hi=atoi(argv[2]);assert(lo>=2&&hi>=lo&&hi<=500);
  C.resize(hi+2);for(int n=0;n<=hi+1;++n){C[n].resize(n+1);C[n][0]=C[n][n]=1;for(int k=1;k<n;++k)C[n][k]=C[n-1][k-1]+C[n-1][k];}
  size_t total=0,bad=0,repeated=0;
  for(int N=lo;N<=hi;++N){size_t ct=0,nb=0,rep=0;
    for(int b=1;b<=N/2;++b){int s=N-b;
      for(int c=0;c<=b;++c){P p=poly(s,b,c);Count r=rootcount(p);++ct;if(r.gcdDegree>0)++rep;
        if(r.multiplicity!=int(p.size())-1){++nb;std::cout<<"BAD "<<N<<" s="<<s<<" b="<<b<<" c="<<c<<" degree="<<p.size()-1<<" negativeDistinct="<<r.distinct<<" negativeMultiplicity="<<r.multiplicity<<" gcdDegree="<<r.gcdDegree<<"\n";}
      }
    }
    total+=ct;bad+=nb;repeated+=rep;std::cout<<"N="<<N<<" count="<<ct<<" nonreal="<<nb<<" repeated="<<rep<<"\n"<<std::flush;
  }
  std::cout<<"TOTAL "<<total<<" NONREAL "<<bad<<" REPEATED "<<repeated<<"\n";
}
