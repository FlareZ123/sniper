// Exact replay for Agent 23's fourth-moment rate theorem.
// g++ -O3 -std=c++17 permanent_fourth_moment_agent23.cpp -o check && ./check
#include <cassert>
#include <boost/multiprecision/cpp_int.hpp>
#include <cstdint>
#include <iostream>
#include <vector>
#include <array>
#include <algorithm>
using I=boost::multiprecision::cpp_int;
I ipow(I a,int b){I r=1;while(b--)r*=a;return r;}
struct Stats {int n,q; std::vector<I> zero,total,mom; I fourth=0;};
Stats enumerate(int n,int q){
  int N=1<<n, lim=(int)ipow(q,n); std::vector<std::pair<std::array<int,6>,int>> rows;
  for(int i=0;i<lim;i++){auto a=std::array<int,6>{};int v=i,first=0;for(int j=0;j<n;j++){a[j]=v%q;v/=q;if(!first&&a[j])first=a[j];}if(!first||first==1)rows.push_back({a,first?q-1:1});}
  Stats s{n,q,std::vector<I>(n),std::vector<I>(n),std::vector<I>(n+1),0};
  std::array<int,64> P{}; P[0]=1;
  auto go=[&](auto&&go,int d,const std::array<int,64>&p,I wt)->void{
    bool z=true;for(int m=0;m<N;m++)if(p[m]){z=false;break;}
    s.total[d]+=wt;if(z)s.zero[d]+=wt;
    if(d==n-1){I prod=1, sum=0; s.mom[0]+=wt;for(int i=0;i<n;i++){int a=p[(N-1)^(1<<i)]? -1 : q-1;prod*=a;sum+=a;s.mom[i+1]+=wt*prod;}s.fourth+=wt*ipow(sum,4);return;}
    if(z){for(int e=d+1;e<n;e++){I w=wt*ipow(q,n*(e-d));s.total[e]+=w;s.zero[e]+=w;}I w=wt*ipow(q,n*(n-1-d));for(int t=0;t<=n;t++)s.mom[t]+=w*ipow(q-1,t);s.fourth+=w*ipow(n*(q-1),4);return;}
    for(auto&[a,w]:rows){std::array<int,64> b{};for(int m=0;m<N;m++)if(p[m])for(int j=0;j<n;j++)if(!(m&(1<<j))&&a[j]){int k=m|(1<<j);b[k]=(b[k]+p[m]*a[j])%q;}go(go,d+1,b,wt*w);}
  };go(go,0,P,1);
  for(int d=0;d<n;d++)assert(s.total[d]==ipow(q,n*d));return s;
}
struct F{I a,b;};F plus(F x,F y){return{x.a*y.b+y.a*x.b,x.b*y.b};}F minus(F x,F y){return{x.a*y.b-y.a*x.b,x.b*y.b};}F times(F x,F y){return{x.a*y.a,x.b*y.b};}bool le(F x,F y){return x.a*y.b<=y.a*x.b;}F gamma(const Stats&s,int k){return{s.zero[s.n-k],s.total[s.n-k]};}
F moment(const Stats&s,int t){return{s.mom[t],s.total[s.n-1]*ipow(s.q-1,t)};}
void check(int n,int q){auto s=enumerate(n,q);auto r=enumerate(n-1,q);F g=gamma(r,1);auto d=minus(g,gamma(r,2));
  for(int k=1;k<=n-2;k++){auto a=minus(gamma(s,k),gamma(s,k+1)),b=minus(gamma(s,k+1),gamma(s,k+2));I Q=ipow(q,k+2);assert(le(times({Q-1,Q},b),a));}
  for(int t=1;t<=std::min(n,2);t++){assert(le(moment(s,t),g)&&le(g,moment(s,t)));}
  if(n>=3)assert(le(moment(s,3),g));
  if(n>=4)assert(le(moment(s,4),plus(times({2,q},g),times({q-2,q},gamma(r,2)))));
  assert(le(gamma(s,1),{s.fourth,s.total[n-1]*ipow(n*(q-1),4)}));
  if(n>=4)assert(le(gamma(s,1),plus(plus(minus(g,times({q-2,q},d)),times({6,n},g)),{8,n*n})));
  std::cout<<"PASS n="<<n<<" q="<<q<<" gamma="<<s.zero[n-1].convert_to<double>()/s.total[n-1].convert_to<double>()<<"\n";
}
int main(){for(int q:{3,5,7}){check(3,q);check(4,q);}}
