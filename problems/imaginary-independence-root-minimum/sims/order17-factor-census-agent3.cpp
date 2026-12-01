#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <functional>
#include <iostream>
#include <limits>
#include <set>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;using ll=long long;using boost::multiprecision::cpp_int;
constexpr int M=10;using A=array<ll,M>;
ll C(int n,int k){if(k<0||k>n)return 0;ll r=1;for(int j=1;j<=k;j++)r=r*(n-j+1)/j;return r;}
ll floorq(ll x,ll y){assert(y>0);ll q=x/y;return q-(x%y<0);}
ll ceilq(ll x,ll y){return -floorq(-x,y);}
bool linear(ll a,ll b,ll L,ll H,ll &l,ll &h){if(a<0)return linear(-a,-b,-H,-L,l,h);if(!a)return L<=b&&b<=H&&l<=h;l=max(l,ceilq(L-b,a));h=min(h,floorq(H-b,a));return l<=h;}
cpp_int power(ll x,int d){cpp_int r=1;for(;d;--d)r*=x;return r;}
struct Bounds{int n,r,m;vector<ll> L,U;vector<vector<int>> next,skip,inv;Bounds(int N,int R):n(N),r(R),m(n-r),L(r+1),U(r+1),next(r+1),skip(r+1),inv(r+1){U[0]=1;for(int j=0;j<r;j++){int a=n/r+(j<n%r);for(int k=j+1;k>0;k--)U[k]+=a*U[k-1];}for(int k=0;k<=r;k++)L[k]=C(r,k);L[1]=U[1]=n;/* no connectedness assumption */
 vector<vector<int>> cap(r+1);for(int k=0;k<=r;k++)cap[k].push_back(0);for(int mask=1;mask<(1<<n);mask++){int colors=0;bool ok=true;for(int a=mask;a;a&=a-1){int c=1<<(__builtin_ctz((unsigned)a)%r);if(colors&c){ok=false;break;}colors|=c;}if(!ok)continue;int k=__builtin_popcount((unsigned)mask),least=__builtin_ctz((unsigned)mask),ext=0;for(int v=0;v<least;v++)if(!(colors&(1<<(v%r))))ext++;cap[k].push_back(cap[k].back()+ext);}for(int k=1;k<r;k++){assert((ll)cap[k].size()==U[k]+1);next[k].resize(U[k]+1);int b=0;cpp_int p=power(C(r,k),k+1),q=power(C(r,k+1),k);for(int a=0;a<=U[k];a++){while(b<U[k+1]&&b<cap[k][a]&&ll(k+1)*(b+1)<=ll(n-k)*a&&power(b+1,k)*p<=power(a,k+1)*q)b++;next[k][a]=b;}inv[k].resize(U[k+1]+1);for(int b=0;b<=U[k+1];b++)inv[k][b]=lower_bound(next[k].begin(),next[k].end(),b)-next[k].begin();}
 for(int k=1;k+2<=r;k++){skip[k].resize(U[k]+1);for(int a=0;a<=U[k];a++)skip[k][a]=next[k+1][next[k][a]];}}
 ll core(int k,int e)const{int s=max(0ll,ll(e)-C(r,2)-C(m,2)),a=s/m,b=s%m;return C(r,k)+(m-b)*C(a,k-1)+b*C(a+1,k-1);}
 bool low_pair(int e,int t)const{int q=2*e/n,z=2*e%n;return 3ll*t>=(n-z)*q*q+z*(q+1)*(q+1)-n*e&&t>=core(3,e);}
};
struct Search{Bounds B;int n,r,d,e,o,pdeg,qdeg,rootcap;A f{},O{},p{},q{};set<A> out;ll oddtests=0;Search(int n,int r,int d):B(n,r),n(n),r(r),d(d),e(r/2),o((r-1)/2),pdeg(o-d),qdeg(e-d),rootcap((n-1)*(n-2)/6){assert(n==17&&r>=6&&r<=12&&d>=2&&pdeg>=0&&qdeg>=1&&pdeg<=2&&qdeg<=3);f[0]=q[0]=1;p[0]=n;O[0]=n;}
 ll prod(const A&f,const A&q,int j,int z){ll a=0;for(int i=max(0,j-z);i<=min(j,d);i++)a+=f[i]*q[j-i];return a;}
 bool oddok(){for(int j=1;j<=o;j++){int k=2*j+1;if(O[j]<B.L[k]||O[j]>B.U[k])return false;if(j>1&&O[j]>B.skip[k-2][O[j-1]])return false;}return true;}
 bool evenok(){++oddtests;A lo{},hi{};for(int j=1;j<=e;j++){int k=2*j;lo[j]=B.L[k];hi[j]=B.next[k-1][O[j-1]];if(j<=o)lo[j]=max(lo[j],ll(B.inv[k][O[j]]));if(lo[j]>hi[j])return false;}
 for(int edge=lo[1];edge<=hi[1];edge++){if(!B.low_pair(edge,O[1]))continue;A l=lo;bool ok=1;for(int j=1;j<=o;j++)if(O[j]<B.core(2*j+1,edge)){ok=0;break;}if(!ok)continue;for(int j=2;j<=e;j++){l[j]=max(l[j],B.core(2*j,edge));if(l[j]>hi[j])ok=0;}if(!ok)continue;
 q[1]=edge-f[1];if(qdeg==1){if(q[1]<=0)continue;bool pass=1;for(int j=2;j<=e;j++){ll v=prod(f,q,j,qdeg);if(v<l[j]||v>hi[j]){pass=0;break;}}if(pass)return true;continue;}
 for(ll top=max(1ll,ceilq(l[e],f[d]));top<=hi[e]/f[d];top++){q[qdeg]=top;
  if(qdeg==2){bool pass=1;for(int j=2;j<=e;j++){ll v=prod(f,q,j,qdeg);if(v<l[j]||v>hi[j]){pass=0;break;}}if(pass)return true;continue;}
  assert(qdeg==3);q[2]=0;ll low=-1000000000,high=1000000000;bool pass=1;for(int j=2;j<=e;j++)if(!linear(j-2<=d?f[j-2]:0,prod(f,q,j,qdeg),l[j],hi[j],low,high)){pass=0;break;}if(pass)return true;
 }
 }
 return false;}
 void accept(){if(d==2){ll D=f[1]*f[1]-4*f[2];if(f[1]<=0||D<=0)return;ll z=sqrt((long double)D);while((z+1)*(z+1)<=D)++z;while(z*z>D)--z;if(z*z==D)return;}if(out.count(f))return;for(int j=1;j<=o;j++)O[j]=prod(f,p,j,pdeg);if(oddok()&&evenok())out.insert(f);}
 // Coefficients of f=prod(1-h_i y) obey |f_j|<=binom(d,j)*rootcap^j.
 ll fb(int j){ll x=C(d,j);for(int i=0;i<j;i++)x*=rootcap;return x;}
 void small_quotient(){for(ll top=1;top<=min(B.U[2*e],B.U[2*o+1]);top++){f[d]=top;ll pmin=pdeg?max(1ll,ceilq(B.L[2*o+1],top)):n,pmax=pdeg?B.U[2*o+1]/top:n;for(ll pt=pmin;pt<=pmax;pt++){if(!pdeg&&top*n>B.U[2*o+1])continue;if(pdeg)p[1]=pt;O[o]=top*pt;if(r%2==0&&B.next[r-1][O[o]]<top)continue;
 function<void(int)> rec=[&](int j){if(j==d){ll T=n*top+(pdeg?p[1]*f[d-1]:0);if(T<B.L[2*d+1]||T>B.U[2*d+1]||T>B.skip[2*d-1][O[d-1]])return;if(pdeg&&O[o]>B.skip[2*d+1][T])return;accept();return;}ll a=pdeg?p[1]*f[j-1]:0;ll low=-fb(j),high=fb(j);if(!linear(n,a,B.L[2*j+1],min(B.U[2*j+1],ll(B.skip[2*j-1][O[j-1]])),low,high))return;for(ll x=low;x<=high;x++){f[j]=x;O[j]=n*x+a;rec(j+1);}};rec(1);
 }}}
 void quadratic(){assert(d==2&&pdeg==2);for(ll b=1;b<=min(B.U[2*e],B.U[2*o+1]);b++){f[2]=b;for(ll a=1;a<=2*rootcap;a++){ll D=a*a-4*b;if(D<=0)continue;f[1]=a;if(out.count(f))continue;if(n*b+a*(B.U[3]-n*a)+B.U[2*o+1]/b<B.L[5])continue;for(ll pt=max(1ll,ceilq(B.L[2*o+1],b));pt<=B.U[2*o+1]/b;pt++){p[2]=pt;for(ll t=B.L[3];t<=B.U[3];t++){p[1]=t-n*a;accept();if(out.count(f))break;}if(out.count(f))break;}}}}
 void cubic(){assert(d==3&&pdeg==2);for(ll c=1;c<=min(B.U[2*e],B.U[2*o+1]);c++){f[3]=c;for(ll pt=max(1ll,ceilq(B.L[2*o+1],c));pt<=B.U[2*o+1]/c;pt++){p[2]=pt;if(r%2==0&&B.next[r-1][c*pt]<c)continue;for(ll a=-fb(1);a<=fb(1);a++){f[1]=a;ll tl=B.L[3],th=B.U[3],coef=n*c-a*pt;if(!linear(coef,-n*a*coef,n*B.L[9]-pt*B.U[5]+pt*pt,n*B.U[9]-pt*B.L[5]+pt*pt,tl,th))continue;for(ll t=tl;t<=th;t++){p[1]=t-n*a;f[2]=0;ll low=-fb(2),high=fb(2);bool pass=1;for(int j=2;j<=o;j++)if(!linear(j-2<=pdeg?p[j-2]:0,prod(f,p,j,pdeg),B.L[2*j+1],j==2?B.skip[3][t]:B.U[2*j+1],low,high)){pass=0;break;}if(!pass)continue;for(ll b=low;b<=high;b++){f[2]=b;accept();}}}}}}
 void high_degree(){assert(qdeg==1&&pdeg<=1);for(ll top=1;top<=min(B.U[2*e],B.U[2*o+1]);top++){f[d]=top;ll pmin=pdeg?max(1ll,ceilq(B.L[2*o+1],top)):0,pmax=pdeg?B.U[2*o+1]/top:0;for(ll pt=pmin;pt<=pmax;pt++){p[1]=pt;if(!pdeg&&top*n>B.U[2*o+1])continue;for(ll qt=max(1ll,ceilq(B.L[2*e],top));qt<=B.U[2*e]/top;qt++){q[1]=qt;function<void(int,int,int)> rec=[&](int j,int prevO,int edge){if(j==d+1){accept();return;}ll a=pt*f[j-1],b=qt*f[j-1],l=-fb(j),h=fb(j);if(j==d)l=h=top;int k=2*j;ll L=B.L[k],H=B.next[k-1][prevO];if(j>1)L=max(L,B.core(k,edge));if(!linear(1,b,L,H,l,h))return;ll OL=B.L[k+1],OH=B.U[k+1];if(j>1)OL=max(OL,B.core(k+1,edge));if(!linear(n,a,OL,OH,l,h))return;for(ll x=l;x<=h;x++){int E=x+b,T=n*x+a;if(T>B.next[k][E])continue;if(j==1&&!B.low_pair(E,T))continue;f[j]=x;rec(j+1,T,j==1?E:edge);}};rec(1,n,0);}}}}
 void run(){if(qdeg==1)high_degree();else if(pdeg<=1)small_quotient();else if(d==2)quadratic();else cubic();for(auto&f:out){cout<<n<<" "<<r<<" "<<d;for(int j=0;j<=d;j++)cout<<" "<<f[j];cout<<"\n";}cerr<<n<<" "<<r<<" "<<d<<" factors="<<out.size()<<" oddtests="<<oddtests<<"\n";}
};
int main(int argc,char**argv){assert(argc==3);int r=stoi(argv[1]),d=stoi(argv[2]);assert(6<=r&&r<=12&&2<=d&&d<=r/2-1&&(d>=3||r<=9));Search(17,r,d).run();}
