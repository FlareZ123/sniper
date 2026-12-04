#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <vector>
#include <numeric>
#include <functional>
#include <map>
#include <set>
#include <omp.h>
#include <cstdlib>
#include <cstring>
using namespace std;
using I=__int128_t; using ll=int64_t;
constexpr int D=64, R=6, Q=65536; constexpr ll W=1LL<<32,T=1LL<<20;
constexpr ll BAD=-(1LL<<60);
using P=array<ll,D+R+2>;
struct Profile {int r,d; array<uint16_t,D+1> h; array<uint8_t,6> lens; uint8_t kind;};
vector<Profile> profiles; array<uint8_t,6> current{}; uint8_t kind=0; int CAP;
ll choose(int n,int k){ll v=1;for(int i=1;i<=k;i++) v=v*(n-i+1)/i;return v;}
P multiply(const P&a,int l){P b{};ll s=0; for(int j=0;j<int(a.size());j++){s+=a[j];if(j>=l)s-=a[j-l];b[j]=s;}return b;}
void add(int r,int d,const P&h){Profile v{};v.r=r;v.d=d;v.lens=current;v.kind=kind;assert(h[0]==1);ll mass=0;for(int j=0;j<int(h.size());j++){assert(h[j]>=0); if(j>=d) assert(h[j]==0);assert(h[j]<=65535);if(j<=D)v.h[j]=h[j];mass+=h[j];}assert(mass<=choose(d+r,r));profiles.push_back(v);}
// All nondecreasing lengths for a c-path theta, at most one 1.
array<int,7> lengths;
void theta(int c,int i,int minl,int sum){int r=c-1; if(i==c){int d=sum-r;P a{},b{};a[0]=b[0]=1;for(int j=0;j<c;j++)current[j]=lengths[j];for(int j=0;j<c;j++){a=multiply(a,lengths[j]);b=multiply(b,lengths[j]-1);}P h{};for(int j=0;j<int(h.size());j++)h[j]=a[j]-(j?b[j-1]:0);add(r,d,h);return;}for(int l=minl;sum+(c-i)*l<=CAP+r;l++){lengths[i]=l;theta(c,i+1,max(l,2),sum+l);}}

