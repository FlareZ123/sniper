// Exact finite-field exclusion for caterpillars with arbitrary leaf counts.
// Usage: g++ -O3 -std=c++17 caterpillar.cpp -o check; ./check 56
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using U=uint64_t; using W=__uint128_t;
constexpr U P=2305843009213693921ULL, X=877649656247836069ULL;
U add(U a,U b){U s=a+b;return s>=P?s-P:s;}
U mul(U a,U b){return W(a)*b%P;}
U power(U a,U n){U r=1;for(;n;n>>=1,a=mul(a,a))if(n&1)r=mul(r,a);return r;}
U inv(U a){assert(a);return power(a,P-2);}
void check_field(){
 U factors[]={2,3,5,17,29,43,113,127,15790321}; U n=P-1;
 for(U q:factors){for(U d=2;d*d<=q;d++)assert(q%d);assert(n%q==0);while(n%q==0)n/=q;assert(power(14,(P-1)/q)!=1);}
 assert(n==1 && power(14,P-1)==1);
 assert(add(add(mul(mul(X,X),mul(X,X)),mul(3,mul(X,X))),1)==0);
}
struct Entry {U r, ir;};
vector<vector<Entry>> lib; vector<U> w;
void generate(int L,int N){lib.resize(L+1);w.resize(N+1);w[0]=X;U iy=inv(add(1,X));for(size_t k=1;k<w.size();k++)w[k]=mul(w[k-1],iy);lib[0]={{1,1}};
 for(int n=1;n<=L;n++){
  vector<Entry>&v=lib[n];size_t cap=1;for(int j=2;j<n;j++)cap+=lib[j].size();v.reserve(cap);
  auto emit=[&](U r){if(!r){cerr<<"INCONCLUSIVE: zero branch residue at size "<<n<<"\n";exit(2);}v.push_back({r,0});};
  emit(add(1,w[n-1])); // star; absorbs endpoint child of size one
  for(int j=2;j<n;j++){int k=n-1-j;for(auto e:lib[j])emit(add(1,mul(w[k],e.ir)));}
  sort(v.begin(),v.end(),[](auto&a,auto&b){return a.r<b.r;});v.erase(unique(v.begin(),v.end(),[](auto&a,auto&b){return a.r==b.r;}),v.end());
  U prod=1;for(auto&e:v){e.ir=prod;prod=mul(prod,e.r);}prod=inv(prod);for(size_t j=v.size();j-->0;){U t=mul(prod,v[j].ir);prod=mul(prod,v[j].r);v[j].ir=t;}assert(prod==1);
  cerr<<"size "<<n<<" ratios "<<v.size()<<"\n";
 }
}
U hash64(U x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}
int main(int argc,char**argv){int N=argc>1?atoi(argv[1]):48;int L=N/2;assert(N>=2&&N<=56);check_field();generate(L,N);uint64_t tests=0;
 for(int b=0;b<=L;b++){
  auto&v=lib[b];size_t cap=1;while(cap<2*v.size())cap*=2;vector<U> table(cap,0);size_t mask=cap-1;
  for(auto e:v){size_t h=hash64(e.r)&mask;while(table[h])h=(h+1)&mask;table[h]=e.r;}
  for(int a=0;a<=b;a++){auto&u=lib[a];for(int k=0;k<=N-1-a-b;k++){
   U target=P-w[k];for(auto e:u){U r=mul(target,e.ir);size_t h=hash64(r)&mask;while(table[h] && table[h]!=r)h=(h+1)&mask;tests++;
    if(table[h]){cout<<"INCONCLUSIVE modular hit: n="<<a+b+k+1<<" center leaves="<<k<<" a="<<a<<" b="<<b<<" ratios="<<e.r<<","<<r<<"\n";return 3;}
   }
  }}
  cerr<<"searched b="<<b<<" tests="<<tests<<"\n";
 }
 cout<<"PASS N="<<N<<" tests="<<tests<<"\n";
}
