#include <array>
#include <vector>
#include <iostream>
#include <numeric>
#include <algorithm>
#include <cstdint>
using namespace std;
using ll=long long;
using V=array<ll,6>;
using M=array<V,6>;
const ll P=1000003;
ll mod(ll x){x%=P;return x<0?x+P:x;}
ll power(ll x,ll a){ll v=1;for(;a;a>>=1,x=x*x%P)if(a&1)v=v*x%P;return v;}
V add(V a,const V&b){for(int i=0;i<6;i++)a[i]+=b[i];return a;}
V sub(V a,const V&b){for(int i=0;i<6;i++)a[i]-=b[i];return a;}
V scale(V a,ll s){for(ll&x:a)x*=s;return a;}
V rowmult(const V&a,const M&m){V v{};for(int j=0;j<6;j++)for(int i=0;i<6;i++)v[j]=mod(v[j]+a[i]*m[i][j]);return v;}
struct Rank{M basis{};int rank=0;
 bool insert(V v){for(int i=0;i<6;i++)v[i]=mod(v[i]);for(int i=0;i<6;i++)if(v[i]){if(basis[i][i]){ll s=v[i];for(int j=i;j<6;j++)v[j]=mod(v[j]-s*basis[i][j]);}else{ll inv=power(v[i],P-2);for(int j=i;j<6;j++)v[j]=mod(v[j]*inv);basis[i]=v;++rank;return true;}}return false;}
 void krylov(V v,const M&m){for(int k=0;k<6&&rank<5;k++){if(!insert(v))break;v=rowmult(v,m);}}
};
array<ll,7> charpoly(const M&m){M q{};for(int i=0;i<6;i++)q[i][i]=1;array<ll,7> p{};p[0]=1; // descending coefficients
 for(int k=1;k<=6;k++){M w{};for(int i=0;i<6;i++)for(int j=0;j<6;j++)for(int l=0;l<6;l++)w[i][j]+=m[i][l]*q[l][j];ll tr=0;for(int i=0;i<6;i++)tr+=w[i][i];if(tr%k){cerr<<"bad trace\n";exit(2);}p[k]=-tr/k;for(int i=0;i<6;i++)w[i][i]+=p[k];q=w;}
 // Substitute lambda=2a and take primitive part (ascending).
 array<ll,7> r{};ll g=0;for(int k=0;k<=6;k++){r[k]=p[6-k]*(1LL<<k);g=gcd(g,r[k]);}if(g<0)g=-g;for(auto&x:r)x/=g;return r;
}
ll binom(int n,int k){ll r=1;if(k<0||k>n)return 0;for(int j=1;j<=k;j++)r=r*(n-j+1)/j;return r;}
bool possible_root(const array<ll,7>&p){int prev=0,changes=0;for(int j=0;j<=6;j++){ll x=0;for(int k=0;k<=j;k++)x+=p[k]*binom(6-k,j-k);int s=(x>0)-(x<0);if(s){if(prev&&s!=prev)changes++;prev=s;}}return changes>0;}
int main(int argc,char**argv){int idx=atoi(argv[1]);M m;V one{},a{},c{},u{},v{},w{};one[0]=a[1]=c[2]=u[3]=v[4]=w[5]=1;ll n=0,pass=0,root=0;while(cin>>m[0][0]){for(int j=1;j<6;j++)cin>>m[0][j];for(int i=1;i<6;i++)for(int j=0;j<6;j++)cin>>m[i][j];n++;
 // Boundary linear relation x=a, 1-a, L0, where L0=1-a+a^2.
 vector<V> left;for(V x:idx==0?vector<V>{c,u}:vector<V>{u}){left.push_back(scale(sub(x,a),2));left.push_back(scale(sub(add(x,a),one),2));left.push_back(sub(scale(sub(add(x,a),one),2),m[1]));}
 vector<V> cross;
 if(idx==0){for(int b=1;b<8;b++){V L{};if(b&1)L=add(L,u);if(b&2)L=add(L,v);if(b&4)L=add(L,w);cross.push_back(add(m[2],scale(sub(sub(one,c),L),2)));}}
 else cross.push_back(V{});
 bool good=false;
 for(auto&l:cross){Rank r;r.krylov(l,m);if(r.rank>=5)continue;for(auto&x:left){Rank s=r;s.krylov(x,m);if(s.rank<5){good=true;break;}}if(good)break;}
 if(!good)continue;pass++;auto p=charpoly(m);if(!possible_root(p))continue;root++;
 for(auto x:p)cout<<x<<' ';for(auto row:m)for(auto x:row)cout<<x<<' ';cout<<'\n';
 }
 cerr<<"matrices "<<n<<" rankpass "<<pass<<" rootpass "<<root<<'\n';}
