// Exact prefix bound for triangle-saturating periodic path quotients.
// C++17, Boost multiprecision. All arithmetic exact.
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <algorithm>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std; using boost::multiprecision::cpp_int;
using U=uint64_t;
constexpr int K=16,B=2*K;
constexpr U S=1000000000000ULL;
using Matrix=vector<vector<U>>;
Matrix traces(int m){
 Matrix tr(B+1,vector<U>(B+1));
 for(int v=0;v<m;++v){
  Matrix a(B+1,vector<U>(m)),b=a;a[0][v]=1;
  for(int n=0;n<B;++n){
   for(auto& row:b)fill(row.begin(),row.end(),0);
   for(int l=0;l<=n;++l)for(int u=0;u<m;++u){U c=a[l][u];if(!c)continue;
    if(u>0)b[l][u-1]+=c;else b[l+1][u]+=c;
    if(u+1<m)b[l][u+1]+=c;else b[l+1][u]+=c;
   }
   a.swap(b);
   for(int l=0;l<=n+1;++l)tr[n+1][l]+=a[l][v];
  }
 }
 return tr;
}
int main(){
 vector<cpp_int> fact(3*K+1,1),p3(3*K+1,1);for(int i=1;i<=3*K;++i){fact[i]=fact[i-1]*i;p3[i]=p3[i-1]*3;}
 U mx=0;int arg=0;Matrix t33;
 for(int m=2;m<=2*K+1;++m){auto tr=traces(m);U z=0;
  for(int k=1;k<=K;++k)for(int l=0;l<=k;++l){int n=3*k,r=k+l,b=2*k-l;cpp_int bin=fact[n]/(fact[r]*fact[b]);cpp_int den=cpp_int(m)*n*p3[n],num=cpp_int(S)*bin*tr[b][l];z+=((num+den-1)/den).convert_to<U>();}
  if(z>mx){mx=z;arg=m;}assert(20*z<3*S);
  if(m==2*K+1)t33=tr;
  cout<<"m="<<m<<" upper_prefix="<<z<<"\n";
 }
 auto t34=traces(34);
 for(int b=1;b<=B;++b)for(int l=0;l<=b;++l){U inf=0;if(!l&&b%2==0){cpp_int c=fact[b]/(fact[b/2]*fact[b/2]);inf=c.convert_to<U>();}assert(t34[b][l]==t33[b][l]+inf);}
 cout<<"max exact upper prefix="<<mx<<" at m="<<arg<<"\nPASS\n";
}
