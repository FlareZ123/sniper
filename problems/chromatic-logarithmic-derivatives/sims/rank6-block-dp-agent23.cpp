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
using namespace std;
using I=__int128_t; using ll=int64_t;
constexpr int D=49, R=6, Q=4096; constexpr ll W=1LL<<32,T=1LL<<20;
constexpr ll BAD=-(1LL<<60);
using P=array<ll,D+R+2>;
struct Profile {int r,d; array<int32_t,D+1> h;};
vector<Profile> profiles;
ll choose(int n,int k){ll v=1;for(int i=1;i<=k;i++) v=v*(n-i+1)/i;return v;}
P multiply(const P&a,int l){P b{};ll s=0; for(int j=0;j<int(a.size());j++){s+=a[j];if(j>=l)s-=a[j-l];b[j]=s;}return b;}
void add(int r,int d,const P&h){Profile v{};v.r=r;v.d=d;assert(h[0]==1);ll mass=0;for(int j=0;j<int(h.size());j++){assert(h[j]>=0); if(j>=d) assert(h[j]==0);assert(h[j]<=(1LL<<31)-1);if(j<=D)v.h[j]=h[j];mass+=h[j];}assert(mass<=choose(d+r,r));profiles.push_back(v);}
// All nondecreasing lengths for a c-path theta, at most one 1.
array<int,7> lengths;
void theta(int c,int i,int minl,int sum){int r=c-1; if(i==c){int d=sum-r;P a{},b{};a[0]=b[0]=1;for(int j=0;j<c;j++){a=multiply(a,lengths[j]);b=multiply(b,lengths[j]-1);}P h{};for(int j=0;j<int(h.size());j++)h[j]=a[j]-(j?b[j-1]:0);add(r,d,h);return;}for(int l=minl;sum+(c-i)*l<=D+r;l++){lengths[i]=l;theta(c,i+1,max(l,2),sum+l);}}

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
 void rec(int i,int sum){if(i==p){++all;for(int j=0;j<p;j++)for(int k=0;k<j;k++)if(edges[j]==edges[k]&&l[j]==1&&l[k]==1){++rejected;return;}array<int,1<<6> w{};for(int m=1;m<(1<<p);m++){int b=__builtin_ctz(m);w[m]=w[m^(1<<b)]+l[b];}P h{};for(auto [m,k,c]:terms){int j=w[m]-k;assert(j>=0&&j<int(h.size()));h[j]+=c;}for(int j=0;j<r;j++)for(int k=1;k<int(h.size());k++)h[k]+=h[k-1];add(r,sum-r,h);return;}
  for(int x=1;sum+x+p-i-1<=cap+r;x++){l[i]=x;if(canonical(i+1))rec(i+1,sum+x);}
 }
 ll burnside(){ll total=0;for(auto&a:aut){int seen=0;array<ll,60> b{};b[0]=1;for(int i=0;i<p;i++)if(!(seen>>i&1)){int k=0,j=i;do{seen|=1<<j;++k;j=a[j];}while(j!=i);for(int s=k;s<=cap+r-p;s++)b[s]+=b[s-k];}for(int s=0;s<=cap+r-p;s++)total+=b[s];}assert(total%aut.size()==0);return total/aut.size();}
 void run(){size_t n=profiles.size();rec(0,0);assert(all==burnside());assert(all-rejected==ll(profiles.size()-n));cout<<"KERNEL "<<v<<" "<<p<<" "<<aut.size()<<" "<<terms.size()<<" "<<all<<" "<<rejected<<" "<<profiles.size()-n<<endl;}
};

