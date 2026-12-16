// Independent exact certificate for the minimum imaginary-root order.
// C++17 + Boost integer arithmetic; no floating point or graph generator.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std; using boost::multiprecision::cpp_int;
using V=vector<int>; using I=long long;
int C(int a,int b){if(b<0||b>a)return 0;int x=1;for(int i=1;i<=b;++i)x=x*(a-i+1)/i;return x;}
cpp_int ipow(int a,int k){cpp_int p=1;while(k--)p*=a;return p;}
int n=17;
struct Bounds{
 int r;V lo,hi;vector<V> next,skip;
 Bounds(int R):r(R),lo(r+1),hi(r+1),next(r+1),skip(r+1){
  V z(r+1);z[0]=1;for(int j=0;j<r;++j){int sz=n/r+(j<n%r);for(int k=j+1;k>0;--k)z[k]+=sz*z[k-1];}
  for(int k=0;k<=r;++k){lo[k]=C(r,k);hi[k]=z[k];}lo[1]=hi[1]=n;hi[2]=min(hi[2],C(n,2)-(n-1));
 vector<vector<int>> per(r+1),rank(r+1,vector<int>(1<<n));
 for(int b=1;b<(1<<n);b++){int cm=0;bool ok=true;for(int a=b;a;a&=a-1){int c=1<<(__builtin_ctz((unsigned)a)%r);if(cm&c){ok=false;break;}cm|=c;}if(ok){int k=__builtin_popcount((unsigned)b);per[k].push_back(b);rank[k][b]=per[k].size();}}
  for(int k=1;k<r;++k){int b=0,f=0;next[k].resize(hi[k]+1);
   for(int a=0;a<=hi[k];++a){while(f<(int)per[k+1].size() && rank[k][per[k+1][f]&(per[k+1][f]-1)]<=a)++f;while(b<hi[k+1]&&b<f&&I(k+1)*(b+1)<=I(n-k)*a&&ipow(b+1,k)*ipow(C(r,k),k+1)<=ipow(a,k+1)*ipow(C(r,k+1),k))++b;next[k][a]=b;}
  }
  for(int k=1;k+2<=r;++k){skip[k].resize(hi[k]+1);for(int a=0;a<=hi[k];++a)skip[k][a]=next[k+1][next[k][a]];}
 }
 bool valid(const V &v) const {
  assert((int)v.size()==r+1&&v[0]==1&&v[1]==n);
  for(int k=2;k<=r;++k)if(v[k]<lo[k]||v[k]>hi[k]||v[k]>next[k-1][v[k-1]])return false;
  int e=v[2],t=v[3];int q=2*e/n,z=2*e%n;if(3*t<(n-z)*q*q+z*(q+1)*(q+1)-n*e+n-2)return false;
  if(n>r){int m=n-r,s=max(0,e-C(r,2)-C(m,2)),a=s/m,b=s%m;
   for(int k=3;k<=r;++k)if(v[k]<C(r,k)+(m-b)*C(a,k-1)+b*C(a+1,k-1))return false;
  }
  return true;
 }
 // Enumerate only one parity at a time, solving its first nonconstant
 // coefficient from the root equation, rather than choosing the edge/triangle
 // counts first. Skip constraints are relaxed transitive adjacent bounds.
 vector<V> parity(int h,int p)const{
  const int last=(r-p)/2; vector<V> out; V v(r+1);v[0]=1;v[1]=n;
  vector<I> w(last+1);w[last]=(last%2?-1:1);for(int j=last-1;j>=0;--j)w[j]=-h*w[j+1];
  function<void(int,I)> dfs=[&](int j,I sum){
   if(j==1){if(sum%w[1])return;I a=-sum/w[1];int k=p+2;if(a<lo[k]||a>hi[k])return;if(j<last&&v[k+2]>skip[k][a])return;v[k]=(int)a;out.push_back(v);return;}
   int k=p+2*j;for(int a=lo[k];a<=hi[k];++a){if(j<last&&v[k+2]>skip[k][a])continue;v[k]=a;dfs(j-1,sum+w[j]*a);}
  };
  assert(last>=1);dfs(last,(p?n:1)*w[0]);return out;
 }
};
V multiply(const V&a,const V&b){V v(a.size()+b.size()-1);for(int i=0;i<(int)a.size();++i)for(int j=0;j<(int)b.size();++j)v[i+j]+=a[i]*b[j];return v;}
int main(int argc,char**argv){n=atoi(argv[1]);int r=atoi(argv[2]),h=atoi(argv[3]);Bounds B(r);auto E=B.parity(h,0),O=B.parity(h,1);cerr<<"Parity "<<E.size()<<" "<<O.size()<<endl;vector<vector<V>> odd(B.hi[3]+1);for(auto &b:O)odd[b[3]].push_back(move(b));long long cnt=0;for(auto&a:E){for(int t=B.lo[3];t<=B.next[2][a[2]];++t){if(a[4]>B.next[3][t])continue;for(auto &b:odd[t]){V v=a;for(int k=3;k<=r;k+=2)v[k]=b[k];if(B.valid(v)){cnt++;for(int x:v)cout<<x<<" ";cout<<"\n";}}}}cerr<<"count "<<cnt<<endl;}
