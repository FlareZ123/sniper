// Exact 64-bit prime-block finite checker. g++ -O3 -std=c++17
// ./primeblock64_fast 20163 20396
// For simplicity this fixed sieve is valid for n in [20163,20396] only.
// pi(4294217295)=203246591; independently check with SymPy primepi.
#include <bits/stdc++.h>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using u64=uint64_t;
using u128=__uint128_t;
using boost::multiprecision::cpp_int;
static u64 pow2(u64 e,u64 p) {
 u64 r=1,a=2;
 while(e) {if(e&1) r=(u128)r*a%p; a=(u128)a*a%p; e>>=1;}
 return r;
}
static vector<uint32_t> small_primes() {
 const int lim=70000; vector<bool> comp(lim+1); vector<uint32_t> qs;
 for(int i=2;i<=lim;i++) if(!comp[i]) {
  qs.push_back(i);
  if((long long)i*i<=lim)
   for(int j=i*i;j<=lim;j+=i) comp[j]=1;
 }
 return qs;
}
// 0 indicates proven order > W; otherwise exact order.
static u64 order_bounded(u64 p,u64 W,const vector<uint32_t>& qs) {
 u64 d=p-1,x=d,known=1;
 vector<pair<u64,u64>> factors;
 for(u64 q:qs) {
  if(q*q>x) break;
  if(x%q) continue;
  u64 pw=1;
  do {x/=q;pw*=q;} while(x%q==0);
  factors.push_back({q,pw});
 }
 if(x>1) factors.push_back({x,x});
 for(auto [q,pw]:factors) {
  while(pw>1 && pow2(d/q,p)==1) {d/=q;pw/=q;}
  if(pw>W) return 0;
  known*=pw; // known divides p-1 < 2^33, hence no overflow
  if(known>W) return 0;
 }
 return d<=W ? d : 0;
}
static cpp_int det_exact(vector<vector<cpp_int>> A) {
 int n=A.size(); if(n==0) return 1;
 cpp_int prev=1,sign=1;
 for(int k=0;k+1<n;k++) {
  int r=k; while(r<n && A[r][k]==0) r++;
  if(r==n) return 0;
  if(r!=k) {swap(A[r],A[k]);sign=-sign;}
  cpp_int pivot=A[k][k];
  for(int i=k+1;i<n;i++) {
   for(int j=k+1;j<n;j++) {
    cpp_int z=A[i][j]*pivot-A[i][k]*A[k][j];
    if(z%prev!=0) abort();
    A[i][j]=z/prev;
   }
   A[i][k]=0;
  }
  prev=pivot;
 }
 return sign*A.back().back();
}
int main(int argc,char**argv) {
 int first=argc>1?atoi(argv[1]):20163;
 int last=argc>2?atoi(argv[2]):20396;
 if(first<20163 || first>last || last>20396) return 2;
 const u64 lo=4294217296ULL,hi=4400000000ULL,rank=203246591ULL;
 auto qs=small_primes();
 vector<uint8_t> composite((hi-lo+1)/2+1);
 for(u64 q:qs) {
  if(q==2) continue;
  u64 z=max(q*q,((lo+q-1)/q)*q);
  if(!(z&1)) z+=q;
  for(u64 p=z;p<hi;p+=2*q)
   if(p>=lo) composite[(p-lo)/2]=1;
 }
 vector<u64> primes;
 for(u64 p=lo+1;p<hi;p+=2)
  if(!composite[(p-lo)/2]) primes.push_back(p);
 u64 start=(u64)first*(first-1)/2-1;
 u64 end=(u64)last*(last+1)/2-1;
 if(rank>start || rank+primes.size()<end) return 3;
 long long total=0,lowcnt=0,offdiag=0,duplicates=0,bad=0;
 int maxlow=0;
 for(int n=first;n<=last;n++) {
  u64 s=(u64)n*(n-1)/2-1, e=s+n;
  u64 W=primes[e-1-rank]-primes[s-rank];
  vector<pair<u64,u64>> low;
  for(u64 i=s;i<e;i++) {
   u64 p=primes[i-rank],d=order_bounded(p,W,qs);
   if(d) low.push_back({p,d});
  }
  int m=low.size(); lowcnt+=m; total+=n; maxlow=max(maxlow,m);
  vector<vector<cpp_int>> A(m,vector<cpp_int>(m));
  int edges=0;
  for(int i=0;i<m;i++) for(int j=0;j<m;j++) {
   bool b=(low[i].first-1)%low[j].second==0;
   A[i][j]=b;
   if(i!=j && b) edges++;
  }
  offdiag+=edges;
  cpp_int det=det_exact(A);
  if(det!=1) bad++;
  for(int i=0;i<m;i++) for(int j=i+1;j<m;j++) {
   bool eq=true;
   for(u64 k=s;k<e;k++) {
    u64 p=primes[k-rank];
    if(((p-1)%low[i].second==0)!=((p-1)%low[j].second==0)) {
     eq=false; break;
    }
   }
   if(eq) duplicates++;
  }
  if(edges || det!=1 || n%20==0)
   cout<<"BLOCK "<<n<<" low "<<m<<" offdiag "<<edges<<" det "<<det
       <<" first "<<primes[s-rank]<<" last "<<primes[e-1-rank]<<"\n";
 }
 cout<<"SUMMARY "<<first<<".."<<last<<" positions "<<total
     <<" low "<<lowcnt<<" maxlow "<<maxlow<<" offdiag "<<offdiag
     <<" equal_columns "<<duplicates<<" nonunit_det "<<bad<<"\n";
}
