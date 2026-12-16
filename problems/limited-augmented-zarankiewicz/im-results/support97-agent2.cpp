#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <vector>
using U=uint64_t;
using namespace std;
constexpr int N=39;
constexpr U ALL=(1ULL<<N)-1;
int rows[9]={3,5,6,25,97,42,82,76,52};
int holes[N],id[63];
U bit(int a){return 1ULL<<a;}
int pop(U x){return popcount(x);}
int low(U x){return countr_zero(x);}
struct Edge{int a,b;U ends;vector<U>bad;};
vector<Edge>edges;
vector<array<int,N>> perms;
U image(U s,const array<int,N>&p){U r=0;for(;s;s&=s-1)r|=bit(p[low(s)]);return r;}
vector<pair<int,U>> watch[N];
struct State{U s=0,z=0;array<U,N>g;};
long long nodes=0,dead=0,forced=0,leaves=0,nomatch=0,covercuts=0;
int target=18;
void init(State& st){
 int n=0;fill(id,id+63,-1);
 for(int i=0;i<63;i++) if(!(rows[i/7]>>(i%7)&1)){holes[n]=i;id[i]=n++;}assert(n==N);
 auto residual=[&](initializer_list<int> cells,int a,int b){U m=0;for(int x:cells) if(id[x]>=0&&id[x]!=a&&id[x]!=b)m|=bit(id[x]);return m;};
 for(int a=0;a<N;a++)for(int b=a+1;b<N;b++){
  int x=holes[a],y=holes[b],i=x/7,j=x%7,p=y/7,q=y%7;vector<U>f;
  if(i!=p&&j!=q) f.push_back(residual({7*i+q,7*p+j},a,b));
  for(int k=0;k<9;k++)if(k!=i&&k!=p)for(int l=0;l<7;l++)if(l!=j&&l!=q)f.push_back(residual({7*k+l,7*k+j,7*k+q,7*i+l,7*p+l},a,b));
  sort(f.begin(),f.end());if(!f.empty()&&f[0]==0)continue;vector<U>minf;
  for(U x:f){bool ok=true;for(U y:minf)if((x&y)==y){ok=false;break;}if(ok)minf.push_back(x);}
  int e=edges.size();edges.push_back({a,b,bit(a)|bit(b),minf});st.g[a]|=bit(b);st.g[b]|=bit(a);
  for(U r:minf)for(U t=r;t;t&=t-1)watch[low(t)].push_back({e,r});
 }
 // Full S4 action on the four outer points. Map triangle points by the K4 matchings.
 array<int,4> outer={3,4,5,6}; do {
  int cp[7],rp[9];for(int i=0;i<4;i++)cp[i+3]=outer[i];
  int mate=cp[4],start=cp[3];auto cls=[](int a,int b){int x=(a-3)^(b-3);return x-1;};
  for(int k=0;k<3;k++)cp[k]=cls(start,cp[4+k]);
  for(int r=0;r<9;r++){int m=0;for(int j=0;j<7;j++)if(rows[r]>>j&1)m|=1<<cp[j];rp[r]=find(rows,rows+9,m)-rows;assert(rp[r]<9);}
  array<int,N> pi;for(int k=0;k<N;k++){int c=holes[k],a=rp[c/7]*7+cp[c%7];assert(id[a]>=0);pi[k]=id[a];}perms.push_back(pi);
 }while(next_permutation(outer.begin(),outer.end()));
 printf("edges=%zu permutations=%zu\n",edges.size(),perms.size());
}
void forbid(State& st,int a){assert(!(st.s&bit(a)));st.z|=bit(a);for(U t=st.g[a];t;t&=t-1)st.g[low(t)]&=~bit(a);st.g[a]=0;}
void include(State& st,int a){assert(!(st.z&bit(a)));if(st.s&bit(a))return;st.s|=bit(a);for(auto [e,r]:watch[a]){auto& x=edges[e];if((st.g[x.a]&bit(x.b))&&(r&st.s)==r){st.g[x.a]&=~bit(x.b);st.g[x.b]&=~bit(x.a);}}}
bool match(const State& st,U s){if(!s)return true;int a=-1,d=N;for(U t=s;t;t&=t-1){int v=low(t),k=pop(st.g[v]&s);if(k<d){d=k;a=v;}}if(!d)return false;for(U t=st.g[a]&s;t;t&=t-1)if(match(st,s&~(bit(a)|bit(low(t)))))return true;return false;}
// Greedy independent set gives a vertex cover upper bound for matching size.
int cover(const State& st,U a){U t=a;int independent=0;while(t){int v=-1,d=N;for(U q=t;q;q&=q-1){int j=low(q),k=pop(st.g[j]&t);if(k<d){d=k;v=j;if(!d)break;}}t&=~(bit(v)|st.g[v]);independent++;}return pop(a)-independent;}
bool dfs(State st){
 nodes++;if(nodes%1000000==0)fprintf(stderr,"nodes=%lld dead=%lld leaves=%lld cover=%lld\n",nodes,dead,leaves,covercuts);
 // Propagate occupancy using singleton partner and isolated holes; all are necessary.
 bool again=true;while(again){again=false;U allowed=ALL&~st.z;if(pop(st.s)>target||pop(allowed)<target){dead++;return false;}
  U needed=0,used=0;for(U t=allowed;t;t&=t-1){int a=low(t);U g=st.g[a];if(!g){if(st.s&bit(a)){dead++;return false;}forbid(st,a);again=true;}else if((st.s&bit(a))&&pop(g)==1){if(used&g){dead++;return false;}used|=g;needed|=g;}}
  for(U t=needed&~st.s;t;t&=t-1){include(st,low(t));forced++;again=true;}
 }
 if(pop(st.s)==target){leaves++;if(!match(st,st.s)){nomatch++;return false;}printf("witness support:");for(U t=st.s;t;t&=t-1)printf(" %d",holes[low(t)]);puts("");return true;}
 U allowed=ALL&~st.z,avail=allowed&~st.s;
 if(cover(st,allowed)<target/2){covercuts++;return false;}
 // If a chosen endpoint has small partner degree, branch on inclusion of a candidate partner.
 int v=-1,best=1000;
 for(U t=st.s;t;t&=t-1){int a=low(t);U g=st.g[a];if(g&st.s)continue;int d=pop(g);if(d<best){v=low(g);best=d;}}
 // Otherwise select optional hole that is in many residual constraints; favor high impact.
 if(v<0){long bestscore=-1;for(U t=avail;t;t&=t-1){int a=low(t);long score=0;for(auto [e,r]:watch[a]){auto& x=edges[e];if((st.g[x.a]&bit(x.b))&&!(r&st.z)){int d=pop(r&~st.s);score+=d==1?100:d==2?10:1;}}if(score>bestscore){v=a;bestscore=score;}}}
 assert(v>=0&&(avail&bit(v)));U orb=bit(v);
 for(auto& pi:perms){if((orb&bit(pi[v]))==0&&image(st.s,pi)==st.s&&image(st.z,pi)==st.z)orb|=bit(pi[v]);}
 State s2=st;include(s2,v);if(dfs(s2))return true;for(U t=orb;t;t&=t-1)forbid(st,low(t));return dfs(st);
}
int main(int argc,char**argv){if(argc>1)target=2*atoi(argv[1]);State s{};init(s);bool r=dfs(s);printf("target=%d result=%d nodes=%lld dead=%lld leaves=%lld nomatch=%lld forced=%lld cover=%lld\n",target,r,nodes,dead,leaves,nomatch,forced,covercuts);}
