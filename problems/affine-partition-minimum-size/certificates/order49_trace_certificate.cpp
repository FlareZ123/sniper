// Exact finite certificates for the order-49 five-row transport obstruction.
// Build: g++ -std=c++17 -O3 order49_trace_certificate.cpp -o certify && ./certify
// No random sampling, floating-point arithmetic, or external dependencies.
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
using namespace std;

// GF(49)=GF(7)[i], i^2=-1, encode a+bi as a+7b.
int add(int a,int b){return (a%7+b%7)%7+7*((a/7+b/7)%7);}
int mul(int a,int b){return ((a%7*(b%7)+49-a/7*(b/7))%7)+7*((a%7*(b/7)+a/7*(b%7))%7);}
int neg(int a){return (7-a%7)%7+7*((7-a/7)%7);}
int pw(int a,int e){int r=1;while(e){if(e&1)r=mul(r,a);a=mul(a,a);e>>=1;}return r;}
void require(bool b){if(!b)std::abort();}

// Certificate A: for a 14-element B with s_1=...=s_6=0, s_8 != 0.
// Normalize two distinct members to 0,1. Every remaining twelve-element
// subset has a split into two disjoint six-subsets. Store all six-subsets.
using Sig=array<int,6>;
uint64_t encode(const Sig&s){uint64_t k=0;for(int a:s)k=k*49+a;return k;}
Sig decode(uint64_t s){Sig a;for(int j=5;j>=0;--j){a[j]=s%49;s/=49;}return a;}
struct Record{uint64_t key, mask;bool operator<(const Record&r)const{return key<r.key;}};
vector<Record> recs;
array<Sig,49> powers;
void gen(int i,int r,Sig sum,uint64_t mask){
  if(!r){recs.push_back({encode(sum),mask});return;}
  for(int x=i;x+r<=49;++x){auto z=sum;for(int j=0;j<6;++j)z[j]=add(z[j],powers[x][j]);gen(x+1,r-1,z,mask|(1ULL<<x));}
}
void moment_certificate(){
  for(int x=0;x<49;x++){int y=1;for(int j=0;j<6;j++)powers[x][j]=y=mul(y,x);}
  recs.reserve(10737573);gen(2,6,{},0);sort(recs.begin(),recs.end());
  require(recs.size()==10737573);
  uint64_t count=0,hit=0,zero8=0;
  for(const auto&a:recs){
    auto s=decode(a.key);for(auto&z:s)z=neg(add(z,1));auto k=encode(s);
    if(k<a.key)continue; // unordered pair counted from smaller key
    auto b=lower_bound(recs.begin(),recs.end(),Record{k,0});
    for(;b!=recs.end()&&b->key==k;++b){
      hit++;if(a.mask&b->mask)continue;
      uint64_t mask=a.mask|b->mask|3;int s8=0;
      for(int x=0;x<49;x++)if(mask>>x&1)s8=add(s8,pw(x,8));
      count++;if(!s8)zero8++;
    }
  }
  printf("moment: records=%zu matching=%llu disjoint=%llu zero_s8=%llu\n",recs.size(),(unsigned long long)hit,(unsigned long long)count,(unsigned long long)zero8);
  require(count==42042 && zero8==0);
  vector<Record>().swap(recs);
}

// Certificate B: any nonconstant v(x)=c+Tr(P(x)), deg P<=6,
// has at most 25 zeros. For deg d>=2, translate to remove a_{d-1};
// input scaling b and output F7* scaling s send a_d to a_d*b^d*s.
// Test each leading-coefficient orbit and every a_1,...,a_{d-2}.
// The constant is covered by the largest multiplicity of any trace value.
uint8_t tr[7][49][49], T[7][49];
int maxZero=0;uint64_t cases=0;
void trace_rec(int j){
  if(j==0){uint8_t f[7]={};for(int x=0;x<49;x++)f[T[0][x]]++;maxZero=max(maxZero,(int)*max_element(f,f+7));cases++;return;}
  for(int a=0;a<49;a++){for(int x=0;x<49;x++)T[j-1][x]=(T[j][x]+tr[j][a][x])%7;trace_rec(j-1);}
}
void trace_certificate(){
  for(int j=1;j<=6;j++)for(int a=0;a<49;a++)for(int x=0;x<49;x++)tr[j][a][x]=2*(mul(a,pw(x,j))%7)%7;
  const int expected[7]={0,7,13,15,25,21,25};
  const uint64_t expectedCases[7]={0,1,2,49,9604,117649,11529602};
  for(int d=1;d<=6;d++){
    bool seen[49]={};maxZero=0;cases=0;
    for(int a=1;a<49;a++){
      if(seen[a])continue;
      for(int b=1;b<49;b++)for(int s=1;s<7;s++)seen[mul(mul(a,pw(b,d)),s)]=true;
      for(int x=0;x<49;x++)T[max(d-2,0)][x]=tr[d][a][x];
      trace_rec(max(d-2,0));
    }
    printf("trace: degree=%d cases=%llu maxzero=%d\n",d,(unsigned long long)cases,maxZero);
    require(cases==expectedCases[d] && maxZero==expected[d]);
  }
}
int main(){moment_certificate();trace_certificate();puts("PASS");}
