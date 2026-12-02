// Independent row-subset enumeration and sequential white-set feasibility.
// g++ -O3 -std=c++17 independent_two_chain.cpp -o check && ./check 7 15
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using U=uint32_t; using C=uint64_t;
int n,r,s; U full, adj[20], closed[20]; C graphs, dominating, feasible, maximal, pairs;
int idx(U b){return __builtin_ctz(b);} U low(U b){return b&-b;} bool single(U b){return b && !(b&(b-1));}
// Sequential white deletion. A nonempty terminal remainder is a fort.
bool clears(U w){while(w){bool found=false;for(U b=full^w;b;b&=b-1){U t=adj[idx(b)]&w;if(single(t)){w^=t;found=true;break;}}if(!found)return false;}return true;}
void check(U w){++dominating;if(!clears(w))return;++feasible;for(U b=full^w;b;b&=b-1)if(clears(w|low(b)))return;++maximal;std::cerr<<"COUNTEREXAMPLE n="<<n<<" r="<<r<<" white="<<w<<" adj:";for(int i=0;i<n;++i)std::cerr<<' '<<adj[i];std::cerr<<'\n';std::exit(1);}
// Every dominating set of cardinality 2 or 3 contains a vertex from the
// closed neighbourhood of a minimum-degree pivot. Partition choices by
// their smallest such vertex; choose remaining elements in increasing
// order from vertices not forbidden by that partition. For each first
// and second choice, intersect closed neighbourhoods of undominated vertices
// to obtain precisely the possible third vertices.
void inspect(){++graphs;int p=0;for(int i=0;i<n;++i){closed[i]=adj[i]|(1u<<i);if(__builtin_popcount(adj[i])<__builtin_popcount(adj[p]))p=i;}U forbidden=0;for(U a=closed[p];a;a&=a-1){U aa=low(a);int i=idx(aa);for(U b=full&~(aa|forbidden);b;b&=b-1){U bb=low(b);int j=idx(bb);U cover=closed[i]|closed[j], w=aa|bb;if(cover==full){++pairs;check(w);}U candidates=(full&~((bb<<1)-1))&~(aa|forbidden);for(U missing=full^cover;missing&&candidates;missing&=missing-1)candidates&=closed[idx(missing)];for(U c=candidates;c;c&=c-1)check(w|low(c));}forbidden|=aa;}}
void edge(int i,int j){adj[i]^=1u<<j;adj[j]^=1u<<i;}
// A row may be empty or have any nonempty subset of columns >= previous
// maximum. Exactly one recursion leaf per monotone edge subset.
void rows(int i,int prev,bool any){if(i==r){if(any)inspect();return;}rows(i+1,prev,any);U allowed=((1u<<s)-1)&~((1u<<prev)-1);for(U x=allowed;x;x=(x-1)&allowed){for(U a=x;a;a&=a-1)edge(i,r+idx(a));rows(i+1,31-__builtin_clz(x),true);for(U a=x;a;a&=a-1)edge(i,r+idx(a));}}
// Independent count via row-state recurrence (number of possible continuations
// including the empty edge set). A nonempty row whose maximum is j has
// 2^(j-prev) choices; empty leaves previous maximum unchanged.
C count(int R,int S){std::vector<C> d(S,1),e(S);for(int i=0;i<R;++i){for(int p=0;p<S;++p){e[p]=d[p];for(int j=p;j<S;++j)e[p]+=(1ull<<(j-p))*d[j];}d.swap(e);}return d[0]-1;}
int main(int argc,char**argv){int lo=argc>1?std::atoi(argv[1]):7,hi=argc>2?std::atoi(argv[2]):15;assert(lo>=3&&hi<=19);C total=0;for(n=lo;n<=hi;++n){full=(1u<<n)-1;graphs=dominating=feasible=maximal=pairs=0;C predicted=0;for(r=1;r<=n/2;++r){s=n-r;std::fill(adj,adj+n,0);for(int i=0;i<r-1;++i)edge(i,i+1);for(int j=r;j<n-1;++j)edge(j,j+1);C old=graphs;rows(0,0,false);C expect=count(r,s);assert(graphs-old==expect);predicted+=expect;}assert(graphs==predicted&&maximal==0);total+=graphs;std::cout<<n<<" representations="<<graphs<<" dominating_pairs="<<pairs<<" dominating_pairs_or_triples="<<dominating<<" feasible="<<feasible<<" maximal="<<maximal<<std::endl;}std::cout<<"TOTAL "<<total<<std::endl;}
