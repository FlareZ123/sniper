// Exact finite certification of the Cloitre--Joshi Lmax monotonicity inequalities.
// C++17; no floating-point comparison is used.
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using I=__int128_t;
struct Q { I p,q; };
bool less(Q a,Q b){return a.p*b.q<b.p*a.q;}
struct Interval {Q lo,hi; int64_t n; int a,M;};
Interval bounds(int r,int64_t N){
  int64_t B=r*N;
  std::vector<int> a(B+1,0);
  a[1]=1; a[2]=a[3]=2;
  int m=3; int64_t p=4;
  if(r>=3){ a[4]=2; p=5; }
  else {a[4]=3; a[5]=a[6]=4; p=7; m=5;} // S_3=4, S_4=5, S_5=7.
  while(p<=B){
    assert(m+1<p);
    int L=a[m+1]-a[m+1>=r?m+1-r:0];
    assert(L>=1);
    for(int j=0;j<L && p<=B;j++) a[p++]=m;
    m++;
  }
  int M=r>=5?a[r]:r;
  int64_t den=N,num=a[N];
  for(int64_t n=N+1;n<=B;n++) if(I(a[n])*den>I(num)*n){num=a[n];den=n;}
  // |F(x)-A(x)| <= (r+1)M/(r-1), valid on the entire real ray.
  I E=I(r+1)*M,D=r-1;
  Q lo{I(num)*D*N-E*den,I(den)*D*N};
  Q hi{I(num)*D*N+E*den,I(den)*D*N};
  return {lo,hi,den,(int)num,M};
}
int main(){
  Interval prev{}; int passed=0;
  for(int r=2;r<=100;r++){
    int64_t N=(r<=4?64LL:16LL)*r*r; auto v=bounds(r,N);
    if(r>2){if(!less(v.hi,prev.lo)){std::cerr<<"overlap at r="<<r<<"\n";return 1;}++passed;}
    std::cout<<r<<","<<N<<","<<v.n<<","<<v.a<<","<<v.M<<"\n";
    prev=v;
  }
  std::cout<<"PASS "<<passed<<" consecutive strict inequalities for 2<=r<=100\n";
}
