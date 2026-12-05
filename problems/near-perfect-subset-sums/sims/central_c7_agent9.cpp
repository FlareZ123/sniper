#include <array>
#include <set>
#include <algorithm>
#include <cassert>
#include <iostream>
#include <cstdint>
using namespace std;
constexpr int M=64,R=32,H=7,P1=1009,P2=1000000009,W1=935,W2=959167179;
using N=array<int,H>;using P=array<int,R+1>;
int pwr(int a,int e,int p){long long s=1;while(e--)s=s*a%p;return s;}
template<int p> void mul(P&f,int u,int d){for(int k=d;k>=1;k--)f[k]=(f[k]+1LL*u*f[k-1])%p;}
N canon(N n){N best=n;for(int a=1;a<7;a++)for(int b=0;b<7;b++){N x{};for(int j=0;j<7;j++)x[(a*j+b)%7]=n[j];best=min(best,x);}return best;}
bool exact(const N&n){array<array<uint64_t,H>,R+1>d{};d[0][0]=1;int k=0;for(int x=0;x<H;x++)for(int j=0;j<n[x];j++){++k;for(int s=min(k,R);s>=1;s--)for(int y=0;y<H;y++)d[s][(y+x)%H]+=d[s-1][y];}assert(k==M);for(int y=1;y<H;y++)if(d[R][y]!=d[R][0])return false;return true;}
long long total=0,s1=0,s2=0,ok=0;set<N>res;N n{};
void rec(int x,int remain,int lo,int hi,P f,P g,int deg){if(x==7){assert(remain==0);total++;if(f[R])return;s1++;if(g[R])return;s2++;if(!exact(n))return;ok++;res.insert(canon(n));return;}int a=max(lo,remain-(6-x)*hi),b=min(hi,remain-(6-x)*lo);int u=pwr(W1,x,P1),v=pwr(W2,x,P2);for(int j=0;j<a;j++){mul<P1>(f,u,min(R,deg+j+1));mul<P2>(g,v,min(R,deg+j+1));}for(int j=a;j<=b;j++){n[x]=j;rec(x+1,remain-j,lo,hi,f,g,deg+j);if(j<b){mul<P1>(f,u,min(R,deg+j+1));mul<P2>(g,v,min(R,deg+j+1));}}}
int main(){for(auto [p,w]:{pair<int,int>{P1,W1},pair<int,int>{P2,W2}}){int s=0;for(int j=0;j<7;j++)s=(s+pwr(w,j,p))%p;assert(pwr(w,7,p)==1&&s==0);}for(int lo=0;lo<=9;lo++)for(int hi=max(10,lo+1);hi<=M;hi++){if(lo+hi+5*lo>M||lo+hi+5*hi<M)continue;n[0]=lo;n[1]=hi;P f{},g{};f[0]=g[0]=1;int d=0;for(int i=0;i<2;i++)for(int j=0;j<n[i];j++){d++;mul<P1>(f,pwr(W1,i,P1),min(R,d));mul<P2>(g,pwr(W2,i,P2),min(R,d));}rec(2,M-d,lo,hi,f,g,d);}cerr<<"TOTAL "<<total<<" mod1 "<<s1<<" mod2 "<<s2<<" exact "<<ok<<" orbits "<<res.size()<<"\n";assert(total==4179600&&s1==4041&&s2==2&&ok==2&&res.size()==2);assert(res.count(N{8,8,9,8,9,9,13})&&res.count(N{9,9,9,9,9,9,10}));for(auto n:res){for(int j=0;j<H;j++)cout<<n[j]<<(j==6?'\n':' ');}}
