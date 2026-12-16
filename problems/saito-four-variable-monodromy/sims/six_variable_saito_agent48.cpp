// Exact, unbounded six-variable maximal-order certificate.
// g++ -O3 -std=c++17 six_variable_saito_agent48.cpp -o six_saito
// Requires Boost.Multiprecision headers (header only). No floating point.
// The accompanying manuscript proves the analytical branches and the bounds.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <unordered_set>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using Mask=uint64_t;
using Int=boost::multiprecision::cpp_int;
using Wide=__int128_t;
constexpr int N=6,M=1<<N;
using A6=array<int,N>;
const vector<int> primes={2,3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71};
vector<array<int,M>> perms;
unordered_set<Mask> seen;
Mask compatible[M]{}, forbidden[M]{};
map<string,long long> count_;
long long labeled=0, classes=0, rank_nodes=0, grids=0, max_grid=0;

vector<int> bits(Mask x){vector<int> z;while(x){int i=__builtin_ctzll(x);z.push_back(i);x&=x-1;}return z;}
void setup(){
  A6 p; iota(p.begin(),p.end(),0);
  do{array<int,M> a{};for(int s=1;s<M;s++)a[s]=a[s&(s-1)]|(1<<p[__builtin_ctz(s)]);perms.push_back(a);}while(next_permutation(p.begin(),p.end()));
  for(int s=1;s<M;s++)for(int t=1;t<M;t++){
    if((s&t)!=s&&(s&t)!=t)compatible[s]|=Mask(1)<<t;
    if((s&t)==s)forbidden[s]|=Mask(1)<<t;
  }
}
array<unsigned,N> signatures(const vector<int>&H){array<unsigned,N> sig{};for(int e=0;e<(int)H.size();e++)for(int i=0;i<N;i++)if(H[e]>>i&1)sig[i]|=1U<<e;return sig;}
// Deliberately weaken very large products, so corner arithmetic fits 128 bits:
// 64 * (10^6)^6 < 2^127. For actual exponent certificates use exact small products.
int prime_product(unsigned m,const vector<int>&pp){long long z=1;while(m){int e=__builtin_ctz(m);m&=m-1;z*=pp[e];if(z>=1000000)return 1000000;}return int(z);}
A6 caps(const vector<int>&H,const vector<int>&pp){
  auto sig=signatures(H);A6 d;
  for(int i=0;i<N;i++){
    d[i]=max(3,prime_product(sig[i],pp));
    for(int j=0;j<N;j++)if(i!=j&&(sig[j]&sig[i])==sig[j])d[i]=min(d[i],max(2,prime_product(sig[i]^sig[j],pp)));
  }return d;
}
// Corner values of P=F_H, scaled by the positive product of the cap denominators.
array<Wide,M> corner_values(Mask ind,const A6&d){
  array<Wide,M> a{};Wide D=1;for(int x:d)D*=x;
  for(int s:bits(ind)){Wide x=D;for(int i=0;i<N;i++)if(s>>i&1)x/=d[i];a[s]=(__builtin_popcount(s)%2)?-x:x;}
  // Subset zeta transform evaluates every box corner.
  for(int i=0;i<N;i++)for(int s=0;s<M;s++)if(s>>i&1)a[s]+=a[s^(1<<i)];
  return a;
}
bool goodbox(Mask ind,const A6&d,int tight){
  auto a=corner_values(ind,d);
  if(*min_element(a.begin(),a.end())<0)return false;
  // Coordinates outside tight are strictly below their caps. The face with all
  // those coordinates zero has strictly positive values at all its corners.
  for(int s=0;s<M;s++)if((s&tight)==s&&a[s]<=0)return false;
  return true;
}
int tight_unknown(const A6&d){int mask=0;for(int i=0;i<N;i++)if(d[i]!=2)mask|=1<<i;return mask;}

