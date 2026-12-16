// Exact finite-field diagnostics, not premises of the rational proofs.
// g++ -O3 -std=c++17 non_dyadic_rank_agent11.cpp -o rankcheck && ./rankcheck
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <random>
#include <vector>
using namespace std;
using V=vector<int>; using M=vector<V>;
const int P=1009;
int mod(int x){ x%=P; return x<0?x+P:x; }
int inv(int x){int a=1;for(int e=P-2;e;e>>=1,x=x*x%P)if(e&1)a=a*x%P;return a;}
int gauss(M a){int r=0,n=a.size(),d=a[0].size();for(int j=0;j<d&&r<n;++j){int k=r;while(k<n&&!a[k][j])++k;if(k==n)continue;swap(a[r],a[k]);int u=inv(a[r][j]);for(int i=r+1;i<n;++i)if(a[i][j]){int c=a[i][j]*u%P;for(int l=j+1;l<d;++l)a[i][l]=mod(a[i][l]-c*a[r][l]);a[i][j]=0;}++r;}return r;}
int fullrank(const V& f){int n=f.size(),d=(n-1)/2;M a(2*n-1,V(d));for(int j=1;j<=d;++j){for(int i=0;i<n;++i){a[i+j][j-1]=mod(a[i+j][j-1]+f[j]-f[i]);if(j!=n-1-j)a[i+n-1-j][j-1]=mod(a[i+n-1-j][j-1]+f[n-1-j]-f[i]);}}return gauss(a);}
int generic(const V& f){int m=f.size(),r=0;for(int y:{2,3,7}){M a(m,V(m));for(int i=0;i<m;++i)for(int t=0;t<m;++t){int j=(i-t+m)%m;a[i][t]=mod((f[t]-f[j])*(t+j>=m?y:1));}r=max(r,gauss(a));}return r;}
int period(const V& f){int n=f.size();for(int m=1;m<=n;++m)if(n%m==0){bool ok=true;for(int i=m;i<n;++i)if(f[i]!=f[i%m]){ok=false;break;}if(ok)return m;}abort();}
bool aligned(const V& f,int m,int p){int k=m/p;for(int j=0;j<m;++j)if(f[j]!=f[j/k*k])return false;return true;}
// Monic cyclotomic polynomials, exact integer coefficients for sizes tested.
using W=vector<long long>;
W quotient(W a,const W& b,bool &ok){int n=(int)a.size()-(int)b.size();if(n<0){ok=all_of(a.begin(),a.end(),[](auto x){return x==0;});return {};}
 W q(n+1);for(int j=n;j>=0;--j){q[j]=a[j+b.size()-1];for(int i=0;i<(int)b.size();++i)a[j+i]-=q[j]*b[i];}ok=all_of(a.begin(),a.end(),[](auto x){return x==0;});return q;}
vector<W> cyclo(129);
void init(){for(int m=1;m<=128;++m){W a(m+1);a[0]=-1;a[m]=1;for(int d=1;d<m;++d)if(m%d==0){bool ok;a=quotient(a,cyclo[d],ok);assert(ok);}cyclo[m]=a;}}
int freq(const V& f){int m=f.size(),r=0;W a(f.begin(),f.end());while(a.size()&&a.back()==0)a.pop_back();for(int d=2;d<=m;++d)if(m%d==0){bool ok;quotient(a,cyclo[d],ok);if(!ok)r+=cyclo[d].size()-1;}return r;}
long long na=0,nb=0,nc=0;int primepower(int n){for(int p=3;p<=n;p+=2){bool prime=true;for(int j=2;j*j<=p;++j)if(p%j==0){prime=false;break;}if(prime){int k=n;while(k%p==0)k/=p;if(k==1)return p;}}return 0;}
bool scalar(const V& f,const V& b){int a=*find_if(f.begin(),f.end(),[](int x){return x;});for(int i=0;i<(int)f.size();++i)if(f[i]!=a*b[i])return false;return true;}
void check(const V& f){int m=f.size();if(all_of(f.begin(),f.end(),[](int x){return x==0;}))return;int p=primepower(m);if(p){int target=(m-m/p)/2;bool eq=aligned(f,period(f),p);int r=fullrank(f);assert(r>=target+!eq);if(eq)assert(r==target);++na;}
 int r=generic(f),low=(m+1)/2+(m%2==0);bool eq=false;
 if(m==3)eq=true;if(m==6)eq=scalar(f,{0,1,0,0,1,0})||scalar(f,{0,0,1,1,0,0});
 if(m%4==0){V b(m);for(int j=0;j<m/2;++j)b[j]=b[m-1-j]=j%2;eq=scalar(f,b);}
 assert(r>=low+!eq);if(eq)assert(r==low);++nb;
 if(m%2==0){V g=f;g.insert(g.end(),f.begin(),f.end());int kap=fullrank(g)-m/2,def=r-m/2,R=freq(f),a=find_if(f.begin(),f.end(),[](int x){return x;})-f.begin();assert(8*(kap+def)>=R+4*a-2);assert(16*kap>=R+4*a-2);++nc;}
}
int main(){init();mt19937 rng(3988);for(int m=3;m<=32;++m){int d=(m-1)/2,base=m<=18?3:2,lim=1;for(int j=0;j<d;++j)lim*=base;int count=min(lim,4096);for(int v=1;v<count;++v){int x=v;V f(m);for(int j=1;j<=d;++j){f[j]=f[m-1-j]=base==3?x%3-1:x%2;x/=base;}check(f);}for(int i=0;i<80;++i){V f(m);for(int j=1;j<=d;++j)f[j]=f[m-1-j]=(int)(rng()%9)-4;check(f);}}
 for(int m:{36,40,44,48,54,60,64,75,81,100,125,128})for(int i=0;i<40;++i){V f(m);for(int j=1;j<=(m-1)/2;++j)f[j]=f[m-1-j]=(int)(rng()%5)-2;check(f);}
 for(int p:{3,5,7,11})for(int m=p;m<=125;m*=p)for(int k=1;k<m;k*=p){int b=p*k;V f(m);for(int i=0;i<m;++i){int j=(i%b)/k;f[i]=min(j,p-1-j);}check(f);}
 cout<<"PASS odd-prime-power profiles "<<na<<", generic pencil profiles "<<nb<<", two-repeat profiles "<<nc<<"\n";
}
