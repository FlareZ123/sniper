#include <array>
#include <vector>
#include <iostream>
#include <cassert>
#include <cstdint>
#include <algorithm>
#include <set>
using namespace std;
constexpr int R=23;
using P=array<int,R+1>;using V=vector<int>;
int powm(int a,int b,int m){int r=1;while(b){if(b&1)r=(int64_t)r*a%m;a=(int64_t)a*a%m;b>>=1;}return r;}
P mul(const P&a,const P&b,int m){P c{};for(int i=0;i<=R;++i)if(a[i])for(int j=0;j<=R-i;++j)if(b[j])c[i+j]=(c[i+j]+(int64_t)a[i]*b[j])%m;return c;}
P fac(int n,int w,int m){P a{};a[0]=1;for(int j=0;j<n;++j)for(int k=min(j+1,R);k>0;--k)a[k]=(a[k]+(int64_t)w*a[k-1])%m;return a;}
P pol(const V& n,int m,int w){P p{1};for(int i=0;i<(int)n.size();++i)p=mul(p,fac(n[i],powm(w,i,m),m),m);return p;}
bool exact(const V& a){int d=a.size();vector<vector<uint64_t>> f(R+1,vector<uint64_t>(d));f[0][0]=1;int seen=0;for(int x=0;x<d;++x)for(int j=0;j<a[x];++j){++seen;for(int k=min(seen,R);k>=1;--k)for(int s=0;s<d;++s)f[k][s]+=f[k-1][(s+d-x)%d];}for(int s=1;s<d;++s)if(f[R][s]!=f[R][0])return false;return true;}
struct Entry{P p;array<int,3> a;};
vector<Entry> group(int tot,int i,int m,int w){vector<Entry> out;for(int a=0;a<=tot;++a)for(int b=0;b<=tot-a;++b){int c=tot-a-b;P p=mul(mul(fac(a,powm(w,i,m),m),fac(b,powm(w,i+3,m),m),m),fac(c,powm(w,i+6,m),m),m);out.push_back({p,{a,b,c}});}return out;}
void unsigned_census(){assert(powm(2,9,73)==1&&powm(2,3,73)!=1);assert(powm(16,9,109)==1&&powm(16,3,109)!=1);assert(powm(40,9,163)==1&&powm(40,3,163)!=1);auto A=group(16,0,73,2),B=group(15,1,73,2),C=group(15,2,73,2);int64_t tested=0,p1=0,p2=0,p3=0,passed=0;for(auto&a:A)for(auto&b:B){P ab=mul(a.p,b.p,73);for(auto&c:C){++tested;uint64_t t=0;for(int k=0;k<=R;++k)t+=(uint64_t)ab[k]*c.p[R-k];if(t%73)continue;++p1;V n(9);for(int i=0;i<3;++i){n[3*i]=a.a[i];n[3*i+1]=b.a[i];n[3*i+2]=c.a[i];}if(pol(n,109,16)[R])continue;++p2;if(pol(n,163,40)[R])continue;++p3;if(exact(n)){++passed; V expected(9,5);expected[0]=6; V t=n;sort(t.begin(),t.end());sort(expected.begin(),expected.end());assert(t==expected);assert(n[0]==6||n[3]==6||n[6]==6);}}}cerr<<tested<<' '<<p1<<' '<<p2<<' '<<p3<<' '<<passed<<'\n';assert(tested==2829888&&p1==39015&&p2==387&&p3==9&&passed==3);}
P sfac(int n,int b,int w,int m){return mul(fac(n-b,w,m),fac(b,m-w,m),m);}
P spol(const V& b,int m,int w){P p{1};for(int i=0;i<9;++i)p=mul(p,sfac(i==0?6:5,b[i],powm(w,i,m),m),m);return p;}
vector<Entry> sgroup(int tot,int i,int m,int w){vector<Entry> out;for(int a=0;a<=(i==0?6:5);++a)for(int b=0;b<=5;++b){int c=tot-a-b;if(c<0||c>5)continue;P p=mul(mul(sfac(i==0?6:5,a,powm(w,i,m),m),sfac(5,b,powm(w,i+3,m),m),m),sfac(5,c,powm(w,i+6,m),m),m);out.push_back({p,{a,b,c}});}return out;}
int main(){unsigned_census();assert(powm(2,9,73)==1&&powm(2,3,73)!=1);assert(powm(16,9,109)==1&&powm(16,3,109)!=1);assert(powm(40,9,163)==1&&powm(40,3,163)!=1);int64_t tested=0,p1=0,p2=0,p3=0,passed=0;set<V> orbit;for(int j=0;j<=7;++j){auto A=sgroup(15-2*j,0,73,2),B=sgroup(j,1,73,2),C=sgroup(j,2,73,2);for(auto&a:A)for(auto&b:B){P ab=mul(a.p,b.p,73);for(auto&c:C){++tested;uint64_t t=0;for(int k=0;k<=R;++k)t+=(uint64_t)ab[k]*c.p[R-k];if(t%73)continue;++p1;V n(9);for(int i=0;i<3;++i){n[3*i]=a.a[i];n[3*i+1]=b.a[i];n[3*i+2]=c.a[i];}if(spol(n,109,16)[R])continue;++p2;if(spol(n,163,40)[R])continue;++p3;V l(18);for(int x=0;x<9;++x){l[x+9*(x%2)]=(x==0?6:5)-n[x];l[x+9*(1-x%2)]=n[x];}if(exact(l)){++passed;V best=n;for(int u:{1,2,4,5,7,8}){V b(9);for(int x=0;x<9;++x)b[(u*x)%9]=n[x];best=min(best,b);}orbit.insert(best);}}}}cerr<<tested<<' '<<p1<<' '<<p2<<' '<<p3<<' '<<passed<<' '<<orbit.size()<<'\n';assert(tested==27972&&p1==668&&p2==278&&p3==276&&passed==276&&orbit.size()==90);for(auto&a:orbit){for(auto x:a)cout<<x<<' ';cout<<'\n';}}
