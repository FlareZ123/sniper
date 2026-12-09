#include <boost/multiprecision/cpp_int.hpp>
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <vector>
using Z=boost::multiprecision::cpp_int;
using V=std::vector<Z>;
using Small=std::vector<unsigned>;
// Branch vertices 0=v, 1=w, 2..t+1 private leaves. Root is external.
std::array<Small,3> local(int t){
  std::array<Small,3> c; for(auto &a:c)a.resize(t+2);
  for(unsigned s=1;s<(1u<<(t+2));++s){
    bool v=s&1,w=s&2;
    bool leaves_ok=w||((s>>2)==((1u<<t)-1));
    bool w_ok=v||w||(s>>2);
    if(!leaves_ok||!w_ok)continue;
    int k=__builtin_popcount(s)-1; // every feasible branch uses >=1 vertex
    c[0][k]++;
    if(v||w){c[1][k]++; if(!v)c[2][k]++;}
  }return c;
}
V multiply(const V&a,const Small&b){
  V z(a.size()+b.size()-1);
  for(size_t j=0;j<b.size();++j)if(b[j])
    for(size_t i=0;i<a.size();++i)z[i+j]+=a[i]*b[j];
  while(z.size()>1&&z.back()==0)z.pop_back();return z;
}
Z at(const V&a,int i){return i>=0&&i<(int)a.size()?a[i]:Z(0);}
void check(const V&a,int n,int want){
  assert((int)a.size()==n+1&&a.back()==1);
  int m=std::max_element(a.begin(),a.end())-a.begin();assert(m==want);
  int lo=0;while(a[lo]==0)++lo;
  for(int i=0;i<n;++i){assert(a[i]>=0);if(i<m)assert(a[i]<=a[i+1]);else assert(a[i]>=a[i+1]);}
  for(int i=0;i<=n;++i)if(i!=m)assert(a[i]<a[m]);
  int bad=0,first=-1,zero=0;
  for(int i=lo+1;i<n;++i){Z diff=a[i]*a[i]-a[i-1]*a[i+1];if(diff<0){if(first<0)first=i;++bad;}else if(diff==0)++zero;}
  std::cout<<"n="<<n<<" support="<<lo<<".."<<n<<" unique_mode="<<m<<" unimodal=yes LC_failures="<<bad<<" first="<<first<<" LC_equalities="<<zero<<'\n';
  assert(!bad&&!zero);
  for(int i=m-2;i<=m+1;++i)std::cout<<"delta["<<i<<"]*10^9/peak="<<((a[i+1]-a[i])*1000000000/a[m])<<'\n';
}
int main(){
  V A{1},C{1},E{1};int M=0,n=1;
  for(auto [t,r]:{std::pair<int,int>{8,127},{9,517}}){
    auto f=local(t);for(int j=0;j<r;++j){A=multiply(A,f[0]);C=multiply(C,f[1]);E=multiply(E,f[2]);++M;n+=t+2;}
  }
  V D(n+1),F(n+2);
  for(int i=0;i<=n;++i)D[i]=at(A,i-M-1)+at(C,i-M)-at(E,i-M);
  for(int i=0;i<=n+1;++i)F[i]=at(A,i-M-1)+at(A,i-M-2)+at(C,i-M-1);
  check(D,n,3805);check(F,n+1,3807);
}
