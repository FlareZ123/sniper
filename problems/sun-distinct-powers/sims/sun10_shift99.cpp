#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <unordered_set>
#include <vector>
using namespace std;
using U=uint64_t;
constexpr int K=8, D=65536;
struct Pt {int x,y;};
constexpr Pt off[]={{1,0},{-1,0},{0,1},{0,-1},{1,-1},{-1,1},{2,-1},{-2,1}};
struct Rat {int a,b,w;};
constexpr Rat rat[]={{2,1,2},{1,2,2},{3,2,2},{2,3,2},{3,1,1},{1,3,1},{4,3,1},{3,4,1}};
vector<int> divs[D+1];
int F[K+1][D+1],base[K+1],add[D+1];
vector<int> touched;
U pack(Pt *p,int k){int x=100,y=100;for(int i=0;i<k;i++){x=min(x,p[i].x);y=min(y,p[i].y);}int z[K];for(int i=0;i<k;i++){int a=p[i].x-x,b=p[i].y-y;assert(a>=0&&a<16&&b>=0&&b<8);z[i]=a*8+b;}sort(z,z+k);U r=0;for(int i=0;i<k;i++)r=r*128+z[i];return r;}
void unpack(U z,Pt*p,int k){for(int i=k-1;i>=0;i--){p[i]={(int)((z&127)/8),(int)(z&7)};z>>=7;}}
int value(Pt p){int z=1;for(int i=0;i<p.x;i++)z*=2;for(int i=0;i<p.y;i++)z*=3;return z;}
void evaluate(Pt*p,int k){int v[K],h=0;for(int i=0;i<k;i++){v[i]=value(p[i]);assert(v[i]<=1<<(2*(k-1)));}for(int i=0;i<k;i++)for(int j=0;j<i;j++)for(Rat r:rat){int d=abs(r.a*v[i]-r.b*v[j]);assert(d<=D);if(!d)h+=r.w;else for(int m:divs[d]){if(!add[m])touched.push_back(m);add[m]+=r.w;}}
 base[k]=max(base[k],h);for(int m:touched){F[k][m]=max(F[k][m],h+add[m]);add[m]=0;}touched.clear();}
int main(){for(int m=101;m<=D;m++)if(gcd(m,2310)==1)for(int d=m;d<=D;d+=m)divs[d].push_back(m);unordered_set<U> S{0};for(int k=1;k<=K;k++){unordered_set<U>T;for(U z:S){Pt p[K];unpack(z,p,k);evaluate(p,k);if(k==K)continue;for(int i=0;i<k;i++)for(Pt d:off){Pt q{p[i].x+d.x,p[i].y+d.y};bool ok=true;for(int j=0;j<k;j++)if(p[j].x==q.x&&p[j].y==q.y)ok=false;if(ok){p[k]=q;T.insert(pack(p,k+1));}}}cout<<"k="<<k<<" shapes="<<S.size()<<" base="<<base[k]<<endl;S.swap(T);}
 int maxall=0,bad=0;for(int m=101;m<=D+1;m++){if(m<=D&&gcd(m,2310)!=1)continue;int dp[K+1]={};for(int k=1;k<=K;k++)for(int j=1;j<=k;j++)dp[k]=max(dp[k],dp[k-j]+max(base[j],m<=D?F[j][m]:0));maxall=max(maxall,dp[K]);if(dp[K]>=28){assert(m==101);bad++;cout<<"prime exception m="<<m<<" H="<<dp[K]<<endl;}}cout<<"maxH="<<maxall<<" bad_bounds="<<bad<<endl;assert(bad==1);return 0;}
