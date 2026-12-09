// Independent subset-rank histogram generator for balanced subdivision witnesses.
// Input: n p, p edge pairs, k, then k long-edge masks.
// Output: each mask followed by nonzero (cycle rank, selected short, selected long, count).
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <array>
using namespace std;
int root(array<int,32>&d,int a){while(d[a]!=a){a=d[a]=d[d[a]];}return a;}
int main(){int n,p,k;cin>>n>>p;assert(0<n&&n<=32&&0<p&&p<=24);vector<pair<int,int>> E(p);for(auto &[a,b]:E){cin>>a>>b;assert(0<=a&&a<n&&0<=b&&b<n&&a!=b);}cin>>k;vector<unsigned> masks(k);for(auto&a:masks)cin>>a;
 unsigned total=1u<<p;vector<unsigned char> rank(total),size(total);array<int,32> d;
 for(unsigned s=0;s<total;s++){for(int i=0;i<n;i++)d[i]=i;int c=n,h=0;for(unsigned t=s;t;t&=t-1){int i=__builtin_ctz(t);auto[a,b]=E[i];a=root(d,a);b=root(d,b);if(a!=b){d[a]=b;c--;}h++;}rank[s]=h-n+c;size[s]=h;}
 for(auto L:masks){assert(L<total);int B=p-n+1;vector<unsigned>hist((B+1)*(p+1)*(p+1));for(unsigned s=0;s<total;s++){int a=__builtin_popcount(s&L),b=size[s]-a;hist[(rank[s]*(p+1)+b)*(p+1)+a]++;}cout<<"MASK "<<L<<'\n';for(int r=0;r<=B;r++)for(int b=0;b<=p;b++)for(int a=0;a<=p;a++){auto c=hist[(r*(p+1)+b)*(p+1)+a];if(c)cout<<r<<' '<<b<<' '<<a<<' '<<c<<'\n';}}
}
