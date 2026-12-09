#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using I=int64_t; using V=array<I,6>;
struct Type {char name; int r; V c;};
#include "ade48cols.h"
constexpr int N=82, mod=1411;
constexpr uint64_t MASK=(1ULL<<40)-1;
constexpr array<int,6> pr={1,2,3,4,4,5};
struct Rec{uint64_t key; I last; uint32_t id; uint8_t rank;};
vector<Rec> a;
vector<array<uint64_t,N+1>> dp;
uint64_t key(I x){assert(x>=0);uint64_t q=x/mod;assert(q+N<=MASK);return (uint64_t(x%mod)<<40)|q;}
void gen(int i,int rank,I x,I y){
 a.push_back({key(x),y,(uint32_t)a.size(),(uint8_t)rank});
 for(int j=i;j<(int)types.size();++j){const auto &t=types[j];if(rank+t.r>N)break;gen(j,rank+t.r,x+t.c[0],y+t.c[5]);}
}
struct Dec {V c{}; vector<int> ts; int r=0;};
Dec decode(uint64_t id){Dec d;int i=0,b=N;while(id){--id;bool ok=false;for(int j=i;j<(int)types.size()&&types[j].r<=b;++j){int k=b-types[j].r;auto z=dp[j][k];if(id>=z){id-=z;continue;}d.ts.push_back(j);d.r+=types[j].r;for(int l=0;l<6;++l)d.c[l]+=types[j].c[l];i=j;b=k;ok=true;break;}assert(ok);}return d;}
void print(const Dec &d,const V &p){for(int j:d.ts)cout<<types[j].name<<types[j].r<<' ';const char *names[]={"A1","A2","A3","A4","D4","A5"};for(int j=0;j<6;++j)if(p[j]>0)cout<<p[j]<<'*'<<names[j]<<' ';cout<<'\n';}
int main(){assert(types.size()<256);for(size_t i=0;i<types.size();++i){auto t=types[i];assert(i==0||types[i-1].r<=t.r);assert(t.c[0]>=0);const int m[]={1,1409,2,1410,212,395};I sum=0;for(int k=0;k<6;++k){assert(D[k]==mod);assert((t.c[k]-I(m[k])*t.c[0])%mod==0);sum+=pr[k]*t.c[k];}assert(sum==mod*t.r);}
 dp.resize(types.size()+1);dp.back().fill(1);for(int i=int(types.size())-1;i>=0;--i)for(int b=0;b<=N;++b){int r=types[i].r;dp[i][b]=dp[i+1][b]+(b>=r?dp[i][b-r]:0);}
 a.reserve(dp[0][N]);gen(0,0,0,0);assert(a.size()==dp[0][N]);cout<<"residuals "<<a.size()<<" through81 "<<dp[0][81]<<endl;
 sort(a.begin(),a.end(),[](const Rec&x,const Rec&y){return x.key<y.key;});cout<<"sorted"<<endl;
 uint64_t win=0,pass=0,valid81=0,valid82=0,high81=0;size_t l=0;
 for(size_t j=0;j<a.size();++j){const auto &y=a[j];while(l<j&&y.key-a[l].key>N)++l;for(size_t i=l;i<j;++i){const auto &x=a[i];if((x.key>>40)!=(y.key>>40))continue;++win;I z0=I(y.key&MASK)-I(x.key&MASK),diff=y.last-x.last;assert(diff%mod==0);I z5=diff/mod;I rx=x.rank+z0+5*max<I>(0,z5),ry=y.rank+5*max<I>(0,-z5);if(rx>N||ry>N)continue;++pass;auto X=decode(x.id),Y=decode(y.id);assert(X.r==x.rank&&Y.r==y.rank&&key(X.c[0])==x.key&&key(Y.c[0])==y.key&&X.c[5]==x.last&&Y.c[5]==y.last);V p{},q{};I rX=X.r,rY=Y.r;for(int k=0;k<6;++k){I delta=Y.c[k]-X.c[k];assert(delta%mod==0);I z=delta/mod;p[k]=max<I>(z,0);q[k]=max<I>(-z,0);rX+=pr[k]*p[k];rY+=pr[k]*q[k];}assert(rX==rY);if(rX>N)continue;assert(rX>0);if(rX<=81){++valid81;if(any_of(X.ts.begin(),X.ts.end(),[](int j){return types[j].r>=19;})||any_of(Y.ts.begin(),Y.ts.end(),[](int j){return types[j].r>=19;}))++high81;}else ++valid82;cout<<"collision "<<rX<<'\n';print(X,p);print(Y,q);}}
 cout<<"windows "<<win<<" initial pass "<<pass<<" valid<=81 "<<valid81<<" high<=81 "<<high81<<" valid82 "<<valid82<<endl;
}
