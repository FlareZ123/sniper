#include <algorithm>
#include <array>
#include <cassert>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using ll=long long;
using P=vector<int>;
int p; vector<int> inv;
inline int md(ll x){x%=p;return x<0?x+p:x;}
void trim(P&a){while(!a.empty()&&!a.back())a.pop_back();}
P rem(P a,const P&b){assert(!b.empty());while(a.size()>=b.size()){int k=a.size()-b.size(),z=md((ll)a.back()*inv[b.back()]);for(int i=0;i<(int)b.size();++i)a[i+k]=md(a[i+k]-(ll)z*b[i]);trim(a);}return a;}
P gcd(P a,P b){trim(a);trim(b);while(!b.empty()){P c=rem(a,b);a=move(b);b=move(c);}if(!a.empty()){int w=inv[a.back()];for(int&x:a)x=md((ll)x*w);}return a;}
int det(array<array<int,37>,37> a,int n){int d=1;for(int k=0;k<n;++k){int i=k;while(i<n&&!a[i][k])++i;if(i==n)return 0;if(i!=k){swap(a[i],a[k]);d=md(-d);}int z=a[k][k];d=md((ll)d*z);int iz=inv[z];for(i=k+1;i<n;++i)if(a[i][k]){int w=md((ll)a[i][k]*iz);for(int j=k+1;j<n;++j)a[i][j]=md(a[i][j]-(ll)w*a[k][j]);a[i][k]=0;}}return d;}
// rows of shifted F,G, columns ascending. For S1 omit degree 0 or 1.
int minor_val(const P&f,const P&g,int k,int omit){int m=6,n=31,size=m+n-2*k;array<array<int,37>,37>a{};for(int j=0;j<size;++j){int col=j+(k&&j>=omit);for(int i=0;i<n-k;++i)if(col>=i&&col<=i+m)a[i][j]=f[col-i];for(int i=0;i<m-k;++i)if(col>=i&&col<=i+n)a[n-k+i][j]=g[col-i];}return det(a,size);}
P interp(P v){int D=v.size()-1;P a(D+1),b{1};for(int k=0;k<=D;++k){for(int i=0;i<=k;++i)a[i]=md(a[i]+(ll)v[0]*b[i]);for(int i=0;i<D-k;++i)v[i]=md(v[i+1]-v[i]);if(k==D)break;P c(k+2);for(int i=0;i<=k;++i){c[i]=md(c[i]-(ll)k*b[i]);c[i+1]=md(c[i+1]+b[i]);}for(int&x:c)x=md((ll)x*inv[k+1]);b=move(c);}trim(a);return a;}
void print(const char*label,const P&a){cout<<label<<" "<<(int)a.size()-1;for(int v:a)cout<<" "<<v;cout<<"\n";}
int main(int argc,char**argv){p=argc>1?atoi(argv[1]):10007;assert(p>1364);inv.resize(p);inv[1]=1;for(int i=2;i<p;++i)inv[i]=md(-(ll)(p/i)*inv[p%i]);const int D=1364;P vr(D+1),v0(D+1),v1(D+1);for(int r=0;r<=D;++r){P A(40);int rp=1;for(int n=1;n<40;++n){A[n]=md(A[n-1]+rp);rp=md((ll)rp*r);}P f(7),g(32);for(int i=0;i<7;++i)f[i]=A[33+i];for(int i=0;i<32;++i)g[i]=A[1+i];vr[r]=minor_val(f,g,0,0);v0[r]=minor_val(f,g,1,1);v1[r]=minor_val(f,g,1,0);}
P R=interp(vr),S0=interp(v0),S1=interp(v1);P G=gcd(gcd(R,S0),S1);cerr<<"p="<<p<<" degrees "<<R.size()-1<<","<<S0.size()-1<<","<<S1.size()-1<<" gcd="<<G.size()-1<<" R const/lead="<<R[0]<<","<<R.back()<<"\n";print("gcd",G);print("R",R);print("S0",S0);print("S1",S1);}
