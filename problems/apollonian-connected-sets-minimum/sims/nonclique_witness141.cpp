// Literal enumeration of random saturated systems and all single deviations.
// Tests the new witness inequality, refined source inequality, and exact
// switch identity; finite evidence, not the proof of the unbounded result.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <random>
#include <vector>
using U=uint32_t;using Z=long long;using V=std::vector<U>;
int pc(U x){return __builtin_popcount(x);}int pos(U x){return __builtin_ctz(x);}U bit(int x){return U(1)<<x;}
Z choose(int n,int d){if(d<0||n<d)return 0;Z c=1;for(int i=1;i<=d;i++)c=c*(n-i+1)/i;return c;}
V path(int n,int k){V p(n);for(int i=0;i<n;i++)for(int j=std::max(0,i-k);j<i;j++)p[i]|=bit(j);return p;}
V adj(const V&p){V a=p;for(int i=0;i<(int)p.size();i++)for(U s=p[i];s;s&=s-1)a[pos(s)]|=bit(i);return a;}
int comps(const V&a,U s){int c=0;while(s){c++;U q=s&-s;s^=q;while(q){int x=pos(q);q&=q-1;U z=a[x]&s;s^=z;q|=z;}}return c;}
std::vector<Z> arm(int m,int k){std::vector<Z> p(m+1);p[0]=1;for(U s=1;s<bit(m);s++){int last=-1;bool ok=true;for(U z=s;z;z&=z-1){int i=pos(z);if(i-last>k){ok=false;break;}last=i;}if(ok)p[pc(s)]++;}return p;}
struct Stat{std::vector<Z> c,source,witness,ex,pair;};
long long masks=0,systems=0,early=0,tailtests=0,boundarytests=0,switchtests=0,prefixtests=0;
Stat stat(const V&p,bool checkWitness){int n=p.size();V a=adj(p);std::vector<std::vector<std::pair<int,int>>> witness(n);for(int v=0;v<n;v++)for(U z=p[v];z;z&=z-1){int b=pos(z);U aa=p[v]&((bit(b))-1)&~p[b];for(;aa;aa&=aa-1)witness[b].push_back({pos(aa),v});}
Stat q{std::vector<Z>(n+1),std::vector<Z>(n+1),std::vector<Z>(n+1),std::vector<Z>(n+1),std::vector<Z>(n+1)};
for(U s=1;s<bit(n);s++){++masks;int t=pc(s),c=comps(a,s),src=0,wt=0;bool h=false,l=false;int j=0;for(U z=s;z;z&=z-1,++j){int b=pos(z);if(j&&!(p[b]&s)){src++;h|=(j==1);l|=(j==2);for(auto [u,v]:witness[b])if((s&bit(u))&&(s&bit(v))){wt++;break;}}}if(checkWitness)assert(c-1+wt<=src);q.c[t]+=(c==1);q.source[t]+=src;q.witness[t]+=wt;q.ex[t]+=std::max(0,src-(int)h-1);q.pair[t]+=(h&&l);}
return q;}
bool nonclique(const V&p){for(int v=0;v<(int)p.size();v++)for(U z=p[v];z;z&=z-1){int b=pos(z);if((p[v]&(bit(b)-1))&~p[b])return true;}return false;}
int main(){std::mt19937 rng(141);for(int k=2;k<=6;k++)for(int n=k+3;n<=std::min(16,3*k+6);n++){V base=path(n,k);auto b=stat(base,false);auto ar=arm(n-k-3,k);V sw=base;sw[k+1]^=bit(2);sw[k+1]|=bit(0);assert(nonclique(sw));auto z=stat(sw,true);for(int t=1;t<=n;t++)assert(z.c[t]-b.c[t]==(t>=3&&t-3<(int)ar.size()?ar[t-3]:0));switchtests++;
// Random saturated systems, including systems with an early nonclique witness.
for(int trial=0;trial<20;trial++){V p=path(n,k);for(int i=k+1;i<n;i++){std::vector<int> v(i);std::iota(v.begin(),v.end(),0);std::shuffle(v.begin(),v.end(),rng);p[i]=0;for(int a=0;a<k;a++)p[i]|=bit(v[a]);}if(trial%2==0){p[k+1]=sw[k+1];p[k+2]=sw[k+2];}if(!nonclique(p))continue;systems++;V pr(p.begin(),p.begin()+k+3);bool e=nonclique(pr);early+=e;auto q=stat(p,true);for(int t=1;t<=n;t++){assert(q.source[t]==b.source[t]);if(t>=3&&n-t<2*k){assert(q.c[t]-b.c[t]>=q.witness[t]);assert(q.witness[t]>=choose(n-k-3,t-3));tailtests++;}if(e&&t>=3&&n-t==2*k){assert(q.ex[t]>=b.ex[t]);assert(q.pair[t]>=b.pair[t]);assert(q.c[t]-b.c[t]>=ar[t-3]);boundarytests++;}}}
// All single nonclique parent extensions for small prefix; deterministic
// sample of larger prefixes to avoid redundant exhaustive computations.
int N=n-1;for(U Q=0;Q<bit(N);Q++)if(pc(Q)==k){bool non=false;for(U x=Q;x;x&=x-1){int i=pos(x);if(Q&(bit(std::max(0,i-k))-1))non=true;}if(!non)continue;if(n>11&&rng()%100)continue;V p=base;p[n-1]=Q;assert(nonclique(p));auto q=stat(p,true);for(int t=3;t<=n;t++)assert(q.c[t]-b.c[t]>=(t-3<(int)ar.size()?ar[t-3]:0));prefixtests++;}
}
std::cout<<"PASS systems="<<systems<<" early="<<early<<" masks="<<masks<<" tail="<<tailtests<<" refined_boundary="<<boundarytests<<" exact_switches="<<switchtests<<" single_deviations="<<prefixtests<<"\n";
}
