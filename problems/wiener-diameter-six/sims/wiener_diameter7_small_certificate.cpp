#include <algorithm>
#include <cassert>
#include <iostream>
#include <vector>
using namespace std;
using ll=long long;
int main(){
 const ll INF=1LL<<60;
 vector<int> exceptions;
 for(int n=8;n<600;++n){
  int N=n-2;
  vector<ll> a(N+1,INF),b(N+1,INF); a[0]=0;
  for(int m=1;m<=N;++m)for(int s=3;s<=m;++s){
   ll C1=2LL*s*s-2*s+3*n-1;
   a[m]=min(a[m],a[m-s]+C1);
   b[m]=min(b[m],b[m-s]+C1);
   if(s>=5){ll C2=1LL*s*s+4*n-3+(1LL*(s-1)*(s-1)+1)/2;
    b[m]=min(b[m],min(a[m-s],b[m-s])+C2);}
  }
  ll pure=INF,mixed=INF;
  for(int m=3;m<=N-3;++m){
   ll central=1LL*(m+1)*(N-m+1);
   pure=min(pure,a[m]+a[N-m]-central);
   mixed=min(mixed,min({b[m]+a[N-m],a[m]+b[N-m],b[m]+b[N-m]})-central);
  }
  assert(pure<=mixed);
  if(pure==mixed){exceptions.push_back(n);cout<<"tie n="<<n<<" W="<<1LL*(3*n-1)*N-pure<<'\n';}
 }
 assert((exceptions==vector<int>{13,19}));
 cout<<"PASS 592 orders; exactly two mixed ties\n";
}
