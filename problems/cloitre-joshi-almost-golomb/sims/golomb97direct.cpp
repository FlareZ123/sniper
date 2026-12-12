// Independent exact finite closure for adjacent almost-Golomb orders.
// Compile: g++ -O3 -std=c++17 golomb97direct.cpp -o golomb97direct
// Run with assertions enabled; no floating-point comparison or compressed runs.
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <algorithm>
using Z=std::int64_t; using I=__int128_t;
struct Q { Z a,b; };
bool lt(Q x,Q y){assert(x.b>0&&y.b>0);return I(x.a)*y.b<I(y.a)*x.b;}
void print(Q x){std::cout<<x.a<<'/'<<x.b;}
std::vector<int> golomb(int N){
  std::vector<int> a{0,1,2};
  for(int n=3;n<=N;++n){int j=n-a[a[n-1]];assert(0<j&&j<n);a.push_back(1+a[j]);}
  return a;
}
std::vector<int> generate(int r,int N){
  assert(r>=2 && N>=1); std::vector<int> a{0,1,2,2};
  if(r==2){a.push_back(3);a.push_back(4);a.push_back(4);}else a.push_back(2);
  int m=r==2?5:3;
  while((int)a.size()<=N){
    assert(m+1<(int)a.size());
    int l=a[m+1]-a[std::max(0,m+1-r)];assert(0<l&&l<=r);
    a.insert(a.end(),l,m);++m;
  }
  assert((int)a.size()>N);return a;
}
struct Interval {Q lo,hi;};
Interval direct(int r){
  Z N=(r<=20?64:2)*Z(r)*r,B=r*N;
  auto a=generate(r,B); Z M=r>=5?a[r]:r,d=r-1;
  Q lo{0,1},hi{0,1};
  for(Z n=N;n<=B;++n){
    Q l{d*a[n]-(r+1)*M,d*n},h{d*a[n]+M*(M+1),d*n};
    if(lt(lo,l))lo=l;if(lt(hi,h))hi=h;
  }
  return {lo,hi};
}
int main(){
  // 96 direct comparisons r=2,...,97 (orders through 98).
  auto previous=direct(2);
  for(int r=2;r<98;++r){
    auto next=direct(r+1);assert(lt(next.hi,previous.lo));
    std::cout<<"direct "<<r<<" ";print(previous.lo);std::cout<<' ';print(next.hi);std::cout<<'\n';
    previous=next;
  }
  const int R=1000;auto G=golomb(R);Z P=1;
  for(int i=1;i<98;++i)P+=G[i];
  // 902 prefix comparisons r=98,...,999; no r^3 sequence generation.
  for(int r=98;r<R;++r){
    int s=r+1,M=G[r-1],Ms=G[s-1];
    std::vector<int>A(P+1); A[1]=1;A[2]=2;auto bigG=golomb(P);
    for(int i=3;i<=P;++i)A[i]=bigG[i-1];
    std::vector<Z> pref(P+1);for(int i=1;i<=P;++i)pref[i]=pref[i-1]+A[i];
    Z ln=Z(r)*r+Z(M)*(r-1),ld=Z(r)*r*(r-1); // loss = 1/(r-1)+M/r^2
    Z T=(s*ln)/ld+1; assert(I(T)*ld>I(s)*ln);
    int X=3;
    for(int i=3;i<=P;++i){
      int u=std::max(0,i-r);Z diff=pref[i]-pref[u]-Z(r)*A[u];
      if(diff<Z(r)*T) X=i+1;
    }
    assert(X<=P);
    // exact ceil of M+1 + (r+M+1)/(r-1)
    Z D=M+1+(r+M+1+r-2)/(r-1),L=P-D,U=X+D;
    assert(L>0&&U<=L&&L<=Z(s)*U);
    assert((D-M-1)*(r-1)>=r+M+1);
    auto a=generate(s,s*U+1); Q high{0,1};
    for(Z n=L;n<=Z(s)*U;++n){
      Q z{Z(s-1)*a[n]+Z(Ms)*(Ms+1),Z(s-1)*n};if(lt(high,z))high=z;
    }
    Q low{Z(r-1)*(P+1)-Z(r+1)*M,Z(r-1)*r*r};
    assert(lt(high,low));
    std::cout<<"prefix "<<r<<" M="<<M<<" X="<<X<<" D="<<D<<" P="<<P<<" T="<<T<<" ";print(low);std::cout<<' ';print(high);std::cout<<'\n';
    P+=G[r];
  }
  std::cout<<"PASS 96 direct + 902 prefix = 998 strict adjacent comparisons, 2<=r<1000\n";
}
