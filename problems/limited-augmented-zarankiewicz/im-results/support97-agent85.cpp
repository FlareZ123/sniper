#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using U=uint64_t;
U B,H;
struct Pair { U s; int u,v; vector<U> residual; };
vector<Pair> edges;
uint64_t nodes=0, terminals=0, prunes[8]={0};
int target=18;
U bit(int r,int c){return 1ULL<<(7*r+c);}
bool allowed(const Pair&e,U X){for(U f:e.residual)if((f&X)==f)return false;return true;}
// Greedy lower bound on independence number; complement is a vertex cover.
int cover_bound(array<U,63>&adj,U A){int independent=0;U S=A;while(S){int b=-1,k=64;for(U R=S;R;R&=R-1){int u=countr_zero(R);int d=popcount(adj[u]&S);if(d<k){b=u;k=d;if(!k)break;}}++independent;S&=~((1ULL<<b)|adj[b]);}return popcount(A)-independent;}
// Final exact perfect matching on a support (no pair selection before this).
bool match(const array<U,63>&adj,U X){if(!X)return true;int b=-1,k=64;for(U R=X;R;R&=R-1){int u=countr_zero(R);int d=popcount(adj[u]&X);if(d<k){b=u;k=d;if(k<=1)break;}}if(!k)return false;U T=X&~(1ULL<<b);for(U R=adj[b]&T;R;R&=R-1){int u=countr_zero(R);if(match(adj,T&~(1ULL<<u)))return true;}return false;}
// Maintain support X, allowed vertices A, and edge possibilities P.
// A final family gives a perfect matching of exactly 18 cells.
// A root pair and subsequently forced singleton-neighbor pairs are fixed.
// A is the possible set of endpoints not already paired; X is mandatory therein.
// Z is the occupied set of endpoints already paired; R is residual patterns of fixed pairs.
bool dfs(U X,U A,U Z,vector<int> P,vector<U> R){++nodes;
 assert((X&A)==X && (A&Z)==0);
 array<U,63> adj{};
 while(true){
    int need=target-popcount(Z);
    if(popcount(X)>need||popcount(A)<need){prunes[0]++;return false;}
    if(popcount(X)==need)A=X;
    if(popcount(A)==need)X=A;
    U O=X|Z;
    // Fixed-pair residuals yield forbidden individual cells and conflicts.
    U banned=0;vector<U> two;
    for(U f:R){U r=f&~O;if(!r){prunes[3]++;return false;}if(has_single_bit(r))banned|=r;else if(popcount(r)==2)two.push_back(r);}
    if(X&banned){prunes[3]++;return false;}A&=~banned;
    vector<int> Q;Q.reserve(P.size());adj.fill(0);
    for(int p:P){auto&e=edges[p];if((e.s&A)!=e.s||!allowed(e,O))continue;bool ok=true;for(U f:two)if((f&e.s)==f){ok=false;break;}if(!ok)continue;Q.push_back(p);adj[e.u]|=1ULL<<e.v;adj[e.v]|=1ULL<<e.u;}
    P.swap(Q);
    U A2=A;
    int force=-1;
    for(U S=A;S;S&=S-1){int u=countr_zero(S);U v=adj[u];if(!v){if(X>>u&1){prunes[1]++;return false;}A2&=~(1ULL<<u);}else if((X>>u&1)&&has_single_bit(v)){for(int p:P)if(edges[p].s==((1ULL<<u)|v)){force=p;break;}assert(force>=0);break;}}
    if(force>=0){auto&e=edges[force];Z|=e.s;A&=~e.s;X&=~e.s;R.insert(R.end(),e.residual.begin(),e.residual.end());continue;}
    if(A2==A)break;
    A=A2;
 }
 int need=target-popcount(Z);
 if(cover_bound(adj,A)<need/2){prunes[2]++;return false;}
 if(popcount(X)==need){++terminals;bool ok=match(adj,X);if(ok){cout<<"WITNESS "<<(X|Z)<<"\n";}return ok;}
 int b=-1,score=-100000;
 for(U S=A&~X;S;S&=S-1){int u=countr_zero(S);int d=popcount(adj[u]);int t=popcount(adj[u]&X);int q=6*t-d; if(q>score){b=u;score=q;}}
 assert(b>=0);
 U j=1ULL<<b;
 if(dfs(X|j,A,Z,P,R))return true;
 return dfs(X,A&~j,Z,move(P),move(R));
}
int main(int argc,char**argv){if(argc>1)target=2*atoi(argv[1]);assert(target>=2 && target<=38);const int rows[]={3,5,6,25,97,42,82,76,52};B=0;for(int i=0;i<9;i++)B|=(U)rows[i]<<(7*i);H=((1ULL<<63)-1)^B;
 for(int u=0;u<63;u++)for(int v=u+1;v<63;v++){U s=(1ULL<<u)|(1ULL<<v);if((s&B))continue;int i=u/7,j=u%7,p=v/7,q=v%7;vector<U> r;if(i!=p&&j!=q)r.push_back(bit(i,q)|bit(p,j));for(int k=0;k<9;k++)if(k!=i&&k!=p)for(int l=0;l<7;l++)if(l!=j&&l!=q)r.push_back(bit(k,l)|bit(k,j)|bit(k,q)|bit(i,l)|bit(p,l));for(U&f:r)f&=~(B|s);sort(r.begin(),r.end());r.erase(unique(r.begin(),r.end()),r.end());if(r[0]==0)continue;vector<U> f;for(U a:r){bool ok=true;for(U b:f)if((a&b)==b){ok=false;break;}if(ok)f.push_back(a);}edges.push_back({s,u,v,f});}
 vector<int>P(edges.size());for(int i=0;i<(int)edges.size();++i)P[i]=i;cerr<<"pairs "<<edges.size()<<"\n";
 // All 23 root representatives from the complete S4 action, computed independently.
 vector<int> out={3,4,5,6};vector<array<int,63>> aut;
 do {int perm[7]={0,1,2,out[0],out[1],out[2],out[3]};int ms[3][2]={{24,96},{40,80},{72,48}};
   for(int a=0;a<3;++a){int mask=0;for(int j=3;j<7;++j)if(ms[a][0]>>j&1)mask|=1<<perm[j];int k=0;while(k<3&&mask!=ms[k][0]&&mask!=ms[k][1])++k;assert(k<3);perm[a]=k;}
   array<int,63> p{};for(int i=0;i<9;++i){int m=0;for(int j=0;j<7;++j)if(rows[i]>>j&1)m|=1<<perm[j];int k=0;while(k<9&&rows[k]!=m)++k;assert(k<9);for(int j=0;j<7;++j)p[7*i+j]=7*k+perm[j];}aut.push_back(p);
 }while(next_permutation(out.begin(),out.end()));
 vector<bool> seen(edges.size());bool b=false;int reps=0;
 for(int i:P)if(!seen[i]){auto&e=edges[i];for(auto&p:aut){U s=(1ULL<<p[e.u])|(1ULL<<p[e.v]);int j=0;while(j<(int)edges.size()&&edges[j].s!=s)++j;assert(j<(int)edges.size());seen[j]=true;}++reps;
  uint64_t before=nodes; if(dfs(0,H&~e.s,e.s,P,e.residual)){b=true;break;}cerr<<"root "<<reps<<" "<<e.u<<","<<e.v<<" nodes "<<nodes-before<<" terminals "<<terminals<<"\n";
 }assert(b||reps==23);cout<<"result "<<b<<" nodes "<<nodes<<" terminals "<<terminals<<" prunes";for(auto p:prunes)cout<<" "<<p;cout<<"\n";return 0;
}
