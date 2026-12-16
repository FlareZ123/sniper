// Small odd-II cyclic run certificate with nonunit rectification. Do not define NDEBUG.
// g++ -O3 -std=c++17 -Wall -Wextra -Werror SmallOddII11Agent14.cpp -o odd11
// Run for every odd k<249 listed by Mixed11Agent14.cpp; l chunks optional.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <numeric>
#include <vector>
using I=int64_t;
struct R{int a,b;};
inline R absinterval(int a,int b,int M){
 assert(0<=a&&a<=b&&b<M);int N=(M-1)/2;
 if(b<=N)return{a,b};
 if(a>N)return{M-b,M-a};
 return{std::min(a,M-b),N};
}
inline int unione(R *r,int n){
 for(int i=1;i<n;i++){R x=r[i];int j=i;while(j>0&&r[j-1].a>x.a){r[j]=r[j-1];--j;}r[j]=x;}
 int cnt=0,a=r[0].a,b=r[0].b;for(int i=1;i<n;i++){if(r[i].a>b+1){cnt+=b-a+1;a=r[i].a;b=r[i].b;}else b=std::max(b,r[i].b);}return cnt+b-a+1;
}
// If this profile meets a simultaneous approximation box bound, the
// analytic integer Freiman argument applies to every choice of centers.
bool two_box(int k,int l,int j,int r){
 int M=k*k+k+1,longest=std::max({2*r+1,l,j});
 for(int x=5;x<=12;x++)for(int y=5;y<=12;y++){
  int q=x*y;
  if(4*q*r>=M || 4*M+2*x*q*(l-1)>M*x || 4*M+2*y*q*(j-1)>M*y)continue;
  bool valid=true;
  for(int t=1;t<=q;t++){
   int g=std::gcd(t,M);
   if(g==1)continue;
   // At these orders all prime divisors are >=13, and q<=144<13^2.
   // g is prime, t/g is a unit, and every original cyclic run is
   // injective modulo M/g. Thus each quotient fiber has at most 5 points.
   if(g*(longest-1)>=M || std::gcd(t/g,M)!=1){valid=false;break;}
  }
  if(valid)return true;
 }
 return false;
}
bool one_box(int k,int l,int r,int t){
 int M=k*k+k+1;
 for(int x=5;x<=12;x++){
  if(8*x*std::max(r,t)>=M)continue;
  if(l>0&&4*M+4*x*x*(l-1)>M*x)continue;
  bool valid=true;for(int z=1;z<=x;z++)if(std::gcd(2*z,M)!=1){valid=false;break;}
  if(valid)return true;
 }
 return false;
}
// Positive sign representatives; zero not included. Sign changes translate
// subset sums, so this is representative of every W with this envelope.
std::vector<int> reps(int M,int r,int a,int l,int b,int j,int t){
 int N=(M-1)/2;std::vector<int> v;for(int z=1;z<=r;z++)v.push_back(z);
 for(int z=a;z<a+l;z++)v.push_back(z);
 for(int z=b;z<b+j;z++)v.push_back(z);
 for(int z=N-t+1;z<=N;z++)v.push_back(z);
 assert(std::is_sorted(v.begin(),v.end()));assert(std::adjacent_find(v.begin(),v.end())==v.end());return v;
}
int subset_count(int M,const std::vector<int>&v){
 std::vector<unsigned char>S(M);S[0]=1;for(int x:v){auto T=S;for(int z=0;z<M;z++)if(S[z])T[(z+x)%M]=1;S.swap(T);}
 return std::accumulate(S.begin(),S.end(),0);
}
int brute_double(int M,const std::vector<int>&v){
 std::vector<int>A{0};for(int z:v){A.push_back(z);A.push_back(M-z);}std::vector<int>B(static_cast<size_t>(M),0);
 for(int x:A)for(int y:A)B.at(static_cast<size_t>((x+y)%M))=1;
 return std::accumulate(B.begin(),B.end(),0);
}
// Sumset interval formula for one paired run and optional antipodal run.
int double_one(int M,int r,int a,int l,int t){
 int N=(M-1)/2;std::vector<R>A{{0,r},{M-r,M-1}};if(r==0)A.pop_back();
 if(l>0){A.push_back({a,a+l-1});A.push_back({M-a-l+1,M-a});}
 if(t>0)A.push_back({N-t+1,N+t});
 R sums[72];int n=0;for(R x:A)for(R y:A){int p=x.a+y.a,q=x.b+y.b;
  if(p>=M){sums[n++]={p-M,q-M};}else if(q>=M){sums[n++]={p,M-1};sums[n++]={0,q-M};}else sums[n++]={p,q};
 }assert(n<=72);return unione(sums,n);
}
int main(int argc,char **argv){
 int k=argc>1?atoi(argv[1]):47;assert(29<=k&&k<249&&k%2==1);
 int M=k*k+k+1,N=(M-1)/2,limit=2*k+2,target=k*(k+1)/2+1;
 int minl=argc>2?atoi(argv[2]):1,maxl=argc>3?atoi(argv[3]):k;
 assert(1<=minl&&minl<=maxl&&maxl<=k);
 I prof=0,skipped=0,iterations=0,pruned=0,hit=0,ones=0,onehits=0,one_skip=0;
 int mincnt=M;
 auto accept=[&](const std::vector<int>&v){assert((int)v.size()==k);assert(brute_double(M,v)==4*k+3);int n=subset_count(M,v);mincnt=std::min(mincnt,n);assert(n>=target);};
 // At most one paired run, possibly with an antipodal invariant run.
 // This entire branch runs once, in the chunk containing minl=1.
 if(minl==1){
  for(int r=0;r<=k;r++)for(int l=0;l<=k-r;l++){
   int t=k-r-l;if(one_box(k,l,r,t)){++one_skip;continue;}if(l==0){++ones;if(double_one(M,r,0,l,t)==4*k+3){++onehits;accept(reps(M,r,0,0,0,0,t));}continue;}
   for(int a=r+2;a+l<=N-t;a++){++ones;if(double_one(M,r,a,l,t)==4*k+3){++onehits;accept(reps(M,r,a,l,0,0,t));}}
  }
 }
 // Exactly two positive interior runs, no antipodal run. Profiles and
 // positive locations are all enumerated, including boundary endpoints.
 for(int r=0;r<=k-2;r++)for(int l=1;l<k-r;l++){
  int j=k-r-l;if(l<minl||l>maxl)continue;
  if(two_box(k,l,j,r)){++skipped;continue;}++prof;
  int D=std::max({2*r,l-1,j-1}),longest=std::max({2*r+1,l,j}),e=longest-1;
  for(int a=r+2;a+l+j<=N-1;a++){
   R base[3]={{0,D},absinterval(a-r,a+l-1+r,M),absinterval(2*a,2*a+2*l-2,M)};
   R tmp[3]={base[0],base[1],base[2]};if(unione(tmp,3)>limit)continue;
   int lo=a+l+1,hi=N-j;
   // A+[0,e] is a translate of a subset of 2A. Its extra length
   // is sum of min(gap,e) over the five cyclic gaps. The two outer
   // gaps each have size g1 and two inner gaps each g2.
   int g1=a-r-1,K=2*k+2-2*std::min(g1,e);
   int cutlo=hi+1,cuthi=hi;
   if(3*e>K){cutlo=std::max(lo,a+l+e);cuthi=std::min(hi,N-j+1-(e+1)/2);}
   for(int b=lo;b<=hi;b++){
    if(b==cutlo&&cutlo<=cuthi){pruned+=cuthi-cutlo+1;b=cuthi;continue;}
    int g2=b-a-l,g3=2*(N-b-j+1);
    if(2*std::min(g2,e)+std::min(g3,e)>K){++pruned;continue;}
    ++iterations;
    R rr[7]={base[0],base[1],base[2],absinterval(b-r,b+j-1+r,M),absinterval(2*b,2*b+2*j-2,M),absinterval(a+b,a+b+l+j-2,M),absinterval(b-a-l+1,b-a+j-1,M)};
    if(unione(rr,7)!=limit)continue;
    ++hit;accept(reps(M,r,a,l,b,j,0));
   }
  }
 }
 std::printf("k %d l %d..%d one/no-pair %lld hits %lld one-box-skipped profiles %lld two-pair profiles %lld box-skipped %lld exact iterations %lld gap-pruned %lld two-pair hits %lld min support %d target %d PASS\n",k,minl,maxl,(long long)ones,(long long)onehits,(long long)one_skip,(long long)prof,(long long)skipped,(long long)iterations,(long long)pruned,(long long)hit,mincnt,target);
}
