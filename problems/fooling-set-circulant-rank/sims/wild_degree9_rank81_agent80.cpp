// Exact finite certificates for Q(zeta_27 + zeta_27^{-1}), order 81.
// C++17, no dependencies. All modular computations have one-sided
// determinant certificates or exact rank bounds explained in the proof.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
using Vec=vector<int>;
constexpr int N=27, P=109, R=16;
constexpr uint64_t Q=100000279, rootQ=51683984;
int inv[P],z[N];uint64_t w[N];
using Row=array<int,R>;
struct Basis {array<Row,R>b{};array<bool,R>used{};int rank=0;};
Basis add(Basis a,Row v,int cols){
 for(int k=0;k<cols;++k){if(!v[k])continue;
  if(a.used[k]){int t=v[k];for(int j=k;j<cols;++j)v[j]=(v[j]-t*a.b[k][j]%P+P)%P;}
  else{int s=inv[v[k]];for(int j=k;j<cols;++j)v[j]=v[j]*s%P;a.b[k]=v;a.used[k]=true;++a.rank;return a;}}
 return a;
}
int rankQ(const Vec&S,const Vec&Z,int u){
 uint64_t A[R][R];int m=Z.size(),n=S.size(),r=0;assert(m<=R&&n<=R);
 for(int i=0;i<m;++i)for(int j=0;j<n;++j)A[i][j]=w[Z[i]*S[j]*u%N];
 for(int j=0;j<n&&r<m;++j){int k=r;while(k<m&&!A[k][j])++k;if(k==m)continue;
  for(int l=j;l<n;++l)swap(A[k][l],A[r][l]);
  for(int i=r+1;i<m;++i){uint64_t a=A[i][j],b=A[r][j];if(!a)continue;for(int l=j+1;l<n;++l)A[i][l]=(Q+A[i][l]*b%Q-a*A[r][l]%Q)%Q;A[i][j]=0;}++r;}
 return r;
}
map<pair<Vec,Vec>,int> cache;
Vec canonical(const Vec&A){Vec best=A;sort(best.begin(),best.end());for(int u=1;u<N;++u)if(u%3){Vec b;for(int x:A)b.push_back(x*u%N);sort(b.begin(),b.end());best=min(best,b);}return best;}
// All k-minor coefficient bounds <= k!, k<=11. Q>11!, so maximum
// rank over the 18 primitive roots is exactly characteristic-zero rank.
int exactRank(const Vec&S,const Vec&Z){assert(S.size()<=11);auto key=make_pair(canonical(S),canonical(Z));auto it=cache.find(key);if(it!=cache.end())return it->second;int r=0;for(int u=1;u<N;++u)if(u%3)r=max(r,rankQ(key.first,key.second,u));return cache[key]=r;}
Row row(const Vec&S,int t,int rhs=0){Row a{};for(int k=0;k<(int)S.size();++k)a[k]=z[t*S[k]%N];a[S.size()]=rhs;return a;}
int cosine(int j){j=(j%9+9)%9;return (z[3*j]+z[(N-3*j)%N])*inv[2]%P;}
Vec units,reps,unitreps;
long long testedPrimitive=0;
void primitiveDFS(const Vec&S,Vec&Z,int k,bool same){if(k==5){++testedPrimitive;Basis a;for(int t:Z)a=add(a,row(S,t),4);if(!same&&a.rank<4){assert(rankQ(S,Z,1)==4);}return;}for(int t=0;t<N;++t)if(t%9==k||t%9==9-k){Z.push_back(t);primitiveDFS(S,Z,k+1,same);Z.pop_back();}}
void primitive(){for(int i:units)for(int j:units)if(i<j){Vec S={i,j,N-i,N-j},Z;bool same=i%9==j%9||(i+j)%9==0;primitiveDFS(S,Z,1,same);}assert(testedPrimitive==46656);cout<<"primitive two-pair supports: "<<testedPrimitive<<" systems, distinct mod-9 pairs excluded\n";}
long long localSupports=0,localLeaves=0;
void localDFS(const Vec&S,Vec&Z,int k,Basis a){int r=S.size();if(a.rank==r)return;if(k==(int)reps.size()){++localLeaves;int b=exactRank(S,Z);Z.push_back(0);assert(exactRank(S,Z)==b);Z.pop_back();return;}for(int t:{reps[k],N-reps[k]}){Z.push_back(t);localDFS(S,Z,k+1,add(a,row(S,t),r));Z.pop_back();}}
void local(){for(int i:units)for(int j:units)for(int k:units)if(i<j&&j<k){for(int m=0;m<16;++m)if(__builtin_popcount((unsigned)m)<=2)for(int b=0;b<2;++b){Vec S={i,j,k,N-i,N-j,N-k};for(int l=0;l<4;++l)if(m>>l&1){S.push_back(3*(l+1));S.push_back(N-3*(l+1));}if(b)S.push_back(0);array<bool,N> cover{};for(int a:S)for(int c:S)cover[(a+c)%N]=true;if(count(cover.begin(),cover.end(),true)!=N)continue;++localSupports;sort(S.begin(),S.end());Vec Z;localDFS(S,Z,0,Basis{});}}assert(localSupports==765&&localLeaves==22824);cout<<"three-pair local obstruction: "<<localSupports<<" supports, "<<localLeaves<<" residual systems\n";}
long long foldSupports=0,foldLeaves=0;
void foldDFS(const Vec&S,Vec&Z,int k,Basis a){int r=S.size();if(a.rank==r+1)return;if(k==(int)unitreps.size()){++foldLeaves;assert(a.used[r]);assert(exactRank(S,Z)<a.rank);return;}for(int t:{unitreps[k],N-unitreps[k]}){Z.push_back(t);foldDFS(S,Z,k+1,add(a,row(S,t),r+1));Z.pop_back();}}
void fold(){for(int mask=0;mask<(1<<13);++mask)for(int b=0;b<2;++b){int r=2*__builtin_popcount((unsigned)mask)+b;if(r<6||r>11)continue;Vec S;array<bool,9> proj{};if(b){S.push_back(0);proj[0]=true;}for(int i=1;i<=13;++i)if(mask>>(i-1)&1){S.push_back(i);S.push_back(N-i);proj[i%9]=proj[(N-i)%9]=true;}int prim=0;for(int i=1;i<9;++i)if(i%3&&proj[i])++prim;
 // A six-value interpolation obstruction on order 9: checked below.
 if(!(prim==6||(prim>=4&&proj[3]&&proj[6])))continue;
 ++foldSupports;sort(S.begin(),S.end());for(int j:{1,2,4})for(int s:{3,6})for(int side:{1,2}){Vec Z={0,9,18};Basis a;int y[3]={(P-cosine(j*(s-1)))%P,inv[2],(P-cosine(2*j))%P};for(int k=0;k<3;++k)a=add(a,row(S,Z[k],y[k]),r+1);for(int i=side;i<9;i+=3){Z.push_back(3*i);a=add(a,row(S,3*i),r+1);}foldDFS(S,Z,0,a);}}
 assert(foldSupports==3564&&foldLeaves==174960);cout<<"two-pair fold obstruction: "<<foldSupports<<" supports, "<<foldLeaves<<" residual systems\n";}
