// Literal modular rank diagnostics for the image-shift theorem (not a proof premise).
// g++ -O3 -std=c++17 shift_rank_agent11.cpp -o shiftcheck && ./shiftcheck
#include <algorithm>
#include <cassert>
#include <iostream>
#include <random>
#include <vector>
using namespace std; using V=vector<int>;using M=vector<V>;using W=vector<long long>;
const int P=1009;
int mod(int x){x%=P;return x<0?x+P:x;}
int inv(int x){int a=1;for(int e=P-2;e;e>>=1,x=x*x%P)if(e&1)a=a*x%P;return a;}
int gauss(M a){int r=0,n=a.size(),d=a[0].size();for(int j=0;j<d&&r<n;++j){int k=r;while(k<n&&!a[k][j])++k;if(k==n)continue;swap(a[r],a[k]);int u=inv(a[r][j]);for(int i=r+1;i<n;++i)if(a[i][j]){int c=a[i][j]*u%P;for(int l=j+1;l<d;++l)a[i][l]=mod(a[i][l]-c*a[r][l]);a[i][j]=0;}++r;}return r;}
int fullrank(const V& f){int n=f.size(),d=(n-1)/2;M a(2*n-1,V(d));for(int j=1;j<=d;++j)for(int i=0;i<n;++i){a[i+j][j-1]=mod(a[i+j][j-1]+f[j]-f[i]);if(j!=n-1-j)a[i+n-1-j][j-1]=mod(a[i+n-1-j][j-1]+f[j]-f[i]);}return gauss(a);}
int generic(const V& f){int m=f.size(),r=0;for(int y:{2,3,7}){M a(m,V(m));for(int i=0;i<m;++i)for(int t=0;t<m;++t){int j=(i-t+m)%m;a[i][t]=mod((f[t]-f[j])*(t+j>=m?y:1));}r=max(r,gauss(a));}return r;}
W quotient(W a,const W& b,bool &ok){int n=(int)a.size()-(int)b.size();if(n<0){ok=all_of(a.begin(),a.end(),[](auto x){return x==0;});return {};}
 W q(n+1);for(int j=n;j>=0;--j){q[j]=a[j+b.size()-1];for(int i=0;i<(int)b.size();++i)a[j+i]-=q[j]*b[i];}ok=all_of(a.begin(),a.end(),[](auto x){return x==0;});return q;}
vector<W> cyclo(257);
void init(){for(int m=1;m<=256;++m){W a(m+1);a[0]=-1;a[m]=1;for(int d=1;d<m;++d)if(m%d==0){bool ok;a=quotient(a,cyclo[d],ok);assert(ok);}cyclo[m]=a;}}
int freq(const V& f){int m=f.size(),r=0;W a(f.begin(),f.end());while(a.size()&&a.back()==0)a.pop_back();for(int d=2;d<=m;++d)if(m%d==0){bool ok;quotient(a,cyclo[d],ok);if(!ok)r+=cyclo[d].size()-1;}return r;}
long long tested=0,repeated=0,small=0;
void check(const V& f,int knownR=-1){int n=f.size(),d=(n-1)/2;if(all_of(f.begin(),f.end(),[](int x){return x==0;}))return;int a=find_if(f.begin(),f.end(),[](int x){return x;})-f.begin(),e=2*fullrank(f)-d,R=knownR<0?freq(f):knownR,t=0,T=0,bad=0;
 for(int i=1;i<=d;++i){t+=(f[i]==0)!=(f[i-1]==0);T+=f[i]!=f[i-1];if(i>=a)bad+=(f[i]==0)==(f[i-a]==0);}
 assert(e>=1);assert(bad<=e);assert(t<=(2*e+1)*(d/a));assert(T<=2*e+3*t);assert(a<=2*e+4*T);assert(a*a<=46*e*d);assert(648LL*n*e>=1LL*R*R);if(16*e<=d){assert(R<=2*a+(n%2?22:18)*e);++small;}++tested;
}
void repeatcheck(const V& f,int q){int m=f.size();if(all_of(f.begin(),f.end(),[](int x){return x==0;}))return;V G;for(int i=0;i<q;++i)G.insert(G.end(),f.begin(),f.end());int n=G.size(),e=2*fullrank(G)-(n-1)/2,em=2*fullrank(f)-(m-1)/2,gg=2*generic(f)-m,R=freq(f),a=find_if(f.begin(),f.end(),[](int x){return x;})-f.begin();
 // gg=2g, so all checks are integer inequalities. Modular lower bounds
 // for em and g are diagnostic rather than certified upper estimates.
 if(q%2)assert(2*e>=2*em+(q-1)*gg);else{assert(2*e>=2+q*gg);assert(8*e>=R+4*q-2);if(q==2){int kk=2*fullrank(G)-m;assert(kk>=gg);assert(4*(kk+gg)>=R+4*a-(m%2?6:2));assert(8*kk>=R+4*a-(m%2?6:2));}}++repeated;check(G);
}
int main(){init();mt19937 rng(3988);for(int n=3;n<=30;++n){int d=(n-1)/2,base=n<=18?3:2,lim=1;for(int j=0;j<d;++j)lim*=base;int count=min(lim,4096);for(int v=0;v<count;++v){int x=v;V f(n);for(int j=1;j<=d;++j){f[j]=f[n-1-j]=base==3?x%3-1:x%2;x/=base;}check(f);if(n<=12&&v%7==0)for(int q:{2,3,4,5})repeatcheck(f,q);}for(int i=0;i<100;++i){V f(n);for(int j=1;j<=d;++j)f[j]=f[n-1-j]=(int)(rng()%9)-4;check(f);if(i<10&&n<=25)for(int q:{2,3,4,5})repeatcheck(f,q);}}
 for(int n:{33,35,36,45,48,54,60,63,64,75,81,96,125,128,160,192,243,256})for(int i=0;i<25;++i){V f(n);for(int j=1;j<=(n-1)/2;++j)f[j]=f[n-1-j]=(int)(rng()%5)-2;check(f);}
 // Folded, digit-dilated, repeated, and central-block witnesses.
 for(int a:{1,2,3,4,5,8,16})for(int k:{1,2,3,4,5,8,16}){int m=4*a*k;if(m>256)continue;V f(m);for(int j=0;j<m/2;++j)f[j]=f[m-1-j]=(j/a)%2;check(f);for(int q:{2,3,4,5})if(m*q<=256)repeatcheck(f,q);}
 for(int n=3;n<=256;++n)for(int a:{1,n/6,n/4,n/3,(n-1)/2})if(a>0&&2*a<n){V f(n);for(int i=a;i<n-a;++i)f[i]=1;check(f);}
 // Large low-defect folded profiles: R equals that of the repeated base block.
 for(int q:{16,18,20}){V f(64);for(int j=0;j<32;++j)f[j]=f[63-j]=j%2;int R=freq(f);V G;for(int j=0;j<q;++j)G.insert(G.end(),f.begin(),f.end());check(G,R);}
 cout<<"PASS profiles "<<tested<<", repetition checks "<<repeated<<", small-defect divisor checks "<<small<<"\n";
}
