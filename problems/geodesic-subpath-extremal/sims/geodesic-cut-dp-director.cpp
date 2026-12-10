// Exact finite complete-cut certificate; C++17 + Boost.Multiprecision.
#include <boost/multiprecision/cpp_int.hpp>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <vector>
using boost::multiprecision::cpp_int;
using u64=std::uint64_t;
using u128=__uint128_t;
constexpr unsigned N=239,S=1000000;
u64 csqrt(u128 x){u64 lo=0,hi=1;while(u128(hi)*hi<x)hi*=2;while(lo<hi){u64 m=lo+(hi-lo)/2;if(u128(m)*m>=x)hi=m;else lo=m+1;}return lo;}
cpp_int ceildiv(const cpp_int& x,u64 y){return (x+y-1)/y;}
bool admissible(unsigned p,unsigned q){
  auto m=std::min(p,q),M=std::max(p,q);
  return m>=20 || (m>=19 && M>=21) || (m>=18 && M>=25);
}
cpp_int layered(unsigned n){
  unsigned r=n%3,k=(n-(r==0?6:r==1?10:8))/3;
  std::vector<unsigned> a{1,2};
  if(r==1)a.push_back(2);
  for(unsigned i=0;i<k;i++)a.push_back(3);
  a.push_back(2);if(r!=0)a.push_back(2);a.push_back(1);
  cpp_int score=0;
  for(unsigned i=0;i<a.size();i++){
    cpp_int p=1;for(unsigned j=i;j<a.size();j++){p*=a[j];score+=p;}
    if(i+1<a.size())score+=a[i]*a[i+1]*(a[i]+a[i+1]-2)/2;
  }
  return score;
}
int main(){
  std::vector<std::vector<u64>> W(N+1,std::vector<u64>(N+1));
  for(u64 a=1;a<=N;a++)for(u64 b=1;b<=N-a;b++){
    const u64 m=a*b-1,delta=m*m-4*(a-1)*(b-1);
    const u64 u=csqrt(u128(delta)*S*S);
    const u128 v=(u128(b)*S*(m*S+u)+2*a-1)/(2*a);
    W[a][b]=csqrt(v);
    if(W[a][b]>b*S)return 2;
  }
  unsigned pass=0,worstn=0;cpp_int worstnum=0,worstden=1;
  for(unsigned n=149;n<=N;n++){
    std::vector<std::vector<cpp_int>> d(n+1,std::vector<cpp_int>(n+1));
    for(unsigned s=n;s>=1;--s)for(unsigned a=1;a<=s;a++){
      cpp_int best=0;
      for(unsigned b=1;b<=n-s;b++){
        cpp_int v;
        if(admissible(s-a,n-s-b))v=ceildiv(d[s+b][b]*W[a][b],S);
        else v=d[s+b][b]*b;
        if(v>best)best=v;
      }
      d[s][a]=1+best;
    }
    cpp_int lhs=n*d[1][1],rhs=2*layered(n)-n;
    if(lhs>=rhs){std::cerr<<"not certified n="<<n<<"\n";return 1;}
    ++pass;if(lhs*worstden>worstnum*rhs){worstnum=lhs;worstden=rhs;worstn=n;}
  }
  std::cout<<"PASS "<<pass<<" orders 149.."<<N<<", scale="<<S<<", worst n="<<worstn<<", ratio="<<worstnum<<"/"<<worstden<<"\n";
  return pass==91?0:3;
}
