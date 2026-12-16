#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <cassert>
#include <cstdlib>
#include <cstdint>
using D=int64_t;using Z=__int128_t;
constexpr D Q=3LL*(1LL<<24);constexpr Z Q3=Z(Q)*Q*Q;
constexpr D SCALE=100000000,CUT=43021394;
struct Form{D w;std::array<D,5> c;};std::vector<Form> F;
struct V{std::array<D,4> z;std::vector<D> f;};
V vertex(std::array<D,4>z){V v{z,{}};for(auto &f:F){D r=f.c[0]*Q;for(int i=0;i<4;i++)r+=f.c[i+1]*z[i];v.f.push_back(r);}return v;}
V midpoint(const V&a,const V&b){V v;for(int i=0;i<4;i++){assert((a.z[i]+b.z[i])%2==0);v.z[i]=(a.z[i]+b.z[i])/2;}v.f.resize(F.size());for(size_t i=0;i<F.size();i++){assert((a.f[i]+b.f[i])%2==0);v.f[i]=(a.f[i]+b.f[i])/2;}return v;}
struct C{Z u,v;};
C coeff(const V&a,const V&b,const V&c){Z u=0,v=0;for(size_t i=0;i<F.size();i++){
 D x=a.f[i],y=b.f[i],z=c.f[i];int n=(x<0)+(y<0)+(z<0);Z p=Z(F[i].w)*x*y*z;
 if(n==0){u+=p;v+=p;}else if(F[i].w<0&&n==1){u+=p;v+=p;}else if(F[i].w>0&&n<=2)u+=p;
 }return {u,v};}
using S=std::array<V,5>;using B=std::array<std::array<std::array<C,5>,5>,5>;
std::array<D,4> center{107595387,438579088,502135147,1074618136};
int64_t nodes=0,prune=0,local=0;int maxdepth=0;
bool inside(const S&s){for(auto&v:s)for(int j=0;j<4;j++)if(std::llabs(v.z[j]*1000000000LL-center[j]*Q)>500000LL*Q)return false;return true;}
bool dfs(const S&s,const B&b,int depth){
 nodes++;maxdepth=std::max(maxdepth,depth);if(nodes%100000==0)std::cerr<<nodes<<" leaves "<<prune<<" local "<<local<<" depth "<<maxdepth<<'\n';
 if(inside(s)){local++;return true;}
 Z u=-(Z(1)<<126),v=u;for(int i=0;i<5;i++)for(int j=i;j<5;j++)for(int k=j;k<5;k++){u=std::max(u,b[i][j][k].u);v=std::max(v,b[i][j][k].v);}
 if(std::min(u,v)*SCALE<=48*Z(CUT)*Q3){prune++;return true;}
 if(depth>=120){std::cerr<<"UNRESOLVED "<<double(u)/double(Q3)/48<<' '<<double(v)/double(Q3)/48<<'\n';for(auto&x:s){for(auto y:x.z)std::cerr<<y<<' ';std::cerr<<'\n';}return false;}
 int a=0,c=1;D best=-1;
 for(int i=0;i<5;i++)for(int j=i+1;j<5;j++){D r=0;for(int k=0;k<4;k++){D t=s[i].z[k]-s[j].z[k];r+=t*t;}if(r>best){best=r;a=i;c=j;}}
 V w=midpoint(s[a],s[c]);
 // polar upper coefficients depend only on triple, so share old triples and new midpoint triples.
 C nc[5][5],nn[5],nnn=coeff(w,w,w);
 for(int i=0;i<5;i++){nn[i]=coeff(w,w,s[i]);for(int j=i;j<5;j++)if(!(i==a&&j==c))nc[i][j]=coeff(w,s[i],s[j]);}
 for(int r:{a,c}){S t=s;t[r]=w;B d=b;
 for(int i=0;i<5;i++)for(int j=i;j<5;j++)for(int k=j;k<5;k++){
  int cnt=(i==r)+(j==r)+(k==r);if(!cnt)continue;
  if(cnt==3)d[i][j][k]=nnn;else if(cnt==2)d[i][j][k]=nn[i==r?(j==r?k:j):i];else {int q[2],p=0;for(int z:{i,j,k})if(z!=r)q[p++]=z;d[i][j][k]=nc[q[0]][q[1]];}
 }
 if(!dfs(t,d,depth+1))return false;
 }
 return true;
}
int main(int argc,char**argv){int n;std::cin>>n;assert(n==869);F.resize(n);for(auto&f:F){std::cin>>f.w;for(auto&x:f.c)std::cin>>x;}
 std::array<std::array<D,2>,3> A{{{0,0},{0,Q/2},{Q/3,Q/3}}},G{{{0,0},{2*Q,0},{0,2*Q}}};
 std::array<int,4> steps{0,0,1,1};do{S s;int a=0,g=0;for(int i=0;i<5;i++){s[i]=vertex({A[a][0],A[a][1],G[g][0],G[g][1]});if(i<4){if(steps[i])g++;else a++;}}
 B b{};for(int i=0;i<5;i++)for(int j=i;j<5;j++)for(int k=j;k<5;k++)b[i][j][k]=coeff(s[i],s[j],s[k]);
 if(!dfs(s,b,0))return 1;std::cerr<<"root done nodes "<<nodes<<'\n';
 }while(std::next_permutation(steps.begin(),steps.end()));
 std::cout<<"PASS "<<nodes<<" pruned "<<prune<<" local "<<local<<" depth "<<maxdepth<<'\n';
}
