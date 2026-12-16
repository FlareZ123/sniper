// Exact parity join and planar group hull data. Bounds adapted from Agent 8.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <map>
#include <tuple>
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
 vector<V> parity(int h,int p)const{
  const int last=(r-p)/2; vector<V> out; V v(r+1);v[0]=1;v[1]=n;
  vector<I> w(last+1),mn(last+1),mx(last+1);w[last]=(last%2?-1:1);for(int j=last-1;j>=0;--j)w[j]=-h*w[j+1];
  for(int j=1;j<=last;j++){int k=p+2*j;mn[j]=mn[j-1]+min(w[j]*lo[k],w[j]*hi[k]);mx[j]=mx[j-1]+max(w[j]*lo[k],w[j]*hi[k]);}
  auto fl=[](I x,I y){assert(y>0);return x>=0?x/y:-((-x+y-1)/y);};auto ce=[&](I x,I y){return -fl(-x,y);};
  function<void(int,I)> dfs=[&](int j,I sum){
   int k=p+2*j;I l=lo[k],u=hi[k];
   if(j<last)l=max(l,(I)(lower_bound(skip[k].begin(),skip[k].end(),v[k+2])-skip[k].begin()));
   I L=-sum-mx[j-1],U=-sum-mn[j-1];if(w[j]<0){I z=L;L=-U;U=-z;}I z=abs(w[j]);l=max(l,ce(L,z));u=min(u,fl(U,z));
   for(I a=l;a<=u;++a){v[k]=int(a);if(j==1){assert(sum+w[j]*a==0);out.push_back(v);}else dfs(j-1,sum+w[j]*a);}
  };
  assert(last>=1);dfs(last,(p?n:1)*w[0]);return out;
 }
};
struct KD {
 struct Node{array<int,8>lo{},hi{};int a,b,l=-1,r=-1;};vector<array<int,8>> p;vector<Node> T;int dim;
 KD(vector<array<int,8>> a,int D):p(move(a)),dim(D){if(!p.empty())build(0,p.size());}
 int build(int a,int b){Node x;x.a=a;x.b=b;for(int j=0;j<dim;j++){x.lo[j]=INT_MAX;x.hi[j]=INT_MIN;for(int i=a;i<b;i++){x.lo[j]=min(x.lo[j],p[i][j]);x.hi[j]=max(x.hi[j],p[i][j]);}}int u=T.size();T.push_back(x);if(b-a<=12)return u;int k=0;for(int j=1;j<dim;j++)if(x.hi[j]-x.lo[j]>x.hi[k]-x.lo[k])k=j;if(x.hi[k]==x.lo[k])return u;int m=(a+b)/2;nth_element(p.begin()+a,p.begin()+m,p.begin()+b,[&](auto&x,auto&y){return x[k]<y[k];});int l=build(a,m),r=build(m,b);T[u].l=l;T[u].r=r;return u;}
 bool query(const array<int,8>&l,const array<int,8>&h,int u=0){if(T.empty())return false;Node&x=T[u];bool all=true;for(int j=0;j<dim;j++){if(x.hi[j]<l[j]||x.lo[j]>h[j])return false;if(x.lo[j]<l[j]||x.hi[j]>h[j])all=false;}if(all)return true;if(x.l>=0)return query(l,h,x.l)||query(l,h,x.r);for(int i=x.a;i<x.b;i++){bool ok=true;for(int j=0;j<dim;j++)if(p[i][j]<l[j]||p[i][j]>h[j]){ok=false;break;}if(ok)return true;}return false;}
 void report(const array<int,8>&l,const array<int,8>&h,vector<array<int,8>>&out,int u=0){if(T.empty())return;Node&x=T[u];bool all=true;for(int j=0;j<dim;j++){if(x.hi[j]<l[j]||x.lo[j]>h[j])return;if(x.lo[j]<l[j]||x.hi[j]>h[j])all=false;}if(all){out.insert(out.end(),p.begin()+x.a,p.begin()+x.b);return;}if(x.l>=0){report(l,h,out,x.l);report(l,h,out,x.r);return;}for(int i=x.a;i<x.b;i++){bool ok=true;for(int j=0;j<dim;j++)if(p[i][j]<l[j]||p[i][j]>h[j]){ok=false;break;}if(ok)out.push_back(p[i]);}}
};
// Group the exact joins by (leading coefficient, next coefficient), and also
// by the leading coefficient alone. The key (top,0) is unambiguous: c_(r-1)>0.
struct Groups {
 struct G {long long count=0;vector<pair<int,int>> D;};
 vector<pair<int,int>> ij;vector<int> off;int L=0,r;vector<int> hi;
 map<pair<int,int>,G> data;
 Groups(const Bounds&B):r(B.r),hi(B.hi){for(int i=2;i<=r;i++)for(int j=i+1;j<=r;j++){ij.push_back({i,j});off.push_back(L);L+=hi[i]+1;}}
 void add(const V&v,int r){for(int b:{0,v[r-1]}){auto&g=data[{v[r],b}];if(g.count++==0)g.D.resize(L,{INT_MAX,INT_MIN});for(int k=0;k<(int)ij.size();k++){auto[i,j]=ij[k];auto&z=g.D[off[k]+v[i]];z.first=min(z.first,v[j]);z.second=max(z.second,v[j]);}}}
 void print(){for(auto&[key,g]:data){auto[a,b]=key;cerr<<a<<' '<<b<<' '<<g.count<<'\n';for(int k=0;k<(int)ij.size();k++){auto[i,j]=ij[k];for(int x=0;x<=hi[i];x++){auto[y,z]=g.D[off[k]+x];if(y<=z)cout<<a<<' '<<b<<' '<<i<<' '<<j<<' '<<x<<' '<<y<<' '<<z<<'\n';}}}}
};
int main(int argc,char**argv){n=atoi(argv[1]);int r=atoi(argv[2]),h=atoi(argv[3]);Bounds B(r);auto O=B.parity(h,1);cerr<<"Odd "<<O.size()<<endl;int dim=(r-1)/2;vector<array<int,8>> odd;odd.reserve(O.size());for(auto&b:O){array<int,8>x{};for(int j=0;j<dim;j++)x[j]=b[3+2*j];odd.push_back(x);}O.clear();O.shrink_to_fit();KD tree(move(odd),dim);auto E=B.parity(h,0);cerr<<"Even "<<E.size()<<endl;
 vector<V>A(r+1);for(int k=1;k<r;k++){A[k].resize(B.hi[k+1]+1);for(int b=0;b<=B.hi[k+1];b++)A[k][b]=lower_bound(B.next[k].begin(),B.next[k].end(),b)-B.next[k].begin();}
 bool emit=argc>4&&string(argv[4])=="--vectors";Groups G(B);long long pass=0;int m=n-r;vector<array<int,8>> ep;int edim=r/2;
 for(auto&a:E){int e=a[2];int S=max(0,e-C(r,2)-C(m,2)),v=S/m,b=S%m;auto lowcore=[&](int k){return C(r,k)+(m-b)*C(v,k-1)+b*C(v+1,k-1);};bool good=true;for(int k=4;k<=r;k+=2)if(a[k]<lowcore(k)){good=false;break;}if(!good)continue;int q=2*e/n,z=2*e%n;int tt=(n-z)*q*q+z*(q+1)*(q+1)-n*e+n-2;
 array<int,8>L{},U{};for(int j=0;j<dim;j++){int k=3+2*j;L[j]=max(B.lo[k],lowcore(k));U[j]=B.next[k-1][a[k-1]];if(k<r)L[j]=max(L[j],A[k][a[k+1]]);if(k==3)L[j]=max(L[j],(tt+2)/3);if(L[j]>U[j]){good=false;break;}}if(!good)continue;
 vector<array<int,8>> matches;tree.report(L,U,matches);for(auto&v:matches){++pass;for(int j=0;j<dim;j++)a[3+2*j]=v[j];assert(B.valid(a));if(emit){for(int x:a)cout<<x<<' ';cout<<'\n';}else G.add(a,r);}
 }
 cerr<<"count "<<pass<<endl;if(!emit)G.print();
}