// Polynomial numerator/denominator for each weight, without cancellation.
// Each variable A_j has degree <=1 in these polynomials when j is on the
// forward orbit of i, and degree 0 otherwise.
void numerator_denominator(const A6& f,const A6&A,array<Int,N>&n,array<Int,N>&d){
  for(int start=0;start<N;start++){
    if(d[start]!=0)continue;vector<int> path;A6 pos;pos.fill(-1);int j=start;
    while(d[j]==0&&pos[j]<0){pos[j]=path.size();path.push_back(j);j=f[j];}
    if(d[j]==0){
      int k=pos[j],l=path.size()-k;Int D=1;
      for(int u=k;u<(int)path.size();u++)D*=A[path[u]];
      D-=(l%2?-1:1);
      for(int u=k;u<(int)path.size();u++){
        int i=path[u],v=f[i];Int c=0,q=1;
        for(int z=1;z<l;z++){q*=A[v];v=f[v];}
        v=f[i];
        for(int z=0;z<l;z++){c+=(z%2?-q:q);if(z+1<l){q/=A[v];v=f[v];}}
        n[i]=c;d[i]=D;
      }
    }
    for(auto it=path.rbegin();it!=path.rend();it++){
      int i=*it;if(d[i]==0){n[i]=d[f[i]]-n[f[i]];d[i]=A[i]*d[f[i]];}
    }
  }
  for(int i=0;i<N;i++){
    assert(n[i]>0&&2*n[i]<d[i]);
    assert(Int(A[i])*n[i]*d[f[i]]+n[f[i]]*d[i]==d[i]*d[f[i]]);
  }
}
Int polynomial(const A6&f,const A6&A,const vector<int>&ind){
  array<Int,N> n{},d{};numerator_denominator(f,A,n,d);Int z=0;
  for(int T:ind){Int x=1;for(int i=0;i<N;i++)x*=T>>i&1?n[i]:d[i];z+=__builtin_popcount(T)%2?-x:x;}
  return z;
}
A6 degrees(const A6&f){A6 g{};for(int i=0;i<N;i++){int j=i,visited=0;while(!(visited>>j&1)){g[j]++;visited|=1<<j;j=f[j];}}return g;}
// P(L+B)=sum_{k<=deg} Delta^k P(L) prod_i binom(B_i,k_i), for B_i>=0 integers.
// Testing the ENTIRE coefficient grid is an exact certificate on an unbounded box.
void newton_certificate(const A6& f,const A6&L,Mask indmask){
  A6 deg=degrees(f),stride;int size=1;
  for(int i=0;i<N;i++){stride[i]=size;size*=deg[i]+1;}
  vector<int> ind=bits(indmask);vector<Int> v(size);
  for(int k=0;k<size;k++){A6 A=L;for(int i=0;i<N;i++)A[i]+=(k/stride[i])%(deg[i]+1);v[k]=polynomial(f,A,ind);}
  for(int i=0;i<N;i++){
    int b=stride[i],m=deg[i]+1;
    for(int h=0;h<size;h+=b*m)for(int j=0;j<b;j++)for(int k=1;k<m;k++)for(int l=m-1;l>=k;l--)v[h+j+b*l]-=v[h+j+b*(l-1)];
  }
  assert(v[0]>0);for(auto&c:v)assert(c>=0);
  count_["Newton orthants"]++;grids+=size;max_grid=max(max_grid,(long long)size);
}

