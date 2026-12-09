#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using I=int64_t;using U=uint64_t;
#ifndef N
#define N 150
#endif
#ifndef K
#define K 7
#endif
using V=array<I,K>;
struct Rec{I cK,c1;uint32_t id;uint8_t rank;};
vector<Rec> a;array<V,N+1> col;array<array<U,N+1>,N+2> dp{};
I choose(int a,int b){if(b<0||b>a)return 0;__int128 v=1;for(int j=1;j<=b;++j){v=v*(a-j+1)/j;assert(v<=INT64_MAX);}return (I)v;}
void setup(){for(int r=K+1;r<=N;++r){I rank=0;for(int i=1;i<=K;++i){col[r][i-1]=((K-i)%2?-1:1)*choose(r,i)*choose(r-i-1,K-i);rank+=i*col[r][i-1];}assert(rank==r);}
 dp[N+1].fill(1);for(int r=N;r>=K+1;--r)for(int b=0;b<=N;++b)dp[r][b]=dp[r+1][b]+(b>=r?dp[r][b-r]:0);
}
void gen(int i,int rank,I x,I y){assert(a.size()<UINT32_MAX);a.push_back({x,y,(uint32_t)a.size(),(uint8_t)rank});for(int j=i;j<=N-rank;++j)gen(j,rank+j,x+col[j][K-1],y+col[j][0]);}
struct Dec{V v{};vector<int> rs;int r=0;};
Dec decode(U id){Dec d;int i=K+1,b=N;while(id){--id;bool found=false;for(int j=i;j<=b;++j){U size=dp[j][b-j];if(id>=size){id-=size;continue;}d.rs.push_back(j);d.r+=j;for(int k=0;k<K;++k)d.v[k]+=col[j][k];b-=j;i=j;found=true;break;}assert(found);}return d;}
void print(const Dec& d,const V&p){for(int j:d.rs)cout<<j<<' ';for(int i=0;i<K;++i)if(p[i])cout<<p[i]<<'*'<<(i+1)<<' ';cout<<'\n';}
int main(){setup();a.reserve(dp[K+1][N]);gen(K+1,0,0,0);assert(a.size()==dp[K+1][N]);cout<<"residuals "<<a.size()<<endl;sort(a.begin(),a.end(),[](auto&x,auto&y){return x.cK<y.cK;});cout<<"sorted"<<endl;U window=0,passed=0,collisions=0;I best=N+1;U nbest=0;size_t l=0;
 for(size_t j=0;j<a.size();++j){const auto& y=a[j];while(l<j&&y.cK-a[l].cK>N/K)++l;for(size_t i=l;i<j;++i){const auto&x=a[i];++window;I zk=y.cK-x.cK,z1=y.c1-x.c1;I rx=x.rank+K*zk+max<I>(0,z1),ry=y.rank+max<I>(0,-z1);if(rx>N||ry>N)continue;++passed;auto X=decode(x.id),Y=decode(y.id);assert(X.r==x.rank&&Y.r==y.rank&&X.v[K-1]==x.cK&&Y.v[K-1]==y.cK&&X.v[0]==x.c1&&Y.v[0]==y.c1);V p{},q{};I rX=X.r,rY=Y.r;for(int k=0;k<K;++k){I z=Y.v[k]-X.v[k];p[k]=max<I>(0,z);q[k]=max<I>(0,-z);rX+=(k+1)*p[k];rY+=(k+1)*q[k];}assert(rX==rY);if(rX>N)continue;++collisions;if(rX<best){best=rX;nbest=0;}if(rX==best){++nbest;cout<<"best "<<best<<" pair "<<nbest<<'\n';print(X,p);print(Y,q);}}}
 cout<<"windows "<<window<<" decoded "<<passed<<" minimal completions<=N "<<collisions<<" minimum "<<best<<" number at min "<<nbest<<endl;
}
