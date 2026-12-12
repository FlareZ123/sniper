// Exact rank-order test for the odd critical forced-pair boundary, Agent 6.
// Compile with g++ -O3 -std=c++17 critical_forced_pair6.cpp.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
struct S { int t; vector<int> L; unsigned mask; };
long long check(int h,int d,int a) {
 vector<S> subs;
 for(unsigned M=1;M<(1u<<d);++M){int t=__builtin_popcount(M);if(t<h||t>h+3)continue;vector<int>L;for(int x=0;x<d;++x)if((M>>x)&1)L.push_back(x);subs.push_back({t,L,M});}
 sort(subs.begin(),subs.end(),[&](const S& x,const S& y){return x.t>y.t;});
 vector<int> P(d);iota(P.begin(),P.end(),0);long long tested=0,surv=0;
 do { for(unsigned Q=1;Q<(1u<<h);++Q){
  if(Q & ((1u<<max(0,a-1))-1))continue;
  ++tested;int wq=-1,hq=-1;bool ok1=false,ok2=false,valid=true;
  for(const S& s:subs){int t=s.t;array<int,9> R{};int j=0;for(int x:P)if((s.mask>>x)&1)R[j++]=x;assert(j==t);
   unsigned Lset=0,Rset=0;bool same=true;unsigned shifted=Q<<(t-h);
   for(int i=0;i<t;++i)if((shifted>>i)&1){Lset|=1u<<s.L[i];Rset|=1u<<R[i];same&=(s.L[i]==R[i]);}
   if(t>=h+2){if(Lset!=Rset){valid=false;break;}}
   else {int rankset=0;for(int i=0;i<t;++i)if((Lset>>R[i])&1)rankset|=1<<i;
    int &old=(t==h?wq:hq);if(old!=-1 && old!=rankset){valid=false;break;}old=rankset;
    if(t==h)ok1|=same;else ok2|=same;
   }
  }
  if(valid){++surv;if(!ok1||!ok2){cerr<<"FAIL "<<h<<' '<<d<<' '<<a<<' '<<Q<<'\n';return -1;}}
 } }while(next_permutation(P.begin(),P.end()));
 cout<<h<<' '<<d<<' '<<a<<": "<<tested<<" tested, "<<surv<<" survived PASS\n";return surv;
}
int main(){for(auto c:vector<array<int,3>>{{2,6,1},{3,7,1},{3,6,2},{3,7,0},{3,6,1},{3,5,2},{3,7,2},{4,6,3},{4,7,3},{4,7,2},{4,8,2},{4,8,1},{4,8,3},{5,9,4}}){assert(check(c[0],c[1],c[2])>=0);}}