// Prime ranks: each actual prime of a given rank is >= the prime of that rank.
// At an unfinished node use the smallest not-yet-assigned prime for ALL unused
// positions, enlarging the weight box. If good, ALL completions are covered.
vector<vector<int>> residual_ranks;
void ranks(const vector<int>&H,Mask ind,vector<int>&pp,int k){
  rank_nodes++;int m=H.size();vector<int> q=pp;
  for(int&x:q)if(!x)x=primes[min(k,m-1)];
  auto d=caps(H,q);
  if(goodbox(ind,d,tight_unknown(d))){count_["positive rank nodes"]++;return;}
  if(k==m){count_["residual rank leaves"]++;residual_ranks.push_back(pp);return;}
  for(int j=0;j<m;j++)if(!pp[j]){pp[j]=primes[k];ranks(H,ind,pp,k+1);pp[j]=0;}
}
void pointers(const vector<int>&H,Mask ind,const array<unsigned,N>&sig,A6&f,int i){
  if(i<N){for(int j=0;j<N;j++)if((sig[j]&sig[i])==sig[j]){f[i]=j;pointers(H,ind,sig,f,i+1);}return;}
  // Equal lower exponent vectors certify the same box, so deduplicate exactly.
  set<A6> boxes;
  for(auto&pp:residual_ranks){A6 L;for(int j=0;j<N;j++)L[j]=(f[j]==j)?max(2,prime_product(sig[j],pp)-1):max(2,prime_product(sig[j]^sig[f[j]],pp));boxes.insert(L);}
  for(auto&L:boxes){
    A6 d;int tight=0;
    for(int j=0;j<N;j++){d[j]=L[j]+(f[j]==j);if(f[j]==j)tight|=1<<j;}
    if(goodbox(ind,d,tight)){count_["specific pointer caps"]++;continue;}
    newton_certificate(f,L,ind);
  }
}
void test(Mask hu){
  auto H=bits(hu);int m=H.size();assert(m<=20);
  if(any_of(H.begin(),H.end(),[](int s){return __builtin_popcount(s)==1;})){count_["singleton"]++;return;}
  if(all_of(H.begin(),H.end(),[](int s){return __builtin_popcount(s)==2;})){count_["graph"]++;return;}
  Mask ind=~Mask(0);for(int e:H)ind&=~forbidden[e];
  bool alpha3=true;
  for(int s=0;s<M;s++)if(__builtin_popcount(s)>=4){bool ok=true;for(int e:H)if(__builtin_popcount(e)==2&&(s&e)==e){ok=false;break;}if(ok){alpha3=false;break;}}
  if(alpha3){count_["graph alpha<=3"]++;return;}
  A6 half;half.fill(2);
  if(goodbox(ind,half,0)){count_["half cube"]++;return;}
  auto d=caps(H,vector<int>(m,2));
  if(goodbox(ind,d,tight_unknown(d))){count_["all 2 caps"]++;return;}
  vector<int> pp(m);residual_ranks.clear();ranks(H,ind,pp,0);
  if(residual_ranks.empty()){count_["rank certified classes"]++;return;}
  count_["residual classes"]++;A6 f;auto sig=signatures(H);pointers(H,ind,sig,f,0);
}
void enumerate(Mask cand,Mask H){
  if(H){
    labeled++;
    if(!seen.count(H)){
      classes++;auto z=bits(H);
      for(auto&p:perms){Mask t=0;for(int s:z)t|=Mask(1)<<p[s];seen.insert(t);}
      test(H);
    }
  }
  while(cand){int s=__builtin_ctzll(cand);cand&=cand-1;enumerate(cand&compatible[s],H|(Mask(1)<<s));}
}
int main(){
  setup();seen.reserve(8000000);enumerate(~Mask(1),0);
  assert(labeled==7828352&&classes==16351&&seen.size()==size_t(labeled));
  assert(count_["singleton"]==209&&count_["graph"]==155&&count_["graph alpha<=3"]==345);
  assert(count_["half cube"]==8202&&count_["all 2 caps"]==7368&&count_["rank certified classes"]==48&&count_["residual classes"]==24);
  assert(rank_nodes==629&&count_["positive rank nodes"]==271&&count_["residual rank leaves"]==105);
  assert(count_["specific pointer caps"]==8341&&count_["Newton orthants"]==1437&&grids==719056&&max_grid==1680);
  cout<<"TOTAL labeled "<<labeled<<" classes "<<classes<<" rank_nodes "<<rank_nodes<<"\n";
  for(auto&[s,c]:count_)cout<<s<<": "<<c<<"\n";
  cout<<"Newton grid evaluations "<<grids<<" max_grid "<<max_grid<<"\nPASS: unbounded integer exponent certificate\n";
}
