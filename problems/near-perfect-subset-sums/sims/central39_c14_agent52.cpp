#include <array>
#include <iostream>
#include <vector>
#include <cassert>
#include <algorithm>
using namespace std;using ll=long long;using A=array<int,7>;using P=array<ll,40>;
const int r=39,m=78;
ll pw(ll x,int e,int p){ll a=1;for(;e;e>>=1,x=x*x%p)if(e&1)a=a*x%p;return a;}
struct Entry{A b;P c;int sum;};
ll roots[7];
P multiply(P a,P b,int p){P c={};for(int i=0;i<=r;i++)if(a[i])for(int j=0;j<=r-i;j++)if(b[j])c[i+j]=(c[i+j]+a[i]*b[j])%p;return c;}
P row(int a,int n,int b,int p){P c={1};for(int t=0;t<n;t++){ll x=t<b?p-roots[a]:roots[a];for(int j=min(r,t+1);j>=1;j--)c[j]=(c[j]+x*c[j-1])%p;}return c;}
void rec(const A& n,int i,int end,Entry e,vector<Entry>& out,int p){if(i==end){out.push_back(e);return;}for(int b=0;b<=n[i];b++){Entry f=e;f.b[i]=b;f.sum+=b;f.c=multiply(e.c,row(i,n[i],b,p),p);rec(n,i+1,end,f,out,p);}}
bool canon(const A& n,A b){for(int u=1;u<7;u++){bool good=true;for(int a=0;a<7;a++)if(n[a]!=n[u*a%7])good=false;if(good){A c;for(int a=0;a<7;a++)c[a]=b[u*a%7];if(c<b)return false;}}return true;}
int eval(const A& n,const A& b,int p){P c={1};for(int a=0;a<7;a++)c=multiply(c,row(a,n[a],b[a],p),p);return c[r];}
void init(int p){int g=2;while(pw(g,(p-1)/7,p)==1)g++;roots[0]=1;roots[1]=pw(g,(p-1)/7,p);assert(roots[1]!=1&&pw(roots[1],7,p)==1);for(int i=2;i<7;i++)roots[i]=roots[i-1]*roots[1]%p;ll s=0;for(auto x:roots)s+=x;assert(s%p==0);}
int main(){for(A n:{A{15,10,10,11,10,11,11},A{12,11,11,11,11,11,11}}){int p=29;init(p);Entry e={};e.c[0]=1;vector<Entry> L,R;rec(n,0,3,e,L,p);rec(n,3,7,e,R,p);vector<Entry> RR[79];for(auto x:R)RR[x.sum].push_back(x);long long total=0,normalized=0;vector<A> v;for(auto l:L)for(int t:{15,31})if(t>=l.sum)for(auto rr:RR[t-l.sum]){total++;A b=l.b;for(int a=3;a<7;a++)b[a]=rr.b[a];if(!canon(n,b))continue;normalized++;ll u=0;for(int j=0;j<=r;j++)u+=l.c[j]*rr.c[r-j];if(u%p==0)v.push_back(b);}cerr<<"profile "<<n[0]<<" total "<<total<<" normalized "<<normalized<<" mod29 "<<v.size()<<"\n";for(int q:{43,1000000009}){init(q);vector<A>w;for(auto b:v)if(eval(n,b,q)==0)w.push_back(b);v.swap(w);cerr<<q<<" -> "<<v.size()<<"\n";}for(A b:v){cout<<n[0];for(int x:b)cout<<" "<<x;cout<<"\n";}}}
