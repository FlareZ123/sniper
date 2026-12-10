// Exact all-weight rank-five binary omitted-rank-three census.
// Build: g++ -O3 -std=c++17 flat3binary27.cpp -o check && ./check
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
using Mask=uint32_t;
using ll=long long;
struct Space { Mask mask; int dim; ll mu; vector<int> pts; };
vector<Space> spaces;
constexpr int R=5,H=(1<<R)-1;
ll ipow(ll x,int k){ll v=1;while(k--)v*=x;return v;}
ll fact(int n){ll z=1;for(int i=2;i<=n;++i)z*=i;return z;}
Mask spanAdd(Mask s,int v){Mask t=s;for(int i=0;i<=H;i++)if(s>>i&1U)t|=1U<<(i^v);return t;}
void buildSpaces(){set<Mask> layer{1};for(int d=0;d<=R;d++){set<Mask> next;for(Mask m:layer){Space s{m,d,((R-d)%2?-1:1)*ipow(2,(R-d)*(R-d-1)/2),{}};for(int j=1;j<=H;j++)if(m>>j&1U)s.pts.push_back(j);spaces.push_back(s);for(int j=1;j<=H;j++)if(!(m>>j&1U))next.insert(spanAdd(m,j));}layer=move(next);}assert(spaces.size()==374);}
ll bases(Mask holes){ll a=0;for(auto&s:spaces){int n=__builtin_popcount(s.mask&~holes&~1U);a+=s.mu*ipow(n,R);}assert(a>=0&&a%fact(R)==0);return a/fact(R);}
ll best=0; Mask bestholes=0; int besty=0,bestz=0;ll nholes=0,nconfigs=0,neq=0; ll candidate;
void inspect(Mask holes,int e){
  ll b=0;array<ll,H+1> by{};array<array<ll,H+1>,H+1> byz{};
  for(const auto&s:spaces){int n=__builtin_popcount(s.mask&~holes&~1U);ll p=s.mu*ipow(n,R);b+=p;if(e){ll a=s.mu*ipow(n,R-1);for(int y:s.pts)if(!(holes>>y&1U))by[y]+=a;}if(e==2){ll a=s.mu*ipow(n,R-2);for(int y:s.pts)if(!(holes>>y&1U))for(int z:s.pts)if(z>y&&!(holes>>z&1U))byz[y][z]+=a;}}
  assert(b>=0&&b%fact(R)==0);b/=fact(R);for(int y=1;y<=H;y++){assert(by[y]>=0&&by[y]%fact(R-1)==0);by[y]/=fact(R-1);for(int z=y+1;z<=H;z++){assert(byz[y][z]>=0&&byz[y][z]%fact(R-2)==0);byz[y][z]/=fact(R-2);}}
  ++nholes;auto check=[&](ll value,int y,int z){++nconfigs;if(value>best){best=value;bestholes=holes;besty=y;bestz=z;}if(value==candidate)++neq;};
  if(e==0)check(b,0,0);
  else for(int y=1;y<=H;y++)if(!(holes>>y&1U)){if(e==1)check(b+by[y],y,0);else{check(b+2*by[y],y,y);for(int z=y+1;z<=H;z++)if(!(holes>>z&1U))check(b+by[y]+by[z]+byz[y][z],y,z);}}
}
void gen(const vector<int>&rest,int pos,int left,Mask m,int e){if(left==0){inspect(m,e);return;}for(int i=pos;i+left<=(int)rest.size();i++)gen(rest,i+1,left-1,m|(1U<<rest[i]),e);}
int main(){buildSpaces();candidate=bases(0xfeU);cout<<"candidate="<<candidate<<"\n";assert(candidate==21504);for(int e=0;e<=2;e++){int t=7+e;best=nholes=nconfigs=neq=0;for(int k=1;k<=R;k++)if((1<<k)-1>=t&&k<=t){Mask m=0;for(int j=0;j<k;j++)m|=1U<<(1<<j);vector<int> rest;for(int x=1;x<(1<<k);x++)if(!(m>>x&1U))rest.push_back(x);gen(rest,0,t-k,m,e);}cout<<"e="<<e<<" normalized holes="<<nholes<<" weighted configs="<<nconfigs<<" max="<<best<<" equal="<<neq<<" witness holes="<<bestholes<<" repeats="<<besty<<","<<bestz<<"\n";assert(best<=candidate);assert(e==0?neq==1:neq==0);}}
