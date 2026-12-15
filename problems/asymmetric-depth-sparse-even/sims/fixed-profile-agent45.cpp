// Exact fixed-profile verifier for the second SRG(50,21,8,9) matrix.
// This is a separate decomposition by maximal compatible fixed set, not the
// original unrestricted bidomain decision. It never allows a diagonal move.
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <map>
#include <unordered_set>
#include <vector>
using U=uint64_t;
constexpr int N=50,P=N*(N-1)/2,B=(P+63)/64,RANK=27;
constexpr U ALL=(U(1)<<N)-1;
using Bits=std::array<U,B>;
std::array<U,N>A;
std::array<U,P>masks,endpts;
std::array<Bits,N> supports{};
int pc(U x){return __builtin_popcountll(x);} int first(U x){return __builtin_ctzll(x);} U bit(int i){return U(1)<<i;}
[[noreturn]] void fail(const char*s){std::cerr<<s<<'\n';std::exit(1);}
struct Cell{U l,r;};
struct Cells{std::array<Cell,N> c;int n=0;
 void add(U l,U r){if(!l||!r)return;
  if(pc(l)==1)r&=~l;if(!r)return;
  if(pc(r)==1)l&=~r;if(!l)return;
  if(n==N)fail("cell capacity");c[n++]={l,r};
 }
 int capacity()const{int s=0;for(int i=0;i<n;i++)s+=std::min(pc(c[i].l),pc(c[i].r));return s;}
};
Cells refine(const Cells& cells,int a,int b){Cells next;for(int i=0;i<cells.n;i++){
 U l=cells.c[i].l&~bit(a),r=cells.c[i].r&~bit(b);
 next.add(l&A[a],r&A[b]);next.add(l&~A[a],r&~A[b]);
 }return next;}
