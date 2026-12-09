#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <cassert>
using namespace std; using ll=long long; using A=array<int,5>; using P=array<ll,40>;
const int r=39,m=78;
ll pw(ll x,int e,int p){ll a=1;for(;e;e>>=1,x=x*x%p)if(e&1)a=a*x%p;return a;}
P multiply(const P& a,const P& b,int p){P c={};for(int i=0;i<=r;i++)if(a[i])for(int j=0;j<=r-i;j++)if(b[j])c[i+j]=(c[i+j]+a[i]*b[j])%p;return c;}
A canonical(A a){A best=a;for(int u=1;u<5;u++)for(int v=0;v<5;v++){A b;for(int i=0;i<5;i++)b[i]=a[(u*i+v)%5];best=min(best,b);}return best;}
int main(){vector<A> v;long long total=0;for(int a=0;a<=m;a++)for(int b=0;b<=m-a;b++)for(int c=0;c<=m-a-b;c++)for(int d=0;d<=m-a-b-c;d++){A n={a,b,c,d,m-a-b-c-d};total++;if(n==canonical(n))v.push_back(n);}cerr<<"compositions "<<total<<" affine orbits "<<v.size()<<"\n";
for(int p:{11,31,41,1000000021}){ll w=1;for(int g=2;w==1;g++)w=pw(g,(p-1)/5,p);assert(pw(w,5,p)==1&&w!=1);ll roots[5];roots[0]=1;for(int i=1;i<5;i++)roots[i]=roots[i-1]*w%p;ll s=0;for(auto x:roots)s+=x;assert(s%p==0);P row[5][79];for(int i=0;i<5;i++){row[i][0]={1};for(int n=1;n<=m;n++){row[i][n]=row[i][n-1];for(int j=min(r,n);j>=1;j--)row[i][n][j]=(row[i][n][j]+roots[i]*row[i][n-1][j-1])%p;}}vector<A> out;for(auto n:v){P f={1};for(int i=0;i<5;i++)f=multiply(f,row[i][n[i]],p);if(f[r]==0)out.push_back(n);}v.swap(out);cerr<<p<<" -> "<<v.size()<<"\n";}
for(auto n:v){for(int i=0;i<5;i++)cout<<n[i]<<(i==4?'\n':' ');}}
