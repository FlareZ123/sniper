// Exact lower-bound certificates for Q(zeta_27 + zeta_27^{-1}), order 243.
// C++17; all modular rank comparisons have determinant certificates.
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
// Coefficient bounds <= k!. Q>11!, Q*Q2>17!, so maximum rank
// over all primitive roots of the indicated primes is exact.
int exactRank(const Vec&S,const Vec&Z){assert(S.size()<=17);auto key=make_pair(canonical(S),canonical(Z));auto it=cache.find(key);if(it!=cache.end())return it->second;int r=0;for(int u=1;u<N;++u)if(u%3){r=max(r,rankQ<Q>(key.first,key.second,u,w));if(S.size()>11)r=max(r,rankQ<Q2>(key.first,key.second,u,w2));}return cache[key]=r;}
Row row(const Vec&S,int t,uint64_t rhs=0){Row a{};for(int k=0;k<(int)S.size();++k)a[k]=z[t*S[k]%N];a[S.size()]=rhs;return a;}
uint64_t cosine(int j){j=(j%9+9)%9;return (z[3*j]+z[(N-3*j)%N])*((P+1)/2)%P;}
Vec unitreps;
using Triple=array<uint64_t,3>;
map<Vec,array<vector<Triple>,512>> constraintCache;
const array<vector<Triple>,512>& constraints(const Vec&J){auto it=constraintCache.find(J);if(it!=constraintCache.end())return it->second;array<vector<Triple>,512>E;Vec T;for(int j:J)T.push_back(3*j);for(int m=0;m<512;++m){Basis a;Vec Z;for(int t=0;t<9;++t)if(m>>t&1){Z.push_back(t);Row v=row(T,t);v[4+t%3]=1;a=add(a,v,7);}int high=0;for(int k=0;k<4;++k)high+=a.used[k];assert(high==exactRank(T,Z));for(int k=4;k<7;++k)if(a.used[k])E[m].push_back({a.b[k][4],a.b[k][5],a.b[k][6]});}return constraintCache.emplace(J,move(E)).first->second;}
bool allowed(const vector<Triple>&E,const Triple&v){for(auto a:E){uint64_t t=0;for(int k=0;k<3;++k)t=(t+a[k]*v[k]%P)%P;if(t)return false;}return true;}
bool disjoint(const array<vector<Triple>,512>&E,const Triple&A,const Triple&B){for(int m=0;m<512;++m)if(allowed(E[m],A)&&allowed(E[511^m],B))return true;return false;}
uint64_t powmod(uint64_t a,uint64_t n){uint64_t s=1;while(n){if(n&1)s=s*a%P;a=a*a%P;n>>=1;}return s;}
long long supports=0,leaves=0,consistent=0,crossCases=0;int profile;
void cross(const Vec&S,const Basis&a){int r=S.size();assert(profile==4&&(r==12||r==13)&&a.rank==r);vector<uint64_t>C(r);for(int k=r-1;k>=0;--k){assert(a.used[k]);uint64_t t=a.b[k][r];for(int j=k+1;j<r;++j)t=(P+t-a.b[k][j]*C[j]%P)%P;C[k]=t*powmod(a.b[k][k],P-2)%P;}Vec J,L;uint64_t G[9]={};for(int i=0;i<r;++i){int t=S[i];if(t%3)J.push_back(t%9);else{G[t/3]=C[i];if(t>0&&t<14){assert(t%9);L.push_back(t/3);}}}sort(J.begin(),J.end());J.erase(unique(J.begin(),J.end()),J.end());assert(J.size()==4&&L.size()==2);auto&E=constraints(J);for(int l=0;l<3;++l)for(int m=0;m<3;++m){int p=L[0]+9*l,q=L[1]+9*m;bool ok=true;for(int h=0;h<3&&ok;++h){Triple A{},B{};for(int t=0;t<3;++t){int x=1+3*h+9*t;A[t]=(G[0]+G[L[0]]*z[x*p%N]%P+G[9-L[0]]*z[(N-x*p%N)%N]%P+G[L[1]]*z[x*q%N]%P+G[9-L[1]]*z[(N-x*q%N)%N]%P)%P;B[t]=(G[0]+G[L[0]]*z[(N-x*p%N)%N]%P+G[9-L[0]]*z[x*p%N]%P+G[L[1]]*z[(N-x*q%N)%N]%P+G[9-L[1]]*z[x*q%N]%P)%P;}ok=disjoint(E,A,B);}assert(!ok);++crossCases;}}
void dfs(const Vec&S,Vec&Z,int k,Basis a){int r=S.size();if(a.rank==r+1)return;if(k==(int)unitreps.size()){++leaves;if(a.used[r]){assert(exactRank(S,Z)<a.rank);return;}++consistent;cross(S,a);return;}for(int t:{unitreps[k],N-unitreps[k]}){Z.push_back(t);dfs(S,Z,k+1,add(a,row(S,t),r+1));Z.pop_back();}}
void check(){for(int mask=0;mask<(1<<13);++mask)for(int b=0;b<2;++b){int r=2*__builtin_popcount((unsigned)mask)+b;if(r<6||r>17)continue;Vec S;array<bool,9> proj{};if(b){S.push_back(0);proj[0]=true;}int top=0;for(int i=1;i<=13;++i)if(mask>>(i-1)&1){S.push_back(i);S.push_back(N-i);proj[i%9]=proj[(N-i)%9]=true;if(i%3)++top;}if(top!=profile||(profile==4&&r>13))continue;int prim=0;for(int i=1;i<9;++i)if(i%3&&proj[i])++prim;if(!(prim==6||(prim>=4&&proj[3]&&proj[6])))continue;++supports;sort(S.begin(),S.end());for(int j:{1,2,4})for(int s:{3,6})for(int side:{1,2}){Vec Z={0,9,18};Basis a;uint64_t y[3]={(P-cosine(j*(s-1)))%P,(P+1)/2,(P-cosine(2*j))%P};for(int k=0;k<3;++k)a=add(a,row(S,Z[k],y[k]),r+1);for(int i=side;i<9;i+=3){Z.push_back(3*i);a=add(a,row(S,3*i),r+1);}dfs(S,Z,0,a);}}}
int main(){for(uint64_t d=2;d*d<=Q;++d)assert(Q%d);for(uint64_t d=2;d*d<=Q2;++d)assert(Q2%d);z[0]=w[0]=w2[0]=1;for(int i=1;i<N;++i){z[i]=z[i-1]*rootQ%P;w[i]=w[i-1]*rootQ%Q;w2[i]=w2[i-1]*rootQ2%Q2;}assert(z[26]*rootQ%P==1&&z[9]!=1&&w[26]*rootQ%Q==1&&w[9]!=1&&w2[26]*rootQ2%Q2==1&&w2[9]!=1);for(int i=1;i<=13;++i)if(i%3)unitreps.push_back(i);for(profile=2;profile<=4;++profile){supports=leaves=consistent=crossCases=0;check();if(profile==2)assert(supports==756&&leaves==389448&&consistent==0);if(profile==3)assert(supports==2376&&leaves==1168992&&consistent==0);if(profile==4)assert(supports==2592&&leaves==138024&&consistent==3888&&crossCases==34992);cout<<profile<<" top pairs: "<<supports<<" supports "<<leaves<<" residual systems, "<<consistent<<" modular-consistent systems, "<<crossCases<<" cross-lift cases; exact-rank cache "<<cache.size()<<" PASS\n"<<flush;}}
