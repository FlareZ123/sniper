// Exact Sylvester determinant interpolation. Input: K-degrees m,n and
// A-degree bounds d,e; coefficients in K ascending, each A ascending.
#include <gmpxx.h>
#include <vector>
#include <iostream>
#include <cassert>
using namespace std;using Z=mpz_class;using P=vector<Z>;using M=vector<P>;
Z de(const Z&a,const Z&b){assert(b!=0&&mpz_divisible_p(a.get_mpz_t(),b.get_mpz_t()));Z r;mpz_divexact(r.get_mpz_t(),a.get_mpz_t(),b.get_mpz_t());return r;}
Z eval(const P&p,int x){Z r=0;for(auto i=p.rbegin();i!=p.rend();i++)r=r*x+*i;return r;}
Z det(M A){int n=A.size(),sg=1;Z old=1;for(int k=0;k<n-1;k++){if(A[k][k]==0){int i=k+1;while(i<n&&A[i][k]==0)i++;if(i==n)return 0;swap(A[i],A[k]);sg=-sg;}Z z=A[k][k];for(int i=k+1;i<n;i++){for(int j=k+1;j<n;j++)A[i][j]=de(A[i][j]*z-A[i][k]*A[k][j],old);A[i][k]=0;}old=z;}return sg*A[n-1][n-1];}
int main(int argc,char**argv){int m,n,d,e;assert(bool(cin>>m>>n>>d>>e)&&m>0&&n>0&&d>=0&&e>=0);M f(m+1,P(d+1)),g(n+1,P(e+1));for(auto&v:f)for(auto&z:v)assert(bool(cin>>z));for(auto&v:g)for(auto&z:v)assert(bool(cin>>z));int N=n*d+m*e;auto sample=[&](int a){P u(m+1),v(n+1);for(int j=0;j<=m;j++)u[j]=eval(f[j],a);for(int j=0;j<=n;j++)v[j]=eval(g[j],a);M T(m+n,P(m+n));for(int i=0;i<n;i++)for(int j=0;j<=m;j++)T[i][i+j]=u[m-j];for(int i=0;i<m;i++)for(int j=0;j<=n;j++)T[n+i][i+j]=v[n-j];return det(move(T));};P y(N+1);for(int a=0;a<=N;a++)y[a]=sample(a);
 // Newton forward-difference interpolation, with N! common denominator.
 Z fac=1;for(int j=2;j<=N;j++)fac*=j;Z mult=fac;P out(N+1),fall{1};for(int k=0;k<=N;k++){Z c=mult*y[0];for(int j=0;j<=k;j++)out[j]+=c*fall[j];if(k==N)break;for(int i=0;i<N-k;i++)y[i]=y[i+1]-y[i];fall.push_back(0);for(int i=k+1;i>=1;i--)fall[i]=fall[i-1]-k*fall[i];fall[0]*=-k;mult=de(mult,Z(k+1));}
 for(Z&c:out)c=de(c,fac);if(argc>1)for(int a=-1;a>=-N-1;a--)assert(eval(out,a)==sample(a));while(out.size()>1&&out.back()==0)out.pop_back();cout<<out.size()<<"\n";for(auto&z:out)cout<<z<<"\n";
}
