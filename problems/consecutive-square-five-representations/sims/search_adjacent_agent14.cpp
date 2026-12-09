#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
using namespace std;
using u64=uint64_t; using u128=__uint128_t;
using Fac=pair<u64,int>;
static constexpr unsigned M=64*3*5*7*11;
static array<unsigned char,M> three_square{};
static vector<int> spf;
static vector<int> primes;
static u64 mul(u64 a,u64 b,u64 p){return (u128)a*b%p;}
static u64 powmod(u64 a,u64 b,u64 p){u64 r=1;for(;b;b>>=1,a=mul(a,a,p))if(b&1)r=mul(r,a,p);return r;}
static u64 sqrtmod(u64 a,u64 p){
 if(!a)return 0;
 if(powmod(a,(p-1)/2,p)!=1)return p;
 if(p%4==3)return powmod(a,(p+1)/4,p);
 u64 q=p-1; int s=0;while(!(q&1)){q>>=1;++s;}
 u64 z=2;while(powmod(z,(p-1)/2,p)!=p-1)++z;
 u64 c=powmod(z,q,p),r=powmod(a,(q+1)/2,p),t=powmod(a,q,p);int m=s;
 while(t!=1){int i=1;u64 v=mul(t,t,p);while(v!=1){v=mul(v,v,p);++i;}assert(i<m);u64 b=c;for(int j=0;j<m-i-1;++j)b=mul(b,b,p);r=mul(r,b,p);c=mul(b,b,p);t=mul(t,c,p);m=i;}
 return r;
}
static string dec(u128 x){if(!x)return "0";string s;while(x){s.push_back('0'+x%10);x/=10;}reverse(s.begin(),s.end());return s;}
static u64 isqrt128(u128 x){u64 r=(u64)sqrtl((long double)x);while((u128)r*r>x)--r;while(r!=UINT64_MAX && (u128)(r+1)*(r+1)<=x)++r;return r;}
static void build_spf(int n){spf.assign(n+1,0);for(int i=2;i<=n;++i){if(!spf[i]){spf[i]=i;primes.push_back(i);}for(int p:primes){if(p>spf[i] || (u64)p*i>(u64)n)break;spf[p*i]=p;}}}
static void factor_small(int n, vector<Fac>& f){while(n>1){u64 p=spf[n];int e=0;do{n/=p;++e;}while(n%p==0);f.emplace_back(p,e);}}
struct Rec{u64 length;u64 first;u64 last;};
static u64 checks=0;
static vector<Rec> hits;
// Compute every divisor d, with complementary quotient q, using prime power choices.
// v2 and v3 restrictions follow from the parity and modulus 3 of 3m^2=q-d^2+1.
struct Choice{u64 d;u64 q;unsigned dm;unsigned qm;};
static vector<array<Choice,65>> choice;
static vector<int> countchoice;
static u128 S;
static u64 maxd;
// To avoid expensive division modulo M at each recursion, the complementary residue
// is accumulated from each unused prime power, and q itself computed only at leaves.
static void enumfast(size_t j,u64 d,unsigned dm,unsigned qm){
 if(j==choice.size()){
  ++checks;
  if(!three_square[(qm+M+1-(u64)dm*dm%M)%M])return;
  u128 q=S/d,dsq=(u128)d*d;
  if(q<4*dsq+6*(u128)d+2)return;
  u128 w=q-dsq+1;if(w%3)return;w/=3;
  u64 m=isqrt128(w);
  if((u128)m*m!=w||((m+d)&1)==0||m<=d)return;
  u64 a=(m-d+1)/2;
  hits.push_back({d,a,a+d-1});return;
 }
 for(int k=0;k<countchoice[j];++k){const auto& c=choice[j][k];if(c.d>maxd/d)break;enumfast(j+1,d*c.d,(u64)dm*c.dm%M,(u64)qm*c.qm%M);}
}
static void solve(int h,const vector<Fac>& fq){
 vector<Fac> f{{2,1}};factor_small(h,f);factor_small(h+1,f);factor_small(2*h+1,f);f.insert(f.end(),fq.begin(),fq.end());
 sort(f.begin(),f.end());vector<Fac> fs;
 for(auto [p,e]:f){if(!fs.empty()&&fs.back().first==p)fs.back().second+=e;else fs.emplace_back(p,e);}
 S=(u128)2*h*(h+1)*(2*(u64)h+1)*(12*(u64)h*(h+1)+1);
 u128 prod=1;for(auto [p,e]:fs)for(int j=0;j<e;++j)prod*=p;assert(prod==S);
 // Sum from 1 to d exceeds d^3/3, hence d < cbrt(S/4).
 maxd=(u64)cbrtl((long double)S/4)+2;
 while((u128)4*maxd*maxd*maxd>S)--maxd;
 while((u128)4*(maxd+1)*(maxd+1)*(maxd+1)<=S)++maxd;
 choice.resize(fs.size());countchoice.assign(fs.size(),0);
 for(size_t j=0;j<fs.size();++j){auto [p,e]=fs[j];u64 pow[65];pow[0]=1;for(int k=1;k<=e;++k){assert(pow[k-1]<=UINT64_MAX/p);pow[k]=pow[k-1]*p;}
  for(int k=0;k<=e;++k){
   if(p==2 && k!=0 && k!=e-1)continue;
   if(p==3 && k!=0 && k!=e)continue;
   if(p>3 && (p%12==5||p%12==7) && k!=0 && k!=e)continue;
   choice[j][countchoice[j]++]={pow[k],pow[e-k],(unsigned)(pow[k]%M),(unsigned)(pow[e-k]%M)};
  }
 }
 hits.clear();enumfast(0,1,1,1);
 assert(hits.size()>=2);
 if(hits.size()>=4){sort(hits.begin(),hits.end(),[](auto a,auto b){return a.length<b.length;});cout<<"h="<<h<<" N="<<dec(S/12)<<" reps="<<hits.size();for(auto r:hits)cout<<" ["<<r.first<<","<<r.last<<"](L="<<r.length<<")";cout<<"\n"<<flush;}
}
int main(int argc,char**argv){
 int lo=argc>1?atoi(argv[1]):1,hi=argc>2?atoi(argv[2]):10000;
 assert(lo>=1&&lo<=hi&&hi<=10000000);
 for(unsigned i=0;i<M;++i)three_square[(u64)3*i*i%M]=1;
 build_spf(4*hi+10);
 const int B=100000;
 auto start=chrono::steady_clock::now();
 struct Root{int p,r1,r2;};vector<Root> roots;
 u64 qmax=12*(u64)hi*(hi+1)+1;
 for(int p:primes){if((u64)p*p>qmax)break;if(p<5)continue;u64 sq=sqrtmod(6%p,p);if(sq==(u64)p)continue;u64 x=mul(sq,powmod(3,p-2,p),p),inv2=(p+1)/2;
  int r1=mul((x+p-1)%p,inv2,p),r2=mul((2*(u64)p-x-1)%p,inv2,p);assert(r1!=r2);assert((12*(u64)r1*(r1+1)+1)%p==0);assert((12*(u64)r2*(r2+1)+1)%p==0);roots.push_back({p,r1,r2});}
 cerr<<"sieving "<<lo<<".."<<hi<<" roots="<<roots.size()<<"\n";
 for(int l=lo;l<=hi;l+=B){int r=min(hi,l+B-1),n=r-l+1;vector<u64> rem(n);vector<vector<Fac>> ff(n);for(int i=0;i<n;++i)rem[i]=12*(u64)(l+i)*(l+i+1)+1;
  for(auto [p,r1,r2]:roots){if((u64)p*p>rem.back()&& (u64)p*p>12*(u64)r*(r+1)+1)break;for(int rr:{r1,r2}){int at=(rr-l%p+p)%p;for(int i=at;i<n;i+=p){assert(rem[i]%p==0);int e=0;do{rem[i]/=p;++e;}while(rem[i]%p==0);ff[i].emplace_back(p,e);}}}
  for(int i=0;i<n;++i){if(rem[i]>1)ff[i].emplace_back(rem[i],1);solve(l+i,ff[i]);}
  cerr<<"through "<<r<<" checks="<<checks<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";
 }
}
