#include <algorithm>
#include <array>
#include <iostream>
#include <vector>
#include <cassert>
using namespace std;
using ll=long long;
using A=array<int,7>;
const int r=39,m=78;
ll pw(ll x,int e,int p){ll a=1;for(;e;e>>=1,x=x*x%p)if(e&1)a=a*x%p;return a;}
ll C[79][40],root[7];
int eval(A n,int p){ll dp[40]={1},nd[40];int used=0;for(int a=0;a<7;a++){fill(nd,nd+40,0);ll q[40];for(int j=0;j<=min(n[a],r);j++)q[j]=C[n[a]][j]*pw(root[a],j,p)%p;for(int k=0;k<=min(used,r);k++)for(int j=0;j<=min(n[a],r-k);j++)nd[k+j]=(nd[k+j]+dp[k]*q[j])%p;copy(nd,nd+40,dp);used+=n[a];}return dp[r];}
int main(){vector<A> v; A a;while(cin>>a[0]){for(int j=1;j<7;j++)cin>>a[j];v.push_back(a);}for(int p:{29,43,1000000009}){assert((p-1)%7==0);int g=2;while(pw(g,(p-1)/7,p)==1)g++;root[0]=1;root[1]=pw(g,(p-1)/7,p);assert(root[1]!=1&&pw(root[1],7,p)==1);for(int i=2;i<7;i++)root[i]=root[i-1]*root[1]%p;ll s=0;for(auto x:root)s+=x;assert(s%p==0);for(int n=0;n<=78;n++){C[n][0]=1;for(int k=1;k<=min(n,r);k++)C[n][k]=(C[n-1][k-1]+C[n-1][k])%p;}vector<A> w;for(auto a:v)if(eval(a,p)==0)w.push_back(a);v.swap(w);cerr<<p<<" -> "<<v.size()<<"\n";}for(auto a:v){for(int x:a)cout<<x<<" ";cout<<"\n";}}
