#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <numeric>
#include <set>
using namespace std;
using U=__uint128_t;
constexpr int Q=14,P=7,M=98,INF=10000;
constexpr U MASK=(U(1)<<M)-1;
using Vec=array<int,Q>;
int F(int m){return 1+(m+1)*(m+1)/4;}
int pc(U u){return __builtin_popcountll((uint64_t)u)+__builtin_popcountll((uint64_t)(u>>64));}
int ctz(U u){return (uint64_t)u?__builtin_ctzll((uint64_t)u):64+__builtin_ctzll((uint64_t)(u>>64));}
bool split=false;
U rot(U u,int a){if(!a)return u;if(!split)return ((u<<a)|(u>>(M-a)))&MASK;
 int j=a%Q,k=a/Q;U v=0;for(int s=0;s<P;s++){unsigned b=(u>>(Q*s))&((1u<<Q)-1);b=((b<<j)|(b>>(Q-j)))&((1u<<Q)-1);v|=U(b)<<(Q*((s+k)%P));}return v;}
int neg(int a){if(!split)return (M-a)%M;return (Q-a%Q)%Q+Q*((P-a/Q)%P);}
vector<int> periods;
bool period(U b){for(int a:periods)if(rot(b,a)==b)return true;return false;}
struct Opt{U support;vector<int> terms;};
struct Block{int j,sz;vector<Opt> opts;};
void opt(Block &b,vector<int> v){U u=1;for(int a:v){assert(a>0&&a<M&&a!=(split?7:49));u|=rot(u,a);}if(period(u)||pc(u)<F(v.size()))return;b.opts.push_back({u,v});}
void dedup(Block&b){sort(b.opts.begin(),b.opts.end(),[](auto&a,auto&b){return a.support<b.support;});b.opts.erase(unique(b.opts.begin(),b.opts.end(),[](auto&a,auto&b){return a.support==b.support;}),b.opts.end());}
Block pairblock(int j,int x,int y){Block b{j,x+y,{}};for(int a=0;a<(1<<P);a++)if(__builtin_popcount((unsigned)a)==x){for(int c=a;;c=(c-1)&a){if(__builtin_popcount((unsigned)c)==y){vector<int> v;for(int k=0;k<P;k++){int z=j+Q*k;if(a>>k&1)v.push_back(z);if(c>>k&1)v.push_back(neg(z));}opt(b,v);}if(!c)break;}}dedup(b);return b;}
Block selfblock(int j,int x){Block b{j,x,{}};vector<int>a;for(int k=0;k<P;k++){int z=j+Q*k;if(z<neg(z))a.push_back(z);}assert(a.size()==3);for(int c=0;c<27;c++){int v=c;vector<int> t;for(int z:a){int k=v%3;v/=3;if(k)t.push_back(z);if(k==2)t.push_back(neg(z));}if((int)t.size()==x)opt(b,t);}dedup(b);return b;}
Vec lower(Vec n){int H=F(n[0]);Vec E,B;E.fill(INF);E[0]=0;for(int j=1;j<Q;j++)if(n[j]){int k=n[j];H+=k*k/4;B.fill(INF);for(int r=0;r<Q;r++)if(E[r]<INF)for(int c=0;c<=k;c++){int y=(r+j*c)%Q;B[y]=min(B[y],E[r]+k*k/4-c*(k-c));}E=B;}for(int&v:E)v=v==INF?0:min(P,H-v);return E;}
long long nodes=0,prune_paid=0,prune_period=0,prune_min=0,prune_fiber=0,bad=0;
vector<Block> blocks;vector<int> remain;vector<Vec> lows;vector<int> path;int target,m;
bool fiberpay(U u,int d){Vec h{},B{};for(U v=u;v;v&=v-1)h[ctz(v)%Q]++;for(int a=0;a<Q;a++)if(h[a])for(int b=0;b<Q;b++)if(lows[d][b])B[(a+b)%Q]=max(B[(a+b)%Q],min(P,h[a]+lows[d][b]-1));int s=0;for(int j=0;j<7;j++)s+=max(P,B[j]+B[j+7]);return s>=target;}
void dfs(U u,int d){nodes++;int n=pc(u),r=remain[d],k=m-r;if(n>=target||(k>0&&r>0&&n+F(r)-1>=target)){prune_paid++;return;}if(period(u)){prune_period++;return;}if(r==0){bad++;cerr<<"BAD support="<<n<<" m="<<m<<" terms=";for(int a:path)cerr<<a<<",";cerr<<"\n";return;}if(k>0&&n<F(k)){prune_min++;return;}if(fiberpay(u,d)){prune_fiber++;return;}for(auto&o:blocks[d].opts){U v=u;for(int a:o.terms)v|=rot(v,a);path.insert(path.end(),o.terms.begin(),o.terms.end());dfs(v,d+1);path.resize(path.size()-o.terms.size());}}
int main(int argc,char**argv){split=argc>1&&string(argv[1])=="split";if(split){periods={7,14};for(int k=0;k<7;k++)periods.push_back(2+14*k);}else periods={49,14};Vec n;int profiles=0;while(cin>>n[0]){for(int j=1;j<Q;j++)cin>>n[j];m=accumulate(n.begin(),n.end(),0);target=F(m);blocks.clear();if(n[0])blocks.push_back(selfblock(0,n[0]));if(n[7])blocks.push_back(selfblock(7,n[7]));for(int j=1;j<7;j++)if(n[j])blocks.push_back(pairblock(j,n[j],n[Q-j]));sort(blocks.begin(),blocks.end(),[](auto&a,auto&b){if(a.sz!=b.sz)return a.sz>b.sz;return a.opts.size()<b.opts.size();});remain.resize(blocks.size()+1);lows.resize(blocks.size()+1);Vec r=n;for(int d=0;d<=(int)blocks.size();d++){remain[d]=accumulate(r.begin(),r.end(),0);lows[d]=lower(r);if(d<(int)blocks.size()){int j=blocks[d].j;r[j]=r[(Q-j)%Q]=0;}}long long before=nodes;dfs(1,0);cout<<"profile="<<++profiles<<" m="<<m<<" nodes="<<nodes-before<<" bad="<<bad<<"\n";if(bad)return 1;}cout<<"TOTAL profiles="<<profiles<<" nodes="<<nodes<<" paid="<<prune_paid<<" period="<<prune_period<<" minimum="<<prune_min<<" fiber="<<prune_fiber<<" bad="<<bad<<"\n";assert(profiles==65&&bad==0);}
