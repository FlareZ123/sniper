// Exact finite certificate for weighted k-union-closed families, k=n-2, n=5..8.
// C++17; no solver, floating-point arithmetic or external libraries.
// Args n, include discrete profile (0/1), optional root-only flag (0/1).
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <functional>
#include <set>
#include <unordered_set>
#include <utility>
#include <vector>
using namespace std;
using U=uint64_t;using I=int64_t;
struct M{array<U,4>w{};bool operator==(M const&o)const{return w==o.w;}bool empty()const{return !(w[0]|w[1]|w[2]|w[3]);}bool get(int i)const{return w[i>>6]>>(i&63)&1;}void put(int i){w[i>>6]|=1ULL<<(i&63);}void del(int i){w[i>>6]&=~(1ULL<<(i&63));}int count()const{int s=0;for(U x:w)s+=__builtin_popcountll(x);return s;}int first()const{for(int i=0;i<4;i++)if(w[i])return 64*i+__builtin_ctzll(w[i]);return -1;}};
M operator&(M const&a,M const&b){M r;for(int i=0;i<4;i++)r.w[i]=a.w[i]&b.w[i];return r;}
M operator-(M const&a,M const&b){M r;for(int i=0;i<4;i++)r.w[i]=a.w[i]&~b.w[i];return r;}
struct Key{M a,m;bool operator==(Key const&o)const{return a==o.a&&m==o.m;}};
struct Hash{size_t operator()(Key const&k)const{U h=0x9e3779b97f4a7c15ULL;for(auto a:{k.a,k.m})for(U x:a.w)h^=x+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);return h;}};
int n,N,p,q,words;M sub[256],sup[256],marks[256][9];int pc[256];I weights[9];vector<array<I,65536>>lut;vector<int> pairs,dirs;
I wt(M const&m){if(p==q)return m.count();I s=0;for(int i=0;i<words;i++){U x=m.w[i];if(!x)continue;for(int k=0;k<4;k++)s+=lut[4*i+k][(x>>(16*k))&65535];}return s;}
int inter(M a){int r=N-1;while(!a.empty()){int t=a.first();a.del(t);r&=t;}return r;}
I score(M const&a,M const&m,int j,int A){int k=pc[j&A];if(!k)return 0;M x=a&sub[A],z=m&sub[A];I s=0;for(int r=0;r<=k;r++){int c=(p+q)*r-p*k;if(c>0)s+=(I)c*wt(x&marks[j][r]);else if(c<0)s+=(I)c*wt(z&marks[j][r]);}return s;}
bool dir_ok(M const&a,M const&m,int j){if(!j)return false;for(int A=N-1;A>0;A--)if(j&A&&score(a,m,j,A)>0)return false;return true;}
bool cert(M const&a,M const&m){for(int j:dirs)if(dir_ok(a,m,j))return true;return false;}
long long nodes=0,passed=0,prune=0,leaves=0,branches=0,maxdepth=0,memo=0;
unordered_set<Key,Hash>seen;
bool go(M a,M m,int depth){nodes++;maxdepth=max(maxdepth,(long long)depth);if(!(m-a).empty()){prune++;return true;}if(!seen.insert({a,m}).second){memo++;return true;}
if(cert(a,m)){passed++;return true;}
int best=-1,nb=1000;M cand;
for(int t:pairs){M s=a&sup[t];if(s.empty()){prune++;return true;}int al=inter(s);if(m.get(al))continue;int cap=inter(m&sup[t]);M poss=s&sub[cap];int k=poss.count();if(!k){prune++;return true;}if(k<nb){best=t;nb=k;cand=poss;}}
if(best>=0){branches++;while(!cand.empty()){int u=cand.first();cand.del(u);M b=a-(sup[best]-sup[u]);M mm=m;mm.put(u);if(!go(b,mm,depth+1))return false;}return true;}
M o=a-m;if(o.empty()){leaves++;printf("FAIL exact family: ");for(int t=0;t<N;t++)if(m.get(t))printf("%d,",t);puts("");return false;}
int t=o.first();M b=a;b.del(t);if(!go(b,m,depth+1))return false;m.put(t);return go(a,m,depth+1);
}
using P=array<int,8>;
// Canonical key under relabelling. Invariant classes (closure size and incoming
// closure-size histogram) restrict permutations only.
P canon(P const&K){vector<pair<vector<int>,int>>v;for(int i=0;i<n;i++){vector<int>x={pc[K[i]]};for(int t=1;t<=n;t++){int s=0;for(int j=0;j<n;j++)if(K[j]>>i&1&&pc[K[j]]==t)s++;x.push_back(s);}v.push_back({x,i});}sort(v.begin(),v.end());vector<pair<int,int>>bs;for(int i=0,j;i<n;i=j){for(j=i+1;j<n&&v[j].first==v[i].first;j++);bs.push_back({i,j});}array<int,8>perm{};for(int i=0;i<n;i++)perm[i]=v[i].second;P best{};best.fill(1000);
function<void(int)>rec=[&](int b){if(b==(int)bs.size()){int map[8];for(int i=0;i<n;i++)map[perm[i]]=i;P k{};for(int i=0;i<n;i++){int t=K[perm[i]],x=0;while(t){int j=__builtin_ctz((unsigned)t);t&=t-1;x|=1<<map[j];}k[i]=x;}best=min(best,k);return;}auto [l,r]=bs[b];do{rec(b+1);}while(next_permutation(perm.begin()+l,perm.begin()+r));};rec(0);return best;}
void prepare(P const&K,M &a,M&m){m.put(0);for(int i=0;i<n;i++)m.put(K[i]);for(int t=0;t<N;t++){bool ok=true;for(int i=0;i<n;i++)if((t>>i&1)&&(t&K[i])!=K[i]){ok=false;break;}if(ok)a.put(t);}}
long long root=0,rootdir=0,rootsub=0,rootun=0,roottrivial=0;set<P>resid;bool do_all=false;
void profile(P const&K){root++;M a,m;prepare(K,a,m);vector<int>ids(n);for(int i=0;i<n;i++)ids[i]=i;sort(ids.begin(),ids.end(),[&](int i,int j){return pc[K[i]]>pc[K[j]];});for(int i:ids)if(dir_ok(a,m,1<<i)){rootdir++;return;}
int missing=0;for(int i=0;i<n;i++)if(pc[K[i]]>1)missing|=1<<i;
if(!missing&&!do_all){roottrivial++;return;}
vector<int>js={missing,(N-1)^missing,N-1};for(int k=n;k>=1;k--){int j=0;for(int i=0;i<n;i++)if(pc[K[i]]==k)j|=1<<i;js.push_back(j);}
for(int j:js)if(pc[j]>1&&dir_ok(a,m,j)){rootsub++;return;}
for(int j=1;j<N;j++)if(pc[j]>1&&dir_ok(a,m,j)){rootsub++;return;}
rootun++;resid.insert(canon(K));}
// All preorders: partition into equivalence classes of positive sizes, ordered
// topologically. Build each principal lower ideal from an arbitrary downset
// of earlier equivalence classes.
void gen(int k,vector<int>&ps){if((int)ps.size()==k){vector<int>sizes;function<void(int,int)>comp=[&](int left,int rem){if(rem==1){sizes.push_back(left);P K{};int group[8],at=0;for(int j=0;j<k;j++){group[j]=((1<<sizes[j])-1)<<at;at+=sizes[j];}at=0;for(int j=0;j<k;j++){int t=0;for(int i=0;i<k;i++)if(ps[j]>>i&1)t|=group[i];for(int i=0;i<sizes[j];i++)K[at++]=t;}profile(K);sizes.pop_back();return;}for(int a=1;a<=left-rem+1;a++){sizes.push_back(a);comp(left-a,rem-1);sizes.pop_back();}};comp(n,k);return;}
int m=ps.size();for(int s=0;s<(1<<m);s++){bool ok=true;for(int i=0;i<m;i++)if((s>>i&1)&&(s&ps[i])!=ps[i]){ok=false;break;}if(ok){ps.push_back(s|(1<<m));gen(k,ps);ps.pop_back();}}}
void init(){N=1<<n;words=(N+63)/64;for(int i=0;i<N;i++)pc[i]=__builtin_popcount((unsigned)i);for(int a=0;a<N;a++)for(int t=0;t<N;t++){if((a&t)==t)sub[a].put(t);if((a&t)==a)sup[a].put(t);marks[a][pc[a&t]].put(t);}for(int i=0;i<N;i++)if(pc[i]==2)pairs.push_back(i);for(int i=0;i<n;i++)dirs.push_back(1<<i);for(int i=1;i<N;i++)if(pc[i]>1)dirs.push_back(i);
for(int r=0;r<=n;r++){I w=1;for(int i=0;i<r;i++)w*=p;for(int i=r;i<n;i++)w*=q;weights[r]=w;}
if(p!=q){lut.resize(4*words);for(int i=0;i<4*words;i++)for(int s=1;s<65536;s++){int b=__builtin_ctz((unsigned)s),t=16*i+b;lut[i][s]=lut[i][s&(s-1)]+(t<N?weights[pc[t]]:0);}}}
int main(int argc,char**argv){n=argc>1?atoi(argv[1]):6;if(n<5||n>8)return 2;p=n<=6?1:3;q=n<=6?1:n-3;if(argc>2)do_all=atoi(argv[2]);init();vector<int>ps;for(int k=1;k<=n;k++){gen(k,ps);printf("root n=%d k=%d total=%lld direct=%lld subset=%lld unresolved=%lld classes=%zu skipped=%lld\n",n,k,root,rootdir,rootsub,rootun,resid.size(),roottrivial);fflush(stdout);}
if(argc>3&&atoi(argv[3])==1){for(P K:resid){for(int i=0;i<n;i++)printf("%d,",K[i]);puts("");}return 0;}
long long totalnodes=0,totalpass=0,totalprune=0,totalmemo=0;int idx=0;for(P K:resid){M a,m;prepare(K,a,m);seen.clear();nodes=passed=prune=leaves=branches=maxdepth=memo=0;bool ok=go(a,m,0);printf("profile %d/%zu ",++idx,resid.size());for(int i=0;i<n;i++)printf("%d,",K[i]);printf(" %s nodes=%lld pass=%lld prune=%lld memo=%lld leaves=%lld pairbranches=%lld depth=%lld\n",ok?"PASS":"FAIL",nodes,passed,prune,memo,leaves,branches,maxdepth);fflush(stdout);if(!ok)return 1;totalnodes+=nodes;totalpass+=passed;totalprune+=prune;totalmemo+=memo;}printf("PASS n=%d p=%d q=%d roots=%lld direct=%lld subset=%lld unresolved=%lld residual_classes=%zu branch_nodes=%lld terminal_certs=%lld contradictions=%lld memo=%lld skipped=%lld\n",n,p,q,root,rootdir,rootsub,rootun,resid.size(),totalnodes,totalpass,totalprune,totalmemo,roottrivial);}
