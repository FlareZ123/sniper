// Exact lower-bound certificates for Q(zeta_27 + zeta_27^{-1}), order 243.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
using Vec=vector<int>;
constexpr int N=27, R=18;
constexpr uint64_t P=100000279;
constexpr uint64_t Q=100000279, rootQ=51683984;
constexpr uint64_t Q2=1000000297, rootQ2=908002182;
uint64_t z[N];uint64_t w[N],w2[N];
using Row=array<uint64_t,R>;
struct Basis {array<Row,R>b{};array<bool,R>used{};int rank=0;};
Basis add(Basis a,Row v,int cols){for(int k=0;k<cols;++k){if(!v[k])continue;if(a.used[k]){uint64_t t=v[k],p=a.b[k][k];for(int j=k+1;j<cols;++j)v[j]=(P+p*v[j]%P-t*a.b[k][j]%P)%P;v[k]=0;}else{a.b[k]=v;a.used[k]=true;++a.rank;return a;}}return a;}
template<uint64_t M> int rankQ(const Vec&S,const Vec&Z,int u,const uint64_t*wp){
 uint64_t A[R][R];int m=Z.size(),n=S.size(),r=0;assert(m<=R&&n<=R);
 for(int i=0;i<m;++i)for(int j=0;j<n;++j)A[i][j]=wp[Z[i]*S[j]*u%N];
 for(int j=0;j<n&&r<m;++j){int k=r;while(k<m&&!A[k][j])++k;if(k==m)continue;
  for(int l=j;l<n;++l)swap(A[k][l],A[r][l]);
  for(int i=r+1;i<m;++i){uint64_t a=A[i][j],b=A[r][j];if(!a)continue;for(int l=j+1;l<n;++l)A[i][l]=(M+A[i][l]*b%M-a*A[r][l]%M)%M;A[i][j]=0;}++r;}
 return r;
}
map<pair<Vec,Vec>,int> cache;
Vec canonical(const Vec&A){Vec best=A;sort(best.begin(),best.end());for(int u=1;u<N;++u)if(u%3){Vec b;for(int x:A)b.push_back(x*u%N);sort(b.begin(),b.end());best=min(best,b);}return best;}
int exactRank(const Vec&S,const Vec&Z){assert(S.size()<=17);auto key=make_pair(canonical(S),canonical(Z));auto it=cache.find(key);if(it!=cache.end())return it->second;int r=0;for(int u=1;u<N;++u)if(u%3){r=max(r,rankQ<Q>(key.first,key.second,u,w));if(S.size()>11)r=max(r,rankQ<Q2>(key.first,key.second,u,w2));}return cache[key]=r;}
Row row(const Vec&S,int t,uint64_t rhs=0){Row a{};for(int k=0;k<(int)S.size();++k)a[k]=z[t*S[k]%N];a[S.size()]=rhs;return a;}
uint64_t cosine(int j){j=(j%9+9)%9;return (z[3*j]+z[(N-3*j)%N])*((P+1)/2)%P;}
Vec unitreps;
uint64_t powmod(uint64_t a,uint64_t n){uint64_t s=1;while(n){if(n&1)s=s*a%P;a=a*a%P;n>>=1;}return s;}
long long supports=0,leaves=0,consistent=0,crossCases=0;int profile;