struct Kernel {
 int v,p,r,cap;vector<pair<int,int>> edges;vector<vector<int>> aut;vector<array<int,3>> terms;vector<int> l;ll all=0,rejected=0;
 Kernel(int v_,vector<pair<int,int>> e,int cap_):v(v_),p(e.size()),r(p-v+1),cap(cap_),edges(e),l(p){
  // All vertex automorphisms, with arbitrary permutations of indistinguishable parallel edges.
  vector<int> perm(v);iota(perm.begin(),perm.end(),0);set<vector<int>> perms;
  do{vector<vector<int>> targets(p);for(int i=0;i<p;i++){int a=perm[edges[i].first],b=perm[edges[i].second];if(a>b)swap(a,b);for(int j=0;j<p;j++)if(edges[j]==make_pair(a,b))targets[i].push_back(j);}
   vector<int> cur(p);function<void(int,int)> rec=[&](int i,int used){if(i==p){perms.insert(cur);return;}for(int j:targets[i])if(!(used>>j&1)){cur[i]=j;rec(i+1,used|1<<j);}};rec(0,0);
  }while(next_permutation(perm.begin(),perm.end()));aut.assign(perms.begin(),perms.end());assert(!aut.empty());
  // Boolean Mobius of q^cycle-rank followed by q=1-z^-1.
  vector<array<int,R+1>> a(1<<p);for(int m=0;m<(1<<p);m++){vector<int> par(v);iota(par.begin(),par.end(),0);function<int(int)> root=[&](int x){return par[x]==x?x:root(par[x]);};int c=0;for(int i=0;i<p;i++)if(m>>i&1){auto [u,w]=edges[i];u=root(u);w=root(w);if(u==w)++c;else par[u]=w;}a[m][c]=1;}
  for(int j=0;j<p;j++)for(int m=0;m<(1<<p);m++)if(m>>j&1)for(int c=0;c<=r;c++)a[m][c]-=a[m^(1<<j)][c];
  for(int m=0;m<(1<<p);m++)for(int k=0;k<=r;k++){int c=0;for(int j=k;j<=r;j++)c+=a[m][j]*choose(j,k)*(k%2?-1:1);if(c)terms.push_back({m,k,c});}
 }
 bool canonical(int n){for(auto &a:aut)for(int i=0;i<n;i++){int j=a[i];if(j>=n)break;if(l[i]>l[j])return false;if(l[i]<l[j])break;}return true;}
 void rec(int i,int sum){if(i==p){++all;for(int j=0;j<p;j++)for(int k=0;k<j;k++)if(edges[j]==edges[k]&&l[j]==1&&l[k]==1){++rejected;return;}array<int,1<<6> w{};for(int m=1;m<(1<<p);m++){int b=__builtin_ctz(m);w[m]=w[m^(1<<b)]+l[b];}P h{};for(auto [m,k,c]:terms){int j=w[m]-k;assert(j>=0&&j<int(h.size()));h[j]+=c;}for(int j=0;j<r;j++){ll v=0;for(int k=0;k<int(h.size());k++){v+=h[k];h[k]=v;}}for(int j=0;j<p;j++)current[j]=l[j];add(r,sum-r,h);return;}
  for(int x=1;sum+x+p-i-1<=cap+r;x++){l[i]=x;if(canonical(i+1))rec(i+1,sum+x);}
 }
 ll burnside(){ll total=0;for(auto&a:aut){int seen=0;array<ll,100> b{};b[0]=1;for(int i=0;i<p;i++)if(!(seen>>i&1)){int k=0,j=i;do{seen|=1<<j;++k;j=a[j];}while(j!=i);for(int s=k;s<=cap+r-p;s++)b[s]+=b[s-k];}for(int s=0;s<=cap+r-p;s++)total+=b[s];}assert(total%aut.size()==0);return total/aut.size();}
 void run(){size_t n=profiles.size();rec(0,0);assert(all==burnside());assert(all-rejected==ll(profiles.size()-n));cout<<"KERNEL "<<v<<" "<<p<<" "<<aut.size()<<" "<<terms.size()<<" "<<all<<" "<<rejected<<" "<<profiles.size()-n<<endl;}
};

