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
using ll=long long;using A=array<int,8>;
ll fl(ll x,ll y){assert(y>0);return x>=0?x/y:-((-x+y-1)/y);}ll ce(ll x,ll y){return -fl(-x,y);}
bool bound(ll &l,ll&h,ll c,ll d,ll L,ll U){if(c<0){c=-c;d=-d;ll a=L;L=-U;U=-a;}if(!c)return L<=d&&d<=U&&l<=h;l=max(l,ce(L-d,c));h=min(h,fl(U-d,c));return l<=h;}
struct Search{
 Bounds B;int r,d,e,o,qdeg,vdeg,m;vector<V> inv;set<A> good;ll oddcalls=0,evencalls=0,factors=0;A f{},O{}; // O[j] = c_(2j+1)
 Search(int R,int D):B(R),r(R),d(D),e(r/2),o((r-1)/2),qdeg(e-d),vdeg(o-d),m(n-r),inv(r+1){assert(qdeg>=1&&vdeg>=0);for(int k=1;k<r;k++){inv[k].resize(B.hi[k+1]+1);for(int b=0;b<=B.hi[k+1];b++)inv[k][b]=lower_bound(B.next[k].begin(),B.next[k].end(),b)-B.next[k].begin();}O[0]=n;f[0]=1;}
 int U(int j){return B.hi[2*j+1];}int L(int j){return B.lo[2*j+1];}
 bool opair(int j,int a,int b){int k=2*j+1;return L(j)<=a&&a<=U(j)&&L(j+1)<=b&&b<=B.skip[k][a];}
 bool oddok(){for(int j=0;j<o;j++)if(!opair(j,O[j],O[j+1]))return false;return true;}
 bool evens(){++oddcalls;if(good.count(f))return true;if(!oddok())return false;A low{},high{};for(int j=1;j<=e;j++){int k=2*j;low[j]=B.lo[k];high[j]=B.next[k-1][O[j-1]];if(j<=o)low[j]=max(low[j],inv[k][O[j]]);if(low[j]>high[j])return false;}
 A q{};q[0]=1;auto coeff=[&](int k){ll x=0;for(int i=max(0,k-qdeg);i<=min(k,d);i++)x+=ll(f[i])*q[k-i];return x;};
 for(int E=low[1];E<=high[1];E++){int T=O[1],v=2*E/n,z=2*E%n;if(3*T<(n-z)*v*v+z*(v+1)*(v+1)-n*E+n-2)continue;int S=max(0,E-C(r,2)-C(m,2)),a=S/m,b=S%m;auto core=[&](int k){return C(r,k)+(m-b)*C(a,k-1)+b*C(a+1,k-1);};bool ok=true;for(int j=1;j<=o;j++)if(O[j]<core(2*j+1)){ok=false;break;}if(!ok)continue;A l=low;for(int j=2;j<=e;j++)l[j]=max(l[j],core(2*j));for(int j=2;j<=e;j++)if(l[j]>high[j])ok=false;if(!ok)continue;
 q[1]=E-f[1];if(qdeg==1){if(q[1]<=0)continue;bool ok=true;for(int j=2;j<=e;j++)if(coeff(j)<l[j]||coeff(j)>high[j]){ok=false;break;}if(ok)return true;continue;}
 for(int top=max(1,int(ce(l[e],f[d])));top<=high[e]/f[d];top++){q[qdeg]=top;
  if(qdeg==2){bool ok=true;for(int j=2;j<=e;j++)if(coeff(j)<l[j]||coeff(j)>high[j]){ok=false;break;}if(ok)return true;continue;}
  if(qdeg==3){q[2]=0;ll lo=LLONG_MIN/4,hi=LLONG_MAX/4;bool ok=true;for(int j=2;j<=e;j++)if(!bound(lo,hi,j-2>=0&&j-2<=d?f[j-2]:0,coeff(j),l[j],high[j])){ok=false;break;}if(ok)return true;continue;}
  assert(qdeg==4);q[2]=q[3]=0;ll lo3=LLONG_MIN/4,hi3=LLONG_MAX/4; // c_(2e-2) determines q3 independently of q2.
  if(!bound(lo3,hi3,f[d],coeff(e-1),l[e-1],high[e-1]))continue;
  for(ll u=lo3;u<=hi3;u++){q[3]=u;ll lo=LLONG_MIN/4,hi=LLONG_MAX/4;bool ok=true;for(int j=2;j<=e;j++)if(!bound(lo,hi,j-2>=0&&j-2<=d?f[j-2]:0,coeff(j),l[j],high[j])){ok=false;break;}if(ok)return true;}
 }
 }
 return false;
 }
 void accept(){if(good.count(f))return;if(evens()){good.insert(f);cout<<"FACTOR "<<r<<" "<<d;for(int j=1;j<=d;j++)cout<<" "<<f[j];cout<<endl;}}
 // odd quotient degree 0: all factor coefficients positive; enumerate with even quotient linear.
 void vzero(){assert(qdeg==1);for(int top=1;top<=B.hi[r];top++)for(int u=1;top*u<=B.hi[r];u++){if(n*top>U(d)||n*top<L(d))continue;f[d]=top;function<void(int,int,int)> rec=[&](int j,int prevE,int prevO){if(j==d+1){accept();return;}if(j==d){int E=top+u*f[j-1],T=n*top;if(E<B.lo[2*j]||E>B.hi[2*j]||E>B.next[2*j-1][prevO]||T>B.next[2*j][E]||top*u>B.next[2*j+1][T])return;O[j]=T;accept();return;}int lo=max({1,int(ce(L(j),n)),B.lo[2*j]-u*f[j-1]});int hi=min(U(j)/n,B.next[2*j-1][prevO]-u*f[j-1]);for(int a=lo;a<=hi;a++){int E=a+u*f[j-1],T=n*a;if(T>B.next[2*j][E])continue;f[j]=a;O[j]=T;rec(j+1,E,T);}};rec(1,1,n);}}
 // odd quotient degree 1, use top coefficient c_(2o+1)=f_d*p.
 void vone(){for(int top=1;top<=min(B.hi[r],U(o));top++){f[d]=top;for(int p=1;p*top<=U(o);p++){O[o]=p*top;if(O[o]<L(o))continue;
  function<void(int)> rec=[&](int j){if(j==d){int T=n*top+p*f[j-1];if(!opair(j-1,O[j-1],T)||!opair(j,T,O[o]))return;O[j]=T;accept();return;}int lo=L(j),hi=B.skip[2*j-1][O[j-1]];for(int T=lo;T<=hi;T++){if((T-p*f[j-1])%n)continue;int a=(T-p*f[j-1])/n;if(d==2&&a<=0)continue;if(j==d-1){int last=n*top+p*a;if(!opair(j,T,last)||!opair(j+1,last,O[o]))continue;}f[j]=a;O[j]=T;rec(j+1);}};rec(1);
 }}}
 // d=2, quotient degree 2 or 3. Negative real irreducible quadratic has a,b>0, discriminant>0 nonsquare.
 void quadratic(){assert(d==2&&vdeg>=2);for(int b=1;b<=min(B.hi[r],U(o));b++){f[2]=b;for(int a=1;;a++){
  // universal upper bound on middle quotient v2: vdeg=2 gives <=U(o)/b; vdeg=3 follows c9=b*v2+a*v3.
  if(a>U(1)/(2*n)&&ll(n)*b+ll(a)*(U(1)-n*a)+U(o-(vdeg==3?1:0))/b<L(2))break;
  if(a*a<=4*b)continue;int dis=a*a-4*b,z=sqrt(dis);if(z*z==dis)continue;f[1]=a;if(good.count(f))continue;
  for(int s=1;b*s<=U(o);s++){O[o]=b*s;if(O[o]<L(o))continue;
   for(int t=L(1);t<=U(1);t++){int p=t-n*a;O[1]=t;
    if(vdeg==2){O[2]=n*b+a*p+s;O[3]=b*p+a*s;if(oddok())accept();if(good.count(f))break;continue;}
    ll l=LLONG_MIN/4,h=LLONG_MAX/4;if(!bound(l,h,1,ll(n)*b+ll(a)*p,L(2),B.skip[3][t]))continue;if(!bound(l,h,a,ll(b)*p+s,L(3),U(3)))continue;if(!bound(l,h,b,ll(a)*s,L(4),U(4)))continue;
    for(ll u=l;u<=h;u++){O[2]=n*b+a*p+u;O[3]=b*p+a*u+s;O[4]=b*u+a*s;if(oddok())accept();if(good.count(f))break;}if(good.count(f))break;
   }if(good.count(f))break;
  }
 }}}
 // d=3, quotient degree 2. Bound a1 by a concave quadratic obtained from c5>=L5,c9<=U9.
 void cubic(){assert(d==3&&vdeg==2);for(int c=1;c<=min(B.hi[r],U(o));c++){f[3]=c;for(int s=1;c*s<=U(o);s++){O[o]=c*s;if(O[o]<L(o))continue;for(int t=L(1);t<=U(1);t++){O[1]=t;
  ll A=n*s,Bc=ll(n)*n*c+ll(s)*t,Cc=ll(n)*(U(4)-ll(c)*t)+ll(s)*s-ll(s)*L(2);auto F=[&](ll a){return -A*a*a+Bc*a+Cc;};ll mid=fl(Bc,2*A);if(F(mid)<F(mid+1))mid++;if(F(mid)<0)continue;ll R=1+(abs(Bc)+abs(Cc))/A;ll l=-R,h=mid;while(l<h){ll u=l+(h-l)/2;if(F(u)>=0)h=u;else l=u+1;}ll amin=l;l=mid;h=R;while(l<h){ll u=l+(h-l+1)/2;if(F(u)>=0)l=u;else h=u-1;}ll amax=l;
  for(ll a=amin;a<=amax;a++){f[1]=a;ll p=t-n*a;ll l=LLONG_MIN/4,h=LLONG_MAX/4;if(!bound(l,h,n,a*p+s,L(2),B.skip[3][t])||!bound(l,h,p,ll(n)*c+a*s,L(3),U(3))||!bound(l,h,s,c*p,L(4),U(4)))continue;for(ll b=l;b<=h;b++){f[2]=b;if(good.count(f))continue;O[2]=n*b+a*p+s;O[3]=n*c+b*p+a*s;O[4]=c*p+b*s;if(oddok())accept();}}
 }}}}
 void run(){if(vdeg==0)vzero();else if(vdeg==1)vone();else if(d==2)quadratic();else if(d==3)cubic();else abort();cerr<<"DONE n="<<n<<" r="<<r<<" d="<<d<<" factors="<<good.size()<<" oddcalls="<<oddcalls<<endl;}
};
int main(int argc,char**argv){n=atoi(argv[1]);int r=atoi(argv[2]),d=atoi(argv[3]);Search s(r,d);s.run();}