void localFold(){long long total=0;for(int mask=0;mask<16;++mask)for(int b=0;b<2;++b){Vec S;if(b)S.push_back(0);for(int i=1;i<=4;++i)if(mask>>(i-1)&1){S.push_back(3*i);S.push_back(N-3*i);}int prim=0;bool low=false;for(int t:S){if(t%9)++prim;else if(t)low=true;}if(prim==6||(prim>=4&&low))continue;int r=S.size();for(int j:{1,2,4})for(int s:{3,6})for(int side:{1,2}){Vec Z={0,3,6};Basis a;int y[3]={(P-cosine(j*(s-1)))%P,inv[2],(P-cosine(2*j))%P};for(int k=0;k<3;++k)a=add(a,row(S,Z[k],y[k]),r+1);for(int i=side;i<9;i+=3){Z.push_back(i);a=add(a,row(S,i),r+1);}assert(a.used[r]);assert(exactRank(S,Z)<a.rank);++total;}}cout<<"order-9 preliminary fold obstruction: "<<total<<" systems\n";}
int main(){for(uint64_t d=2;d*d<=Q;++d)assert(Q%d);for(int x=2;x*x<=P;++x)assert(P%x);for(int i=1;i<P;++i)for(int j=1;j<P;++j)if(i*j%P==1){inv[i]=j;break;}z[0]=w[0]=1;for(int i=1;i<N;++i){z[i]=z[i-1]*3%P;w[i]=w[i-1]*rootQ%Q;}assert(z[26]*3%P==1&&z[9]!=1&&w[26]*rootQ%Q==1&&w[9]!=1);for(int i=1;i<=13;++i){reps.push_back(i);if(i%3){units.push_back(i);unitreps.push_back(i);}}primitive();localFold();local();fold();cout<<"PASS exact order-81 rank lower bound\n";}
