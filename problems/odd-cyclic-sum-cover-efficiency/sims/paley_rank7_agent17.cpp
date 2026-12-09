#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using P=vector<int>;constexpr int ell=7;
int mod(long long x){x%=ell;return x<0?x+ell:x;}
long long pw(long long a,long long b,int p){long long z=1;for(;b;b>>=1,a=a*a%p)if(b&1)z=z*a%p;return z;}
vector<int> factors(int n){vector<int>v;for(int a=2;a<=n/a;a++)if(n%a==0){v.push_back(a);while(n%a==0)n/=a;}if(n>1)v.push_back(n);return v;}
void trim(P&a){while(!a.empty()&&!a.back())a.pop_back();}
P rem(P a,const P&b){if(b.empty())abort();int inv=pw(b.back(),ell-2,ell);while(a.size()>=b.size()){int k=a.size()-b.size(),v=mod(1LL*a.back()*inv);for(int i=0;i<(int)b.size();++i){int z=a[k+i]+49-v*b[i];a[k+i]=z%7;}trim(a);}return a;}
P gcdpoly(P a,P b){trim(a);trim(b);while(!b.empty()){P c=rem(a,b);a=move(b);b=move(c);}return a;}
int main(int argc,char**argv){if(argc!=3)return 1;int p=atoi(argv[1]);if(atoi(argv[2])!=ell)return 2;if(p<7||p%4!=3||((p-3)/4)%ell)return 2;for(int a=2;a<=p/a;a++)if(p%a==0)return 2;for(int a=2;a<=ell/a;a++)if(ell%a==0)return 2;int m=(p-1)/2,j=(p-3)/4,g=2;auto fac=factors(p-1);for(;g<p;++g){bool ok=true;for(int a:fac)if(pw(g,(p-1)/a,p)==1)ok=false;if(ok)break;}vector<int>chi(p,-1);chi[0]=0;for(int a=1;a<p;a++)chi[1LL*a*a%p]=1;
 P A0(m),A1(m),B0(m),B1(m);int mid=(p+1)/2,x=1;for(int e=0;e<p-1;++e){if(x!=1&&x!=mid){int y=chi[x]*chi[(1-x+p)%p];P&v=y==1?(e%2?A1:A0):(e%2?B1:B0);v[e/2]=1;}x=1LL*x*g%p;}
 // det modulo Z^m-1, integer convolution (not floating point).
 P D(m);for(int a=0;a<m;++a){if(A0[a]){for(int b=0;b<m-a;++b)D[a+b]+=B0[b];for(int b=m-a;b<m;++b)D[a+b-m]+=B0[b];}if(A1[a]){int k=(a+1)%m;for(int b=0;b<m-k;++b)D[k+b]-=B1[b];for(int b=m-k;b<m;++b)D[k+b-m]-=B1[b];}}for(int&v:D)v=mod(v);P X(m+1);X[0]=ell-1;X[m]=1;P gd=gcdpoly(X,D),gz=X;for(const P&v:{A0,A1,B0,B1})gz=gcdpoly(gz,v);
 int d1=gd.size()-1,d0=gz.size()-1;cout<<"p="<<p<<" ell="<<ell<<" generator="<<g<<" det_gcd_deg="<<d1<<" rank0_gcd_deg="<<d0<<" nullity="<<d1+d0<<endl;}
