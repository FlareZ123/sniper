#include <gmpxx.h>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <vector>
using namespace std;
using U=unsigned long;
using Z=mpz_class;
Z fact(unsigned n){ Z v; mpz_fac_ui(v.get_mpz_t(),n); return v; }
Z fall(U n,unsigned j){Z v=1; if(n<j) return 0; for(unsigned i=0;i<j;++i)v*=n-i;return v;}
struct Filter {unsigned p;vector<unsigned char> ok;unsigned n;};
bool prime(unsigned p){if(p<2)return false;for(unsigned i=2;i*i<=p;++i)if(p%i==0)return false;return true;}
unsigned modprod(unsigned x,unsigned n,unsigned p){unsigned v=1;for(unsigned i=0;i<n;++i)v=v*((x+p-i%p)%p)%p;return v;}
vector<Filter> filters(unsigned s,unsigned m){
 vector<Filter> f;
 for(unsigned p=max(17u,m+1);p<400;++p)if(prime(p)){
  unsigned a=1;for(unsigned i=s+1;i<=m;++i)a=a*i%p;
  vector<unsigned char> image(p),ok(p);
  for(unsigned l=0;l<p;++l)image[a*modprod(l,s+1,p)%p]=1;
  unsigned n=0;for(unsigned k=0;k<p;++k)n+=(ok[k]=image[modprod(k,m+1,p)]);
  if(n<p)f.push_back({p,move(ok),n});
 }
 sort(f.begin(),f.end(),[](const auto&a,const auto&b){return U(a.n)*b.p<U(b.n)*a.p;});
 return f;
}
struct Counts{U small=0,large=0,screen=0,hit=0;};
void check(unsigned s,unsigned m,U k,const Z&n,Counts&c){
 Z root;mpz_root(root.get_mpz_t(),n.get_mpz_t(),s+1);
 assert(mpz_fits_ulong_p(root.get_mpz_t()));U w=root.get_ui();
 assert(w<=numeric_limits<U>::max()-s);
 for(U l=w;l<=w+s;++l){if(l<=k)continue;Z v=fall(l,s+1);if(v==n){
   ++c.hit;cout<<s<<' '<<k<<' '<<m<<' '<<l<<'\n';
 }if(v>=n)break;}
}
int main(){unsigned s;U K0;while(cin>>s>>K0){
 assert(s>=1&&s<=20&&K0>0);vector<U> cap(2*s+2);for(unsigned m=s+1;m<=2*s+1;++m)cin>>cap[m];
 Counts c;Z sf=fact(s);
 for(U k=2*s+3;k<K0;++k){
  Z n=fall(k,s+2)/(s+1); // exact s! * H(k,s+1)
  Z bound=fall(k*(k-1),s+1); // necessary l<k(k-1)
  for(unsigned m=s+1;m<=(k-1)/2 && n<=bound;++m){++c.small;check(s,m,k,n,c);n*=k-1-m;n/=m+1;}
 }
 for(unsigned m=s+1;m<=2*s+1;++m){
  if(cap[m]<=K0)continue;
  assert(K0>=2*m+1);auto f=filters(s,m);U M=1;vector<U> res{0};size_t j=0;
  // CRT sieve: use a bounded product of pairwise distinct primes, retaining every admissible residue.
  for(;j<f.size() && M<=min(U(50000000),cap[m])/f[j].p;++j){
   const auto &a=f[j];vector<U> next;next.reserve(res.size()*a.n);
   for(U r:res)for(unsigned b=0;b<a.p;++b){U v=r+M*b;if(a.ok[v%a.p])next.push_back(v);}
   M*=a.p;res.swap(next);
  }
  Z den=fact(m)/sf;U before=c.screen,hh=c.hit;
  for(U r:res){U k=K0+(r+M-K0%M)%M;for(;k<cap[m];k+=M){++c.large;
    bool ok=true;for(size_t i=j;i<f.size();++i)if(!f[i].ok[k%f[i].p]){ok=false;break;}
    if(!ok)continue;
    ++c.screen;Z n=fall(k,m+1);assert(mpz_divisible_p(n.get_mpz_t(),den.get_mpz_t()));n/=den;check(s,m,k,n,c);
  }}
  cerr<<"s="<<s<<" m="<<m<<" upper="<<cap[m]<<" M="<<M<<" residues="<<res.size()<<" exact="<<c.screen-before<<" hits="<<c.hit-hh<<"\n";
 }
 cerr<<"TOTAL s="<<s<<" small="<<c.small<<" CRT visits="<<c.large<<" exact="<<c.screen<<" magnitude="<<c.hit<<"\n";
}}
