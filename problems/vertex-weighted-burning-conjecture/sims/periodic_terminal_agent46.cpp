#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <numeric>
#include <vector>
using U=uint64_t;
constexpr int MAXP=24;
struct Word {
 int P,m,W;std::array<int,MAXP> w{};std::array<int,4*MAXP+1> x{};int delta[MAXP][MAXP]{},center[MAXP][MAXP]{};
 Word(int P,U mask):P(P),m(0),W(0){int p=0;for(int e=1;e<=P;e++)if(e==P||(mask>>(e-1)&1)){w[m++]=e-p;W=std::max(W,e-p);p=e;}
  for(int j=0;j<4*m;j++)x[j+1]=x[j]+w[j%m];
  for(int p=0;p<m;p++){int i=p,j=p;for(int r=0;r<P;r++){while(x[i+2]-x[p+1]<=r)i++;j=std::max(i,j);while(x[j+1]-x[i]<=r)j++;delta[p][r]=j+1-p;center[p][r]=i-p;}}
 }
 int mass(int n)const{return n/m*P+x[n%m];}
 int F(int p,int r)const{return p+delta[p%m][r];}
 int C(int p,int r)const{return p+center[p%m][r];}
};
// Terminal n has preceding periodic weights at indices 0..n-1 and arbitrary
// weight at n. Previous slots cover all vertices <p. Ignite n if p>=n;
// otherwise the rightmost safe center at or before n-1 reaches it iff below.
bool terminal(const Word&w,int p,int r,int n){if(p>=n)return true;int c=std::min(w.C(p,r),n-1);return w.mass(n)-w.mass(c)<=r;}
U rng(U &s){s^=s<<13;s^=s>>7;s^=s<<17;return s;}
bool quick(const Word&w,int B,int limit,int asc,U &seed){
 // The final radius >= max preceding weight permits safe projection of every
 // center at/after terminal to its predecessor; if all prefix starts below
 // B^2 are reached, every possible terminal is covered.
 if(B-1>=w.W && w.mass(asc)>=B*B)return true;
 std::array<int,MAXP> a{};std::iota(a.begin(),a.begin()+B,0);
 for(int test=0;test<24;test++){
  if(test==0)std::reverse(a.begin(),a.begin()+B-1);
  else for(int i=B-2;i>0;i--)std::swap(a[i],a[rng(seed)%(i+1)]);
  int p=0;for(int j=0;j<B;j++)p=w.F(p,a[j]);
  if(B-1>=w.W&&w.mass(p)>=B*B)return true;
  // If W is large, certify each terminal directly by the sequence.
  if(B-1<w.W&&p>limit){bool ok=true;for(int n=0;n<=limit&&ok;n++){int q=0;bool hit=false;for(int j=0;j<B;j++){if(terminal(w,q,a[j],n)){hit=true;break;}q=w.F(q,a[j]);if(q>n)break;}ok=hit;}if(ok)return true;}
 }
 return false;
}
int main(int argc,char**argv){int maxP=argc>1?atoi(argv[1]):16,minP=argc>2?atoi(argv[2]):1;assert(maxP<=MAXP);std::vector<int> dp(1u<<maxP);for(int P=minP;P<=maxP;P++){
 U words=0,cases=0,quickpass=0,exactpass=0,terminals=0,seed=0x4654;
 for(U mask=0;mask<(1ull<<(P-1));mask++){
  Word w(P,mask);words++;int asc=0,limit=0,done=1;dp[0]=0;
  for(int B=1;B<=P;B++){
   asc=w.F(asc,B-1);while(w.mass(limit+1)<B*B)limit++;cases++;terminals+=limit+1;
   if(quick(w,B,limit,asc,seed)){quickpass++;continue;}
   int N=1<<B;
   for(int z=done;z<N;z++){int d=0;for(int t=z;t;t&=t-1){int r=__builtin_ctz(t);d=std::max(d,w.F(dp[z^(1<<r)],r));}dp[z]=d;}done=N;
   for(int n=0;n<=limit;n++){bool ok=false;for(int r=0;r<B;r++)if(terminal(w,dp[(N-1)^(1<<r)],r,n)){ok=true;break;}
    if(!ok){printf("FAIL P=%d mask=%llu B=%d terminal=%d mass=%d\n",P,(unsigned long long)mask,B,n,w.mass(n));return 1;}}
   exactpass++;
  }
 }
 printf("P=%d words=%llu budgets=%llu quick=%llu exact=%llu terminal_cases=%llu PASS\n",P,(unsigned long long)words,(unsigned long long)cases,(unsigned long long)quickpass,(unsigned long long)exactpass,(unsigned long long)terminals);fflush(stdout);
 }
}