uint64_t nodes=0, calls=0, qualified=0, pruned=0, examined=0;
std::vector<std::pair<int,int>>path,witness;
bool dfs(const Cells&cells,int k){
 ++nodes;if(k==0){witness=path;return true;}
 int bound=0,best=-1,cost=N+1,score=N+1;
 for(int i=0;i<cells.n;i++){
  int a=pc(cells.c[i].l),b=pc(cells.c[i].r);bound+=std::min(a,b);
  int c=std::max(a,b),s=std::min(a,b);if(c<cost||(c==cost&&s<score)){best=i;cost=c;score=s;}
 }
 if(bound<k)return false;if(best<0)fail("empty branch");
 Cell c=cells.c[best];bool left=pc(c.l)<=pc(c.r);
 U pivotset=left?c.l:c.r, others=left?c.r:c.l;
 int pivot=-1,bestsplit=-1;
 for(U t=pivotset;t;t&=t-1){int u=first(t),sc=0;
  for(int i=0;i<cells.n;i++){U side=left?cells.c[i].l:cells.c[i].r;sc+=std::min(pc(side&A[u]),pc(side&~A[u]));}
  if(sc>bestsplit){pivot=u;bestsplit=sc;}
 }
 if(pivot<0)fail("no pivot");
 for(U t=others&~bit(pivot);t;t&=t-1){int v=first(t),a=left?pivot:v,b=left?v:pivot;
  Cells next=refine(cells,a,b);if(next.capacity()<k-1)continue;
  path.push_back({a,b});bool good=dfs(next,k-1);path.pop_back();if(good)return true;
 }
 if(bound>k){Cells next;for(int i=0;i<cells.n;i++){U l=cells.c[i].l,r=cells.c[i].r;
   if(i==best){if(left)l&=~bit(pivot);else r&=~bit(pivot);}next.add(l,r);
  }if(dfs(next,k))return true;}
 return false;
}
void validate_witness(U F,int k){
 if((int)witness.size()!=k)fail("bad witness length");U l=F,r=F;
 for(auto [a,b]:witness){if(a==b||(l&bit(a))||(r&bit(b)))fail("not off-diagonal injection");l|=bit(a);r|=bit(b);if((A[a]^A[b])&F)fail("fixed incompatibility");}
 for(auto [a,b]:witness)for(auto [c,d]:witness)if(bool(A[a]&bit(c))!=bool(A[b]&bit(d)))fail("edge incompatibility");
 std::cout<<"WITNESS F="<<F;for(auto [a,b]:witness)std::cout<<' '<<a<<":"<<b;std::cout<<'\n';std::exit(2);
}
Cells groups(U F){Cells g;g.add(ALL&~F,ALL&~F);
 for(U t=F;t;t&=t-1){int v=first(t);Cells h;for(int i=0;i<g.n;i++){U c=g.c[i].l; // groups have identical shores
  h.add(c&A[v],c&A[v]);h.add(c&~A[v],c&~A[v]);}g=h;}
 return g;
}
U closure(const Cells&g,U F){U cl=ALL;for(int i=0;i<g.n;i++){
 U c=g.c[i].l;for(U t=c;t;t&=t-1){int a=first(t);for(U q=t&(t-1);q;q&=q-1){int b=first(q);cl&=~(bit(a)|bit(b)|(A[a]^A[b]));if(cl==F)return cl;}}}
 return cl;
}
// With fixed vertices F, all moves stay inside these equal-signature classes.
// An optional least-moved-endpoint seed eliminates inversion symmetry.
bool moved_search(U F,const Cells&g,int k,bool seed){
 path.clear();if(!seed)return dfs(g,k);
 for(int a=0;a<N;a++)if(!(F&bit(a))){U upper=ALL&~(bit(a)-1);Cells h;
  U targets=0;for(int i=0;i<g.n;i++){U c=g.c[i].l&upper;h.add(c,c);if(c&bit(a))targets=c&~bit(a);}
  if(h.capacity()<k)break; // decreasing upper mask, so later capacities cannot grow
  for(U t=targets;t;t&=t-1){int b=first(t);Cells j=refine(h,a,b);if(j.capacity()<k-1)continue;
   path={{a,b}};if(dfs(j,k-1))return true;
  }
 }
 return false;
}
void check(U F,const Cells&g,bool seed=false){int k=RANK-pc(F);if(k<=0||g.capacity()<k)fail("bad qualified closure");++qualified;
 if(moved_search(F,g,k,seed))validate_witness(F,k);
}
int target=6;
// Close-by-One on attributes (= fixed vertices). The extent is the pair masks
// containing F. Both its cardinality and endpoint union decrease on descent.
void cbo(const Bits&E,U F,int next){
 ++calls;
 if(pc(F)==target){++examined;Cells g=groups(F);if(g.capacity()>=RANK-target)check(F,g);return;}
 for(int v=next;v<N;v++)if(!(F&bit(v))){
  Bits G{};int cnt=0;for(int b=0;b<B;b++){G[b]=E[b]&supports[v][b];cnt+=pc(G[b]);}
  if(2*cnt<RANK-target){++pruned;continue;}
  U cl=ALL,M=0;for(int b=0;b<B;b++){for(U w=G[b];w;w&=w-1){int p=b*64+first(w);cl&=masks[p];M|=endpts[p];}}
  if(pc(M)<RANK-target||pc(cl)>target){++pruned;continue;}
  if((cl&~F)&(bit(v)-1))continue;
  cbo(G,cl,v+1);
 }
}
// For very small F, direct subset generation is cheaper than CbO.
void direct(U F,int next,int remaining,int lo,int hi,bool seed){
 if(remaining==0){++examined;Cells g=groups(F);if(g.capacity()<RANK-target)return;
  if(closure(g,F)!=F)return;check(F,g,seed);return;}
 for(int v=next;v<=N-remaining;v++){if(F==0&&(v<lo||v>=hi))continue;direct(F|bit(v),v+1,remaining-1,lo,hi,seed);}
}
// Enumerate all intersections of one or more agreement masks of size >=10.
// Since intersection only removes vertices, discarding smaller masks is safe.
void large(){std::unordered_set<U>seen;std::vector<U>queue;std::map<int,uint64_t>hist;std::map<int,int>maxsize;
 for(U f:masks)if(pc(f)>=10&&seen.insert(f).second)queue.push_back(f);
 for(size_t q=0;q<queue.size();q++){U F=queue[q],M=0;int f=pc(F);++hist[f];
  for(int i=0;i<P;i++){U g=F&masks[i];if(g==F)M|=endpts[i];else if(pc(g)>=10&&seen.insert(g).second)queue.push_back(g);}
  maxsize[f]=std::max(maxsize[f],pc(M));if(f+pc(M)>=RANK){Cells g=groups(F);check(F,g);}
 }
 examined=queue.size();for(auto [f,c]:hist)std::cout<<"f="<<f<<" closed="<<c<<" maxMovable="<<maxsize[f]<<'\n';
}
void init(const char*filename){std::ifstream in(filename);for(auto&x:A)if(!(in>>x))fail("read graph");U extra;if(in>>extra)fail("extra data");
 int p=0;for(int i=0;i<N;i++){if((A[i]&~ALL)||(A[i]&bit(i))||pc(A[i])!=21)fail("invalid row");for(int j=i+1;j<N;j++,p++){
  if(bool(A[i]&bit(j))!=bool(A[j]&bit(i)))fail("asymmetry");if(pc(A[i]&A[j])!=9-int(bool(A[i]&bit(j))))fail("SRG common neighbors");
  U z=bit(i)|bit(j);endpts[p]=z;masks[p]=ALL&~(z|(A[i]^A[j]));if(pc(masks[p])!=24)fail("pair agreement");
  for(int v=0;v<N;v++)if(masks[p]&bit(v))supports[v][p/64]|=bit(p%64);
 }}if(p!=P)fail("pair coverage");}
int main(int argc,char**argv){if(argc<3)fail("usage: fixed-profile graph.dat large|cbo|direct [f] [lo hi] [seed]");init(argv[1]);std::string mode=argv[2];
 if(mode=="large"){if(argc!=3)fail("large arguments");large();}
 else if(mode=="cbo"){if(argc!=4)fail("cbo arguments");target=atoi(argv[3]);if(target<6||target>9)fail("cbo f range");Bits E{};U F=ALL;for(int p=0;p<P;p++){E[p/64]|=bit(p%64);F&=masks[p];}if(F)fail("initial closure");cbo(E,F,0);}
 else if(mode=="direct"){if(argc!=7)fail("direct arguments");target=atoi(argv[3]);int lo=atoi(argv[4]),hi=atoi(argv[5]);bool seed=atoi(argv[6]);if(target<0||target>5||lo<0||hi>N||lo>=hi||(target==0&&(lo!=0||hi!=N)))fail("direct range");direct(0,0,target,lo,hi,seed);}
 else fail("unknown mode");
 std::cout<<"PASS mode="<<mode<<" f="<<target<<" examined="<<examined<<" calls="<<calls<<" qualified="<<qualified<<" pruned="<<pruned<<" exact_nodes="<<nodes<<'\n';
}
