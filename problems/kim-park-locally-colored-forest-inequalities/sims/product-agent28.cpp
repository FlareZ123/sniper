// Independent Euler-product finite enumeration for Kim-Park Conj. 4.2.
#include <boost/multiprecision/cpp_int.hpp>
#include <iostream>
#include <vector>
#include <cassert>
using boost::multiprecision::cpp_int;
using V=std::vector<cpp_int>;

// Coefficients of (1-z)^(-a); works also for a=0.
V factor(const cpp_int& a,int maxq){
  V c(maxq+1);c[0]=1;
  for(int q=1;q<=maxq;++q){
    cpp_int v=c[q-1]*(a+q-1);assert(v%q==0);c[q]=v/q;
  }
  return c;
}
std::pair<V,V> counts(int N,int m){
  // Partial F = product of factors for discovered tree sizes.
  // P[r][s] is the forest multiset product coefficient y^r x^s.
  V f(N+1),t(N+1);f[0]=1;
  std::vector<V> p(m+1,V(N));p[0][0]=1;
  for(int n=1;n<=N;++n){
    for(int r=0;r<=std::min(m,n-1);++r)t[n]+=p[r][n-1];
    auto c=factor(t[n],N/n);
    // Descend in weight: all source coefficients still belong to old F.
    for(int s=N;s>=n;--s)
      for(int q=1;q<=s/n;++q)f[s]+=c[q]*f[s-q*n];
    auto d=factor(f[n],std::min(m,(N-1)/n));
    // Descend in number of slots: all sources belong to the old P.
    for(int r=std::min(m,N-1);r>=1;--r)
      for(int q=1;q<=std::min(r,(int)d.size()-1);++q)
        for(int s=r+q*(n-1);s<N;++s)
          p[r][s]+=d[q]*p[r-q][s-q*n];
  }
  return {f,t};
}
int main(){
 int tested=0,bm=0,bn=0;cpp_int minGap=0;
 for(int m=3;m<=98;++m){
   auto [f,t]=counts(99,m);
   assert(f[0]==1 && f[1]==1 && f[2]==2 && f[3]==5);
   for(int n=1;n<=99;++n){
     assert(t[n]<3*f[n-1]);
     if(n>=12){cpp_int gap=t[n]-2*f[n-1];assert(gap>0);++tested;
       if(minGap==0 || gap<minGap){minGap=gap;bm=m;bn=n;}
     }
   }
   if(m==3)assert(t[11]-2*f[10]==-5);
   if(m==3 || m==4 || m==10 || m==20 || m==40 || m==60 || m==80 || m==98)
      std::cout<<m<<" "<<t[11]-2*f[10]<<" "<<t[12]-2*f[11]<<"\n";
 }
 assert(tested==8448 && minGap==1192 && bm==3 && bn==12);
 std::cout<<"PASS "<<tested<<" min="<<minGap<<" m="<<bm<<" n="<<bn<<"\n";
}
