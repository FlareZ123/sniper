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
struct Rat{int num,den;};
Rat rot(const Word&w,int r){
 std::array<int,MAXP> seen,at;seen.fill(-1);int p=0,j=0;
 while(seen[p%w.m]<0){seen[p%w.m]=j;at[p%w.m]=p;j++;p=w.F(p,r);}
 return {p-at[p%w.m],j-seen[p%w.m]};
}
int main(int argc,char**argv){
 int maxP=argc>1?atoi(argv[1]):22;assert(maxP<=MAXP);U pairs=0,strict=0;
 for(int P=1;P<=maxP;P++){
  for(U mask=0;mask<(1ull<<(P-1));mask++){
   Word w(P,mask);std::array<Rat,MAXP> a{};
   for(int r=0;r<P;r++)a[r]=rot(w,r);
   for(int r=0;r<=(P-1)/2;r++){
    auto x=a[r],y=a[P-1-r];
    assert(x.num*y.den+y.num*x.den==2*w.m*x.den*y.den);pairs++;
   }
   bool nonuniform=false;for(int i=1;i<w.m;i++)nonuniform|=w.w[i]!=w.w[0];
   if(nonuniform){bool hit=false;
    for(int r=1;r<P;r++)for(int p=0;p<w.m;p++)
     if(2*(w.delta[p][r]*a[r].den-a[r].num)>=a[r].den)hit=true;
    assert(hit);strict++;
   }
  }
  printf("P=%d PASS cumulative_pairs=%llu nonuniform=%llu\n",P,(unsigned long long)pairs,(unsigned long long)strict);fflush(stdout);
 }
}
