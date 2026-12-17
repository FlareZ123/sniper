// Independent exact two-shore search with lookahead bipartite matching bounds.
// A rank-r partial isomorphism is any r-pair induced partial bijection.
// No full-permutation, same-shore, automorphism, or hash assumption.
#include <algorithm>
#include <array>
#include <atomic>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <mutex>
#include <numeric>
#include <random>
#include <stdexcept>
#include <thread>
#include <vector>
using U=uint64_t;
inline U bit(int a){return U(1)<<a;}
inline int pc(U a){return __builtin_popcountll(a);}
inline int first(U a){return __builtin_ctzll(a);}
inline int pop(U &a){int i=first(a);a&=a-1;return i;}
struct Graph {
 int n; U all; std::array<U,50> a{};
 explicit Graph(int n_):n(n_),all(bit(n_)-1){}
 bool edge(int a0,int b0)const{return (a[a0]&bit(b0))!=0;}
 void check()const{for(int i=0;i<n;++i){if(a[i]&(~all|bit(i)))throw std::runtime_error("invalid row");for(int j=0;j<n;++j)if(edge(i,j)!=edge(j,i))throw std::runtime_error("asymmetric row");}}
};
struct Cell { U l,r; int nl,nr; };
struct State {
 std::array<Cell,50> cs{}; int n=0,capacity=0;
 void add(U l,U r){if(l&&r){int a=pc(l),b=pc(r);if(n>=50)throw std::runtime_error("too many cells");cs[n++]={l,r,a,b};capacity+=std::min(a,b);}}
};
using Pair=std::pair<int,int>;
struct Search {
 const Graph &g; int mode; uint64_t nodes=0,matchingRejects=0,lookahead=0;
 std::vector<Pair> path,witness;
 Search(const Graph &g_,int mode_):g(g_),mode(mode_){}
 bool checkWitness(int rank)const{
  if((int)witness.size()!=rank)return false;
  U l=0,r=0;bool moved=false;
  for(auto [u,v]:witness){if((l&bit(u))||(r&bit(v)))return false;l|=bit(u);r|=bit(v);moved|=u!=v;}
  for(auto [u,v]:witness)for(auto [x,y]:witness)if(g.edge(u,x)!=g.edge(v,y))return false;
  return moved;
 }
 // Capacity INCLUDING the proposed pair: each selected pair in a cell must
 // respect this two-part split. Both endpoints are nonneighbors of themselves;
 // deleting them lowers the sum by precisely one, so test against k, not k-1.
 int pairCap(const State &s,int u,int v,int k){
  ++lookahead; int ub=s.capacity;
  for(int j=0;j<s.n;++j){const auto &c=s.cs[j];int a=pc(c.l&g.a[u]),b=pc(c.r&g.a[v]);
   ub+=std::min(a,b)+std::min(c.nl-a,c.nr-b)-std::min(c.nl,c.nr);
   if(ub<k)return ub;
  }return ub;
 }
 State refine(const State &s,int u,int v)const{
  State q;
  for(int j=0;j<s.n;++j){auto c=s.cs[j];c.l&=~bit(u);c.r&=~bit(v);q.add(c.l&g.a[u],c.r&g.a[v]);q.add(c.l&~g.a[u],c.r&~g.a[v]);}
  return q;
 }
 State omit(const State &s,int i,bool left,int v)const{
  State q;for(int j=0;j<s.n;++j){auto c=s.cs[j];if(j==i){if(left)c.l&=~bit(v);else c.r&=~bit(v);}q.add(c.l,c.r);}return q;
 }
 // Generate a candidate cover by augmenting a bipartite matching and
 // alternating reachability. The pruning result uses the COVER, not the
 // correctness or maximality of the matching algorithm. Every edge is
 // explicitly verified covered; a nonminimal cover only weakens pruning.
 static bool augment(int u,const std::array<U,50>& opts,std::array<int,50>& mate,U &seen){
  for(U b=opts[u]&~seen;b;b=opts[u]&~seen){int v=pop(b);seen|=bit(v);if(mate[v]<0||augment(mate[v],opts,mate,seen)){mate[v]=u;return true;}}
  return false;
 }
 static int certifiedCover(U a,const std::array<U,50> &opts){
  std::array<int,50> mate;mate.fill(-1);U matchedL=0;
  for(U aa=a;aa;){int u=pop(aa);U seen=0;if(augment(u,opts,mate,seen))matchedL|=bit(u);}
  U seenL=a&~matchedL,seenR=0,queue=seenL;
  while(queue){int u=pop(queue);U b=opts[u]&~seenR;seenR|=b;while(b){int v=pop(b),w=mate[v];if(w>=0&&!(seenL&bit(w))){seenL|=bit(w);queue|=bit(w);}}}
  U coverL=a&~seenL,coverR=seenR;
  for(U aa=a&~coverL;aa;){int u=pop(aa);if(opts[u]&~coverR)throw std::runtime_error("invalid vertex cover");}
  // The elementary all-left cover remains a safe fallback.
  return std::min(pc(a),pc(coverL)+pc(coverR));
 }
 bool dfs(const State &s,int k){
  ++nodes;
  if(k==0){witness=path;return true;}
  if(s.capacity<k)return false;
  int fixed=0;for(int i=0;i<s.n;++i)fixed+=pc(s.cs[i].l&s.cs[i].r);
  if(fixed>=k){witness=path;for(int i=0;i<s.n&&k;++i){for(U a=s.cs[i].l&s.cs[i].r;a&&k;--k){int v=pop(a);witness.emplace_back(v,v);}}return true;}
  // Prefer a small cell; then inspect additional small cells with the new
  // matching relaxation. At most one pivot is used for the actual branching.
  int ix[50];std::iota(ix,ix+s.n,0);
  std::sort(ix,ix+s.n,[&](int i,int j){auto a=s.cs[i],b=s.cs[j];return std::make_pair(std::max(a.nl,a.nr),std::min(a.nl,a.nr))<std::make_pair(std::max(b.nl,b.nr),std::min(b.nl,b.nr));});
  int best=-1,pivot=-1,bestcnt=51;bool left=true;U partners=0;int totalCap=s.capacity;
  int checked=0;
  for(int h=0;h<s.n;++h){int i=ix[h];const auto &c=s.cs[i];bool l=c.nl<=c.nr;U a=l?c.l:c.r,b=l?c.r:c.l;
   // Mode 0: a distinct simple pivot branch, no matching lookahead across a
   // cell. Mode 1: complete candidate tests and matching on selected cells.
   bool whole=mode>0 && std::max(c.nl,c.nr)<=7 && (checked<3 || (s.capacity==k && bestcnt<=1));
   if(h>0&&!whole)break;
   if(!whole){
    // Select a pivot with maximal aggregate minority split, then test all
    // partners. This score affects ordering only.
    int score=-1;for(U aa=a;aa;){int u=pop(aa),v=0;for(int j=0;j<s.n;++j){auto d=s.cs[j];U shore=l?d.l:d.r;int q=pc(shore&g.a[u]);v+=std::min(q,pc(shore)-q);}if(v>score){score=v;pivot=u;}}
    best=i;left=l;partners=0;for(U bb=b;bb;){int v=pop(bb);if(pairCap(s,l?pivot:v,l?v:pivot,k)>=k)partners|=bit(v);}bestcnt=pc(partners);break;
   }
   ++checked;std::array<U,50> opts{};U aa=a;
   while(aa){int u=pop(aa);for(U bb=b;bb;){int v=pop(bb);if(pairCap(s,l?u:v,l?v:u,k)>=k)opts[u]|=bit(v);}
    int cnt=pc(opts[u]);if(cnt<bestcnt){best=i;left=l;pivot=u;partners=opts[u];bestcnt=cnt;}
   }
   totalCap-=std::min(c.nl,c.nr)-certifiedCover(a,opts);
   if(totalCap<k){++matchingRejects;return false;}
   if(bestcnt==0)break;
   if(s.capacity==k&&bestcnt==1)break; // forced partner is enough for branching
  }
  if(best<0||pivot<0)throw std::runtime_error("no pivot");
  // Try the diagonal first, then all remaining possible partners. The moved
  // seed is already in path; diagonal additions never erase that condition.
  if(partners&bit(pivot)){
    partners&=~bit(pivot);path.emplace_back(pivot,pivot);bool yes=dfs(refine(s,pivot,pivot),k-1);path.pop_back();if(yes)return true;
  }
  while(partners){int v=pop(partners),u=left?pivot:v,w=left?v:pivot;path.emplace_back(u,w);bool yes=dfs(refine(s,u,w),k-1);path.pop_back();if(yes)return true;}
  // A pivot on the smaller side lowers the elementary capacity by 1 if
  // omitted. When that capacity exactly equals k, omission is impossible.
  if(s.capacity>k&&dfs(omit(s,best,left,pivot),k))return true;
  return false;
 }
 bool seed(int a,int b,int rank){
  State s;
  for(int i=0;i<a;++i)if(g.edge(a,i)==g.edge(b,i))s.add(bit(i),bit(i));
  U high=g.all&~(bit(a)-1);U l=high&~bit(a),r=high&~bit(b);
  s.add(l&g.a[a],r&g.a[b]);s.add(l&~g.a[a],r&~g.a[b]);path={{a,b}};
  bool yes=dfs(s,rank-1);if(yes&&!checkWitness(rank))throw std::runtime_error("invalid witness");return yes;
 }
};
// Tiny literal brute force reference: choose r distinct source vertices in
// increasing order, then all injective images; no canonical moved seed.
bool brute(const Graph &g,int a,U used,std::vector<Pair>& p,int r,bool moved){
 if((int)p.size()==r)return moved;
 if(g.n-a<r-(int)p.size())return false;
 if(brute(g,a+1,used,p,r,moved))return true;
 for(int b=0;b<g.n;++b)if(!(used&bit(b))){bool ok=true;for(auto [u,v]:p)if(g.edge(a,u)!=g.edge(b,v)){ok=false;break;}if(ok){p.emplace_back(a,b);if(brute(g,a+1,used|bit(b),p,r,moved||a!=b))return true;p.pop_back();}}
 return false;
}
void selftest(){
 std::mt19937_64 rng(470821);int tests=0;
 for(int n=2;n<=7;++n)for(int j=0;j<100;++j){Graph g(n);for(int a=0;a<n;++a)for(int b=a+1;b<n;++b)if(rng()&1){g.a[a]|=bit(b);g.a[b]|=bit(a);}g.check();
  for(int r=2;r<=n;++r){std::vector<Pair> p;bool ref=brute(g,0,0,p,r,false);for(int mode=0;mode<=1;++mode){Search s(g,mode);bool yes=false;for(int a=0;a<n&&!yes;++a)for(int b=a+1;b<n&&!yes;++b)yes=s.seed(a,b,r);if(yes!=ref)throw std::runtime_error("selftest disagrees with literal brute force");++tests;}}
 }
 std::cout<<"SELFTEST PASS "<<tests<<" rank decisions\n";
}
int main(int argc,char **argv){
 if(argc==2&&std::string(argv[1])=="selftest"){selftest();return 0;}
 if(argc!=7){std::cerr<<"usage: matching47 graph.dat rank seed_lo seed_hi mode threads\n";return 1;}
 Graph g(50);std::ifstream in(argv[1]);for(int i=0;i<50;++i)if(!(in>>g.a[i]))throw std::runtime_error("bad input");std::string extra;if(in>>extra)throw std::runtime_error("extra input");g.check();for(int i=0;i<50;++i){if(pc(g.a[i])!=21)throw std::runtime_error("degree");for(int j=i+1;j<50;++j)if(pc(g.a[i]&g.a[j])!=9-g.edge(i,j)||pc((g.a[i]^g.a[j])&~(bit(i)|bit(j)))!=24)throw std::runtime_error("SRG pair");}
 int rank=std::stoi(argv[2]),lo=std::stoi(argv[3]),hi=std::stoi(argv[4]),mode=std::stoi(argv[5]),nt=std::stoi(argv[6]);
 std::vector<Pair> seeds;for(int i=0;i<50;++i)for(int j=i+1;j<50;++j)seeds.emplace_back(i,j);
 if(rank<2||rank>50||lo<0||lo>=hi||hi>1225||(mode!=0&&mode!=1)||nt<1||nt>16)return 1;
 std::atomic<int> next{lo},done{0};std::atomic<bool> found{false};std::atomic<uint64_t> allNodes{0},allRejects{0},allLookahead{0};std::mutex out;
 auto work=[&](){while(!found){int i=next.fetch_add(1);if(i>=hi)return;auto [a,b]=seeds[i];Search s(g,mode);auto start=std::chrono::steady_clock::now();bool yes=s.seed(a,b,rank);double sec=std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count();std::lock_guard<std::mutex> guard(out);allNodes+=s.nodes;allRejects+=s.matchingRejects;allLookahead+=s.lookahead;++done;
  if(yes){found=true;std::cout<<"WITNESS "<<i;for(auto [u,v]:s.witness)std::cout<<" "<<u<<":"<<v;std::cout<<std::endl;}
  else std::cout<<"SAFE "<<i<<" "<<a<<":"<<b<<" nodes="<<s.nodes<<" matching_rejects="<<s.matchingRejects<<" lookahead="<<s.lookahead<<" seconds="<<sec<<std::endl;
 }};
 std::vector<std::thread> threads;for(int j=0;j<nt;++j)threads.emplace_back(work);for(auto &t:threads)t.join();if(found)return 2;if(done!=hi-lo)return 3;
 std::cout<<"PASS rank="<<rank<<" range="<<lo<<","<<hi<<" seeds="<<done<<" nodes="<<allNodes<<" matching_rejects="<<allRejects<<" lookahead="<<allLookahead<<std::endl;
}