// Exact fixed-point power bounds. All positive dot products fit int64:
// (W+j)*choose(D+3,3)*D*(D+1)<2^63.
struct Powers{array<ll,D+1> lo,hi,lo1,hi1,hi2;explicit Powers(int p){lo[0]=hi[0]=W;for(int j=1;j<=D;j++){lo[j]=lo[j-1]*p/Q;hi[j]=(hi[j-1]*p+Q-1)/Q;}for(int j=0;j<=D;j++){lo1[j]=lo[j]*j;hi1[j]=hi[j]*j;hi2[j]=hi[j]*j*(j+1);}}};
struct Moments{ll lo,hi,E;};
ll up(I a,I b){return ll((a+b-1)/b);}
Moments eval(const Profile &h,const Powers&w){ll l0=0,u0=0,l1=0,u1=0,u2=0;
#pragma omp simd reduction(+:l0,u0,l1,u1,u2)
for(int j=0;j<h.d;j++){ll a=h.h[j];l0+=a*w.lo[j];u0+=a*w.hi[j];l1+=a*w.lo1[j];u1+=a*w.hi1[j];u2+=a*w.hi2[j];}assert(l0>=W);ll l=I(l1)*T/u0,u=up(I(u1)*T,l0),s=up(I(u2)*T,l0);return {l,u,T*s-l*l};}
// DP state includes whether a triangle has been introduced; ordinary edge
// attachments can always occur, and triangle attachments require this flag.
using Grid=array<array<array<ll,2>,D+1>,R+1>;
struct Env{Grid e,t;};
Env emptyenv(){Env a;for(auto u:{&a.e,&a.t})for(auto &row:*u)for(auto &p:row)p.fill(BAD);return a;}
ll nodes=0,leaves=0,leastSlack=numeric_limits<ll>::max();int maxdep=0;
int budget;
struct Answer{ll val;int w;};
Answer bound(int a,int b){Powers x(a),y(b);ll triS=4*T*T-I(4)*T*T*Q*Q/(ll(Q+a)*(Q+a))-1;Env total=emptyenv();
#pragma omp parallel
{Env env=emptyenv();
#pragma omp for schedule(static)
for(size_t i=0;i<profiles.size();i++){const auto &h=profiles[i];int w=h.d-1;auto p=eval(h,x),q=eval(h,y);ll delta=q.hi-p.lo;assert(delta>=0);ll e=4*max(p.E,q.E)+delta*delta-4*T*T*w;int tr=h.h[2]<choose(h.r+1,2);if(w<=budget)env.e[h.r][w][tr]=max(env.e[h.r][w][tr],e);if(tr&&h.r>=2&&w-1<=budget)env.t[h.r-1][w-1][1]=max(env.t[h.r-1][w-1][1],e+4*T*T-triS);}
#pragma omp critical
for(int r=1;r<=3;r++)for(int w=1;w<=budget;w++)for(int t=0;t<2;t++){total.e[r][w][t]=max(total.e[r][w][t],env.e[r][w][t]);total.t[r][w][t]=max(total.t[r][w][t],env.t[r][w][t]);}
}
Grid dp=total.e;
for(int r=1;r<=R;r++)for(int w=1;w<=budget;w++)for(int s=1;s<=3&&s<r;s++)for(int k=1;k<w;k++)for(int t=0;t<2;t++){ll v=dp[r-s][w-k][t];if(v==BAD)continue;for(int u=0;u<2;u++){ll q=total.e[s][k][u];if(q!=BAD)dp[r][w][t|u]=max(dp[r][w][t|u],v+q);}if(t&&total.t[s][k][1]!=BAD)dp[r][w][1]=max(dp[r][w][1],v+total.t[s][k][1]);}
Answer ans{BAD,-1};for(int w=1;w<=budget;w++)for(int t=0;t<2;t++)if(dp[R][w][t]!=BAD&&dp[R][w][t]-4*T*T>ans.val)ans={dp[R][w][t]-4*T*T,w};assert(ans.w>=0);return ans;}
void certify2(int a,int b,int dep){++nodes;maxdep=max(dep,maxdep);auto x=bound(a,b);I lhs=I(x.val)*(Q-a)*(Q-a),rhs=I(4)*T*T*Q*Q;if(lhs<rhs){++leaves;ll sl=(rhs-lhs)*1024/rhs;leastSlack=min(leastSlack,sl);cout<<"PASS "<<a<<" "<<b<<" "<<x.w<<" "<<x.val<<" "<<sl<<endl;return;}if(b-a<=1){cerr<<"INCONCLUSIVE "<<a<<" "<<b<<" "<<x.w<<" "<<x.val<<endl;exit(1);}int m=(a+b)/2;certify2(a,m,dep+1);certify2(m,b,dep+1);}
// Independent counts of nondecreasing nonloop lengths (all >=2, or one 1).
ll partitions(int k,int maxsum){if(maxsum<0)return 0;array<ll,100> a{};a[0]=1;for(int j=1;j<=k;j++)for(int s=j;s<=maxsum;s++)a[s]+=a[s-j];ll n=0;for(int s=0;s<=maxsum;s++)n+=a[s];return n;}
// Float search ONLY to propose a witness; certificate is rational Python.
#include <cmath>
#include <iomanip>
void witness(int p){double z=p/100000.,pow[D+1],p1[D+1],p2[D+1];pow[0]=1;for(int j=1;j<=D;j++)pow[j]=pow[j-1]*z;for(int j=0;j<=D;j++){p1[j]=pow[j]*j;p2[j]=p1[j]*(j+1);}struct V{double f=-1e9;vector<pair<int,bool>> ids;};using A=array<array<array<V,2>,D+1>,R+1>;A e,t,dp;double sk=1-1/((1+z)*(1+z));for(size_t i=0;i<profiles.size();i++){auto &h=profiles[i];double s0=0,s1=0,s2=0;
#pragma omp simd reduction(+:s0,s1,s2)
for(int j=0;j<h.d;j++){double v=h.h[j];s0+=v*pow[j];s1+=v*p1[j];s2+=v*p2[j];}double mu=s1/s0,S=s2/s0-mu*mu;int tr=h.h[2]<choose(h.r+1,2),w=h.d-1;if(w<=budget&&S-w>e[h.r][w][tr].f)e[h.r][w][tr]={S-w,{{int(i),false}}};if(tr&&h.r>=2&&w-1<=budget&&S-w+1-sk>t[h.r-1][w-1][1].f)t[h.r-1][w-1][1]={S-w+1-sk,{{int(i),true}}};}dp=e;for(int r=1;r<=R;r++)for(int w=1;w<=budget;w++)for(int s=1;s<=3&&s<r;s++)for(int k=1;k<w;k++)for(int a=0;a<2;a++){auto &v=dp[r-s][w-k][a];if(v.f<-1e8)continue;for(int u=0;u<2;u++){auto &q=e[s][k][u];if(v.f+q.f>dp[r][w][a|u].f){auto ids=v.ids;ids.insert(ids.end(),q.ids.begin(),q.ids.end());dp[r][w][a|u]={v.f+q.f,ids};}}if(a){auto &q=t[s][k][1];if(v.f+q.f>dp[r][w][1].f){auto ids=v.ids;ids.insert(ids.end(),q.ids.begin(),q.ids.end());dp[r][w][1]={v.f+q.f,ids};}}}V best;int wbest=-1;for(int w=1;w<=budget;w++)for(int a=0;a<2;a++)if(dp[6][w][a].f>best.f){best=dp[6][w][a];wbest=w;}cout<<"WITNESS "<<p<<" order "<<wbest+2<<" scaled curvature "<<setprecision(12)<<best.f-1-1/((1-z)*(1-z))<<endl;for(auto [i,b]:best.ids){auto &h=profiles[i];cout<<"piece "<<int(h.kind)<<" rank "<<h.r<<" d "<<h.d<<" triangleAttach "<<b<<" lengths ";int ct=h.kind==0?1:h.kind==1?3:h.kind==2?4:h.kind==3?5:6;for(int j=0;j<ct;j++)cout<<int(h.lens[j])<<" ";cout<<" h ";for(int j=0;j<h.d;j++)cout<<h.h[j]<<" ";cout<<endl;}}
int main(int argc,char**argv){assert(argc>=2);int n=atoi(argv[1]);assert(7<=n&&n<=65);budget=n-2;CAP=n-1;assert(CAP<=D);profiles.reserve(6000000);assert(I(W+D)*choose(D+3,3)*D*(D+1)<numeric_limits<ll>::max());for(int d=2;d<=CAP;d++){P h{};for(int j=0;j<d;j++)h[j]=1;current[0]=d+1;kind=0;add(1,d,h);}for(int c=3;c<=4;c++){kind=c-2;size_t before=profiles.size();theta(c,0,1,0);assert(profiles.size()-before==size_t(partitions(c,CAP+c-1-2*c)+partitions(c-1,CAP+c-1-(2*c-1))));cout<<"THETA "<<c<<" "<<profiles.size()-before<<endl;}kind=3;Kernel(3,{{0,1},{0,2},{0,2},{1,2},{1,2}},CAP).run();kind=4;vector<pair<int,int>> e;for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)e.emplace_back(i,j);Kernel(4,e,CAP).run();cout<<"TOTAL "<<profiles.size()<<endl;if(argc>=3){for(int i=2;i<argc;i++)witness(atoi(argv[i]));return 0;}certify2(0,Q,0);cout<<"DONE "<<nodes<<" "<<leaves<<" "<<maxdep<<" "<<leastSlack<<endl;}
