#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
#include <set>
#include <map>
using namespace std;
using Mask=uint64_t; using Rows=array<int,6>; const Mask ALL=~Mask(1);
int pc(Mask x){return __builtin_popcountll(x);}
int first(Mask x){return __builtin_ctzll(x);}
vector<array<int,64>> perms; vector<int> subsets[7]; int binom[64][7]; vector<Mask> seen;
void init(){array<int,6>p={0,1,2,3,4,5};do{array<int,64> f{};for(int x=0;x<64;x++)for(int j=0;j<6;j++)if(x>>j&1)f[x]|=1<<p[j];perms.push_back(f);}while(next_permutation(p.begin(),p.end()));
 for(int x=0;x<64;x++)subsets[pc(x)].push_back(x);
 for(int i=0;i<64;i++){binom[i][0]=1;for(int j=1;j<=6;j++)binom[i][j]=(i?binom[i-1][j]+binom[i-1][j-1]:0);}
 seen.resize((binom[63][6]+63)/64);}
int idx(Mask m){int j=1,z=0;while(m){int x=first(m);m&=m-1;z+=binom[x-1][j++];}assert(j==7);return z;}
Mask rm(const Rows&r){Mask z=0;for(int a:r)z|=Mask(1)<<a;return z;}
void mark(const Rows&r){for(auto &f:perms){Mask m=0;for(int x:r)m|=Mask(1)<<f[x];int z=idx(m);seen[z>>6]|=Mask(1)<<(z&63);}}
using W=array<int,64>;
void wedge(const W&old,W&out,int k,int row){for(int s:subsets[k]){int z=0;for(int q=s&row;q;q&=q-1){int j=__builtin_ctz(q);int t=old[s^(1<<j)];z+=(pc(s>>(j+1))&1)?-t:t;}out[s]=z;}}
array<int,6> cof(const Rows&r,int omitted){W a{},b{};a[0]=1;int k=0;for(int i=0;i<6;i++)if(i!=omitted){wedge(a,b,++k,r[i]);swap(a,b);}array<int,6>c{};for(int j=0;j<6;j++)c[j]=((omitted+j)&1)?-a[63^(1<<j)]:a[63^(1<<j)];return c;}
Mask allowed(const Rows&r){array<array<int,6>,6>C;for(int i=0;i<6;i++)C[i]=cof(r,i);Mask allow=0;for(int x=1;x<64;x++){bool good=true;for(int i=0;i<6;i++){int z=0;for(int q=x;q;q&=q-1)z+=C[i][__builtin_ctz(q)];if(abs(z)==1){good=false;break;}}if(good)allow|=Mask(1)<<x;}return allow;}
template<class F> void bk(const array<Mask,64>& adj,Mask R,Mask P,Mask X,F &callback){if(!(P|X)){callback(R);return;}int u=-1,best=-1;for(Mask s=P|X;s;s&=s-1){int i=first(s),n=pc(P&adj[i]);if(n>best){best=n;u=i;}}for(Mask s=P&~adj[u];s;s&=s-1){int v=first(s);Mask b=Mask(1)<<v;bk(adj,R|b,P&adj[v],X&adj[v],callback);P^=b;X|=b;}}
Mask pairmask(Mask T,Mask doubles){Mask p=doubles;for(Mask s=T;s;s&=s-1){int a=first(s);for(Mask t=s&(s-1);t;t&=t-1){int b=first(t);if(a&b)p|=Mask(1)<<(a&b);}}return p;}
long long hist[64]{},reps[64]{},total=0,cl=0,hit=0;
void process(const Rows&r,int d){Mask m=rm(r);int z=idx(m);if(seen[z>>6]>>(z&63)&1)return;mark(r);reps[d]++;Mask allow=allowed(r);array<Mask,64>adj{};for(int a=1;a<64;a++)for(int b=a+1;b<64;b++)if(!(a&b)||(allow>>(a&b)&1)){adj[a]|=Mask(1)<<b;adj[b]|=Mask(1)<<a;}
 auto cb=[&](Mask T){cl++;Mask P=pairmask(T,T&allow);if((P&m)==m){hit++;cout<<d<<" "<<m<<" "<<allow<<" "<<T<<"\n";}};bk(adj,0,ALL,0,cb);}
Rows r{};W w[7];
void dfs(int k,int lower){if(k==5){auto &a=w[5];int c[6];for(int j=0;j<6;j++)c[j]=((5+j)&1)?-a[63^(1<<j)]:a[63^(1<<j)];for(int x=lower;x<64;x++){int z=0;for(int q=x;q;q&=q-1)z+=c[__builtin_ctz(q)];int d=abs(z);hist[d]++;total++;if(d>1&&(d&1)){r[5]=x;process(r,d);}}return;}
 for(int x=lower;x<=63-(5-k);x++){r[k]=x;wedge(w[k],w[k+1],k+1,x);dfs(k+1,x+1);} }
int main(){init();w[0][0]=1;dfs(0,1);cerr<<"total "<<total<<" expected "<<binom[63][6]<<"\n";assert(total==binom[63][6]);for(int i=0;i<64;i++)if(hist[i])cerr<<"det "<<i<<" count "<<hist[i]<<" reps "<<reps[i]<<"\n";cerr<<"cliques "<<cl<<" hit "<<hit<<"\n";}