struct Powers{array<ll,D+1> lo,hi;explicit Powers(int p){lo[0]=hi[0]=W;for(int j=1;j<=D;j++){lo[j]=lo[j-1]*p/Q;hi[j]=(hi[j-1]*p+Q-1)/Q;}}};
struct Moments{ll lo,hi,E;};
ll up(I a,I b){return ll((a+b-1)/b);}
Moments eval(const Profile &h,const Powers&w){I l0=0,u0=0,l1=0,u1=0,u2=0;for(int j=0;j<h.d;j++){I a=I(h.h[j])*w.lo[j],b=I(h.h[j])*w.hi[j];l0+=a;u0+=b;l1+=a*j;u1+=b*j;u2+=b*j*(j+1);}assert(l0>=W);ll l=I(l1)*T/u0,u=up(I(u1)*T,l0),s=up(I(u2)*T,l0);return {l,u,T*s-l*l};}
// exact interval envelope, scaled by 4 T^2, each component independently
using Grid=array<array<ll,D+1>,R+1>;
ll nodes=0,leaves=0;int depthmax=0;ll leastSlack=numeric_limits<ll>::max();
struct Result{ll bound;int d;};
Result bound(int a,int b){Powers x(a),y(b);Grid env,dp;for(auto &u:env)u.fill(BAD);for(auto &u:dp)u.fill(BAD);
 for(auto &h:profiles){auto p=eval(h,x),q=eval(h,y);ll delta=q.hi-p.lo;assert(delta>=0);ll e=4*max(p.E,q.E)+delta*delta-4*T*T*h.d;env[h.r][h.d]=max(env[h.r][h.d],e);}
 dp[0][0]=0;for(int r=1;r<=R;r++)for(int d=0;d<=D;d++)for(int s=1;s<=r;s++)for(int k=0;k<=d;k++)if(env[s][k]!=BAD&&dp[r-s][d-k]!=BAD)dp[r][d]=max(dp[r][d],env[s][k]+dp[r-s][d-k]);
 Result ans{BAD,-1};for(int d=0;d<=D;d++)if(dp[R][d]>ans.bound)ans={dp[R][d],d};return ans;
}
void certify(int a,int b,int dep){++nodes;depthmax=max(depthmax,dep);auto x=bound(a,b);I lhs=I(x.bound)*(Q-a)*(Q-a),rhs=I(4)*T*T*Q*Q;if(lhs<rhs){++leaves; // signed conservative slack, in units of 1/1024
 I sl=(rhs-lhs)*1024/rhs;leastSlack=min(leastSlack,(ll)sl);cout<<"PASS "<<a<<" "<<b<<" "<<x.d<<" "<<x.bound<<" "<<(ll)sl<<"\n";return;}
 if(b-a<=1){cerr<<"INCONCLUSIVE "<<a<<" "<<b<<" "<<x.d<<" "<<x.bound<<"\n";exit(1);}int m=(a+b)/2;certify(a,m,dep+1);certify(m,b,dep+1);}
// Independent counts of nondecreasing nonloop lengths (all >=2, or one 1).
ll partitions(int k,int maxsum){if(maxsum<0)return 0;array<ll,60> a{};a[0]=1;for(int j=1;j<=k;j++)for(int s=j;s<=maxsum;s++)a[s]+=a[s-j];ll n=0;for(int s=0;s<=maxsum;s++)n+=a[s];return n;}
int main(){for(int d=2;d<=D;d++){P h{};for(int j=0;j<d;j++)h[j]=1;add(1,d,h);}for(int c=3;c<=7;c++){size_t before=profiles.size();theta(c,0,1,0);assert(profiles.size()-before==size_t(partitions(c,D+c-1-2*c)+partitions(c-1,D+c-1-(2*c-1))));cout<<"THETA "<<c<<" "<<profiles.size()-before<<"\n";}Kernel(3,{{0,1},{0,2},{0,2},{1,2},{1,2}},46).run();
 vector<pair<int,int>> e;for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)e.emplace_back(i,j);Kernel(4,e,46).run();
 cout<<"TOTAL "<<profiles.size()<<endl;certify(0,Q,0);cout<<"DONE "<<nodes<<" "<<leaves<<" "<<depthmax<<" "<<leastSlack<<endl;}
