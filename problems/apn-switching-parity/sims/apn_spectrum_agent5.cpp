#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
using i64 = int64_t;
constexpr int P=998244353, ROOT=3;
int power(int x,i64 e){int r=1;for(;e;e>>=1,x=(i64)x*x%P)if(e&1)r=(i64)r*x%P;return r;}
int mod(i64 x){x%=P;return x<0?x+P:x;}
void ntt(vector<int>&a,bool inv){int n=a.size();assert((P-1)%n==0);for(int i=1,j=0;i<n;++i){int b=n>>1;for(;j&b;b>>=1)j^=b;j^=b;if(i<j)swap(a[i],a[j]);}for(int l=2;l<=n;l*=2){int w0=power(ROOT,(P-1)/l);if(inv)w0=power(w0,P-2);for(int i=0;i<n;i+=l){int w=1;for(int j=0;j<l/2;++j){int u=a[i+j],v=(i64)a[i+j+l/2]*w%P;int x=u+v,y=u-v;a[i+j]=x>=P?x-P:x;a[i+j+l/2]=y<0?y+P:y;w=(i64)w*w0%P;}}}if(inv){int z=power(n,P-2);for(auto& x:a)x=(i64)x*z%P;}}
void wht(vector<int>&a,bool modular=false){int n=a.size();for(int l=1;l<n;l*=2)for(int i=0;i<n;i+=2*l)for(int j=0;j<l;++j){int u=a[i+j],v=a[i+j+l];int x=u+v,y=u-v;if(modular){if(x>=P)x-=P;if(y<0)y+=P;}a[i+j]=x;a[i+j+l]=y;}}
int cube(int x){int a=mod(x);return (i64)((i64)a*a%P)*a%P;}
int main(int argc,char**argv){if(argc!=4){cerr<<"usage: spectrum n primitive_poly exponent\n";return 2;}int n=stoi(argv[1]);int poly=stoi(argv[2],nullptr,0);i64 d=stoll(argv[3]);if(n<2||n>22||d<=0)return 2;int N=1<<n,M=N-1;assert(3LL*N-2<P);vector<int>E(M),L(N,-1),F(N),g(N),h(N),mask(N),basis(n);int x=1;for(int i=0;i<M;++i){assert(x>0&&x<N&&L[x]<0);E[i]=x;L[x]=i;x<<=1;if(x&N)x^=poly;}assert(x==1);auto mul=[&](int a,int b){return a&&b?E[(L[a]+L[b])%M]:0;};for(int i=1;i<N;++i)F[i]=E[(d*L[i])%M];vector<int>der(N);for(int i=0;i<N;++i)++der[F[i]^F[i^1]];for(int v:der)assert(v==0||v==2);for(int i=0;i<n;++i)for(int j=0;j<n;++j)basis[i]|=(mul(1<<i,1<<j)&1)<<j;for(int c=1;c<N;++c){int j=__builtin_ctz((unsigned)c);mask[c]=mask[c^(1<<j)]^basis[j];}vector<bool>seen(N);for(int z:mask){assert(!seen[z]);seen[z]=true;}for(int i=0;i<N;++i){g[F[i]]+=1-2*(i&1);++h[F[i]];}auto w=g,u=h;wht(w);wht(u);vector<int>W(2*N);for(int j=0;j<M;++j)W[j]=cube(w[mask[E[j]]]);ntt(W,false);cerr<<"n="<<n<<" d="<<d<<" APN verified; prepared multiplicative transform\n";
for(int a=0;a<=1;++a){vector<int>A(2*N);for(int j=0;j<M;++j)A[j]=mod((a?g:h)[E[j]]);ntt(A,false);for(int j=0;j<2*N;++j)A[j]=(i64)A[j]*W[j]%P;ntt(A,true);vector<int>T(N);int iN=power(N,P-2);T[0]=(i64)N*N%P;for(int k=0;k<M;++k){int c=E[k];T[mask[c]]=(i64)mod((i64)cube(u[mask[c]])+A[k]+A[k+M])*iN%P;}wht(T,true);for(int &v:T)v=(i64)v*iN%P;map<int,int>hist;int ev=0,first=-1;assert(T[F[a]]==3*N-2);for(int b=0;b<N;++b)if(b!=F[a]){assert(T[b]%6==0&&T[b]<=2*N);int m=T[b]/6;++hist[m];if(m%2==0){++ev;if(first<0)first=b;}}if(n<=11){vector<int>D(N);for(int x=0;x<N;++x)for(int y=0;y<N;++y)++D[F[x]^F[y]^F[a^x^y]];assert(D==T);}cout<<"a="<<a<<" b0="<<T[0]<<" b1="<<T[1]<<" even_offgraph="<<ev<<" first="<<first<<" histogram";for(auto [k,v]:hist)cout<<" "<<k<<":"<<v;cout<<"\n";cout.flush();}
}
