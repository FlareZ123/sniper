// Exact integer all-ratio AP certificates, cell-first GMP replay.
// g++ -O3 -std=c++17 APAllRatios22.cpp -lgmpxx -lgmp -o apgmp
#include <gmpxx.h>
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <utility>
#include <vector>
using namespace std;
using Z=mpz_class; using U=unsigned long; using I=long; using V=__uint128_t;
using Interval=pair<Z,Z>; using Atom=vector<pair<int,U>>; using Profile=vector<pair<int,U>>;
constexpr U L=1UL<<40, BITS=12, BASE=1UL<<BITS;
static_assert(sizeof(U)==8 && sizeof(I)==8);
static Z floorq(const Z&a,const Z&b){Z c;mpz_fdiv_q(c.get_mpz_t(),a.get_mpz_t(),b.get_mpz_t());return c;}
static Z ceilq(const Z&a,const Z&b){Z c;mpz_cdiv_q(c.get_mpz_t(),a.get_mpz_t(),b.get_mpz_t());return c;}
static Z power(U a,U b){Z c;mpz_ui_pow_ui(c.get_mpz_t(),a,b);return c;}
static Interval product(const Interval&a,const Interval&b){array<Z,4> c={Z(a.first*b.first),Z(a.first*b.second),Z(a.second*b.first),Z(a.second*b.second)};return {*min_element(c.begin(),c.end()),*max_element(c.begin(),c.end())};}
static pair<I,I> log_unit(const Z&a,const Z&b){
 assert(b<=a && a<=2*b);
 U z0=floorq(L*(a-b),a+b).get_ui(),z1=ceilq(L*(a-b),a+b).get_ui();
 U t0=z0,t1=z1,r0=V(z0)*z0/L,r1=(V(z1)*z1+L-1)/L,lo=0,hi=0;
 for(U k=0;k<16;k++){U d=2*k+1;lo+=t0/d;hi+=(t1+d-1)/d;t0=V(t0)*r0/L;t1=(V(t1)*r1+L-1)/L;}
 return {I(2*lo),I(2*hi+1)};
}
static pair<I,I> log2b;static vector<pair<I,I>> table;
static void init_logs(){assert(Z(18)*L<Z(8*33)*power(3,33));log2b=log_unit(2,1);for(U j=BASE;j<=2*BASE;j++)table.push_back(log_unit(j,BASE));}
static pair<I,I> ilog(const Z&n,bool precise=false){assert(n>0);int e=mpz_sizeinbase(n.get_mpz_t(),2)-1;pair<I,I> a,b;
 if(precise){Z d=Z(1)<<e;a=b=log_unit(n,d);}else{Z t;if(e>=int(BITS))t=n>>(e-BITS);else t=n<<(BITS-e);U j=t.get_ui()-BASE;assert(j<BASE);a=table[j];b=table[j+1];}
 return {a.first+e*log2b.first,b.second+e*log2b.second};
}
static pair<I,I> logprob(const Z&n,int exp){auto [a,b]=ilog(n);return {a-exp*log2b.second,b-exp*log2b.first};}
static vector<vector<U>> counts(int n){int S=n*(n-1)/2;vector<vector<U>> c(n+1,vector<U>(S+1));c[0][0]=1;for(int i=0;i<n;i++)for(int j=i+1;j>0;j--)for(int s=0;s+i<=S;s++)c[j][s+i]+=c[j-1][s];return c;}
static U binom(int n,int j){U c=1;for(int i=1;i<=j;i++)c=V(c)*(n-i+1)/i;return c;}
static void generic(const vector<vector<U>>&c){int n=c.size()-1;vector<Z> low(n+1),high(n+1);vector<U> C(n+1);map<U,pair<I,I>> cache;
 for(int j=0;j<=n;j++){C[j]=binom(n,j);auto a=ilog(Z(C[j]),true);low[j]=Z(C[j])*a.first;high[j]=Z(C[j])*a.second;U total=0;int x=0;for(int s=0;s<int(c[j].size());s++)if(U m=c[j][s]){total+=m;++x;assert(s>=j*(j-1)/2&&s<=j*(2*n-j-1)/2);auto it=cache.find(m);if(it==cache.end())it=cache.emplace(m,ilog(Z(m),true)).first;low[j]-=Z(m)*it->second.second;high[j]-=Z(m)*it->second.first;}assert(total==C[j]&&x==j*(n-j)+1);}
 for(int j=1;j<n;j++)assert(2*low[j]*C[j-1]*C[j+1]>Z(C[j])*(high[j-1]*C[j+1]+high[j+1]*C[j-1]));
}
struct Model{int n;vector<Atom> atoms;map<Atom,int> dict;vector<Profile> profiles;vector<pair<int,int>> ratios;
 explicit Model(int n,const vector<vector<U>>&c):n(n){set<pair<int,int>> rs;for(int j=1;j<=n;j++)for(int k=0;k<j;k++)for(int a=1;a<=k*(2*n-k-1)/2-j*(j-1)/2;a++){int d=j-k,g=gcd(a,d);rs.emplace(a/g,d/g);}for(auto [a,b]:rs){map<int,Atom> f;for(int j=0;j<=n;j++)for(int s=0;s<int(c[j].size());s++)if(U m=c[j][s])f[a*j+b*s].emplace_back(j,m);map<int,U> p;U sum=0;for(auto& [key,atom]:f){auto it=dict.find(atom);if(it==dict.end()){int id=atoms.size();atoms.push_back(atom);it=dict.emplace(atom,id).first;}p[it->second]++;for(auto [j,m]:atom)sum+=m;}assert(sum==(1UL<<n));profiles.emplace_back(p.begin(),p.end());ratios.emplace_back(a,b);}}
};
struct Cell{int n,k;U a,b,D;Z den;I shift;vector<Interval> W,F,G;vector<Z> vals;vector<unsigned char> have;
 Cell(const Model&m,U a,U b,int k):n(m.n),k(k),a(a),b(b),D(1UL<<k),den(power(D,n)),shift(I(64-__builtin_clzl(U(n)))*L),W(n+1),F(n+1),G(n+1),vals(m.atoms.size()),have(m.atoms.size(),0){
  for(int j=0;j<=n;j++){Z wl=power(a,j)*power(D-a,n-j),wr=power(b,j)*power(D-b,n-j);W[j]={min(wl,wr),max(wl,wr)};if(a*U(n)<U(j)*D && U(j)*D<b*U(n)){Z peak=ceilq(den*power(j,j)*power(n-j,n-j),power(n,n));W[j].second=max(W[j].second,peak);}F[j]=product(W[j],{Z(I(j)*I(D)-I(n)*I(b)),Z(I(j)*I(D)-I(n)*I(a))});
   auto v=[&](U x)->Z{return Z(j*(j-1))*D*D-2*Z(j*(n-1))*D*x+Z(n*(n-1))*x*x;};Z va=v(a),vb=v(b);Interval vj={min(va,vb),max(va,vb)};if(a*U(n)<U(j)*D && U(j)*D<b*U(n)){Z peak=floorq(-Z(j*(n-j))*D*D,Z(n));vj.first=min(vj.first,peak);}G[j]=product(W[j],vj);
  }
 }
 const Z& atom(const Model&m,int id){if(have[id])return vals[id];Z ml=0,mu=0,fl=0,fu=0,gl=0,gu=0;for(auto [j,c]:m.atoms[id]){ml+=c*W[j].first;mu+=c*W[j].second;fl+=c*F[j].first;fu+=c*F[j].second;gl+=c*G[j].first;gu+=c*G[j].second;}mu=min(mu,den);assert(ml>0&&ml<=mu&&fl<=fu&&gl<=gu);I ll=logprob(ml,k*n).first+shift,lu=min(I(0),logprob(mu,k*n).second)+shift;assert(ll<=lu);auto g=product({gl,gu},{Z(ll),Z(lu)});Z z;if(fl<=0&&fu>=0)z=0;else{Z x=abs(fl),y=abs(fu);z=min(x,y);}vals[id]=g.first+floorq(L*z*z,mu);have[id]=1;return vals[id];}
};
struct Result{U nodes=0,leaves=0;int depth=0;Z minnum=0,minden=1;};
static void scan(const Model&m,U a,U b,int k,const vector<int>&active,Result&r){
 vector<int> failed;{Cell cell(m,a,b,k);r.nodes+=active.size();for(int id:active){Z s=0;for(auto [atom,c]:m.profiles[id])s+=c*cell.atom(m,atom);if(s>0){r.leaves++;r.depth=max(r.depth,k);Z d=Z(L)<<((m.n+2)*k);if(r.minnum==0||s*r.minden<r.minnum*d){r.minnum=s;r.minden=d;}}else failed.push_back(id);}}
 if(failed.empty())return;if(k>=25){cerr<<"unresolved n="<<m.n<<" k="<<k<<" a="<<a<<" b="<<b<<" ratio="<<m.ratios[failed[0]].first<<"/"<<m.ratios[failed[0]].second<<endl;abort();}
 scan(m,2*a,a+b,k+1,failed,r);scan(m,a+b,2*b,k+1,failed,r);
}
int main(int argc,char**argv){init_logs();int lo=argc>1?atoi(argv[1]):8,hi=argc>2?atoi(argv[2]):20;assert(2<=lo&&lo<=hi&&hi<=60);for(int n=lo;n<=hi;n++){auto c=counts(n);generic(c);Model m(n,c);vector<int> active(m.profiles.size());iota(active.begin(),active.end(),0);Result r;int k=64-__builtin_clzl(U(2*n-1));if(!active.empty())scan(m,1,1UL<<(k-1),k,active,r);cout<<"n="<<n<<" generic PASS; "<<m.ratios.size()<<" exceptional ratios; "<<m.atoms.size()<<" atom polynomials; "<<r.nodes<<" nodes; "<<r.leaves<<" strict cells; depth "<<r.depth<<"; min scaled lower "<<(r.minnum.get_d()/r.minden.get_d())<<endl;}cout<<"PASS "<<lo<<".."<<hi<<endl;}
