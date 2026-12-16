#include <bits/stdc++.h>
using namespace std;using U=uint64_t;constexpr int q=17,N=18,INF=17;
int m(int x){int a=x%q;return a<0?a+q:a;}
int inv(int x){for(int y=1;y<q;y++)if(m(x*y)==1)return y;abort();}
vector<array<int,N>> pg;
int trmask(int s,const array<int,N>&p){int t=0;for(int a=0;a<N;a++)if(s>>a&1)t|=1<<p[a];return t;}
U trcode(U s,const array<int,N>&p){U t=0;for(int a=0;a<N;a++)t|=((s>>(3*a))&7)<<(3*p[a]);return t;}
int main(){for(int a=0;a<q;a++)for(int b=0;b<q;b++)for(int c=0;c<q;c++)for(int d=0;d<q;d++)if(m(a*d-b*c)&&(a?a:b?b:c?c:d)==1){array<int,N>P;for(int x=0;x<N;x++){int u=x==INF?a:m(a*x+b),v=x==INF?c:m(c*x+d);P[x]=v?m(u*inv(v)):INF;}pg.push_back(P);}assert(pg.size()==4896);for(int k=4;k<=6;k++){vector<char> seen(1<<N);set<U> result;int support=0,assign=0;for(int s=0;s<(1<<N);s++)if(__builtin_popcount((unsigned)s)==k&&(s>>INF&1)&&!seen[s]){support++;vector<int> E;for(int a=0;a<N;a++)if(s>>a&1)E.push_back(a);vector<array<int,N>> stab;for(auto&p:pg){int t=trmask(s,p);seen[t]=1;if(t==s)stab.push_back(p);}function<void(int,int,U)> rec=[&](int i,int rem,U code){if(i==k){if(rem)return;for(auto&p:stab)if(trcode(code,p)<code)return;assign++;U best=~0ull;for(auto&p:pg){U c=trcode(code,p);if(c>>(3*INF)&7)best=min(best,c);}result.insert(best);return;}for(int x=1;x<=3;x++)if(rem>=x)rec(i+1,rem-x,code|(U(x)<<(3*E[i])));};rec(0,12,0);}assert((int)result.size()==assign);cerr<<"c "<<k<<" support orbits "<<support<<" mult orbits "<<assign<<'\n';for(U c:result){cout<<k<<' ';for(int a=0;a<N;a++)cout<<((c>>(3*a))&7);cout<<'\n';}}}
