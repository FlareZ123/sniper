#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <vector>
#include <unordered_set>
using U=uint64_t;
U bit(int x){return U(1)<<x;}
int pc(U x){return __builtin_popcountll(x);}
int first(U x){return __builtin_ctzll(x);}
int k,M,limit; U sub[64],sup[64],forced; std::vector<int> opt;
uint64_t cnt[65],freecnt[65],greedycnt[65],dfscnt[65],bfscnt[65],failcnt[65],nodes=0,maxnodes=0;
// Exact projection: delete all elements not below any forbidden generator in dual subset order.
// This is an upper ideal in original poset. Every discarded element is allowed and all
// its lower elements are allowed; its singleton can be flipped in arbitrary states.
struct Solver{
 U F,R,goal; int coeff[64],rem[64]; U masks[64]; std::vector<int> labels; std::vector<int> seq;
 std::unordered_set<U> seen;
 int total=0; uint64_t visits=0;
 Solver(U f):F(f){
   R=0; coeff[0]=-1; // coefficient c=-mu; c(0)=-1, recurrence for proper c.
   for(U q=F&~U(1);q;q&=q-1){int s=first(q);int c=0;for(U r=(F&sub[s])&~bit(s);r;r&=r-1)c-=coeff[first(r)];coeff[s]=c;if(!c)R|=F&sub[s];}
   R&=~U(1);goal=R;
   for(U q=R;q;q&=q-1){int s=first(q);if(coeff[s]){labels.push_back(s);masks[s]=sup[s]&R;rem[s]=std::abs(coeff[s]);total+=rem[s];}}
   // Favor smaller positive moves and larger negative moves; negative if feasible.
   std::stable_sort(labels.begin(),labels.end(),[&](int a,int b){if((coeff[a]<0)!=(coeff[b]<0))return coeff[a]<0;return coeff[a]<0 ? pc(masks[a])>pc(masks[b]) : pc(masks[a])<pc(masks[b]);});
 }
 bool legal(U A,int s){return coeff[s]>0 ? !(A&masks[s]) : (A&masks[s])==masks[s];}
 bool greedy(){U A=0;for(int d=0;d<total;d++){int t=-1;for(int s:labels)if(rem[s]&&legal(A,s)){t=s;break;}if(t<0){for(int s:seq)rem[s]++;seq.clear();return false;}--rem[t];A^=masks[t];seq.push_back(t);}assert(A==goal);return true;}
 bool dfs(U A,int d){++visits;if(d==total){assert(A==goal);return true;}if(!seen.insert(A).second)return false;for(int s:labels)if(rem[s]&&legal(A,s)){--rem[s];seq.push_back(s);if(dfs(A^masks[s],d+1))return true;seq.pop_back();++rem[s];}return false;}
 bool replay(){U A=0;int ct[64]={};for(int s:seq){assert(coeff[s]&&legal(A,s));A^=masks[s];ct[s]++;}for(int s:labels)assert(ct[s]==std::abs(coeff[s]));return A==goal;}
 // Arbitrary polarity BFS for small residuals only (not used as negative certificate beyond full exploration).
 bool bfs(){std::vector<U> queue{0};seen.clear();seen.insert(0);for(size_t i=0;i<queue.size();i++){U A=queue[i];if(A==goal)return true;for(int s:labels){U hit=A&masks[s];if(hit&&hit!=masks[s])continue;U B=A^masks[s];if(seen.insert(B).second)queue.push_back(B);}}return false;}
};
void check(U F){int n=pc(F);cnt[n]++;Solver sol(F);if(!sol.R){freecnt[n]++;return;}if(sol.greedy()){assert(sol.replay());greedycnt[n]++;return;}if(sol.dfs(0,0)){assert(sol.replay());dfscnt[n]++;nodes+=sol.visits;maxnodes=std::max(maxnodes,sol.visits);return;}nodes+=sol.visits;maxnodes=std::max(maxnodes,sol.visits);if(sol.bfs()){bfscnt[n]++;return;}failcnt[n]++;std::cerr<<"LOSER "<<k<<" "<<F<<" n="<<n<<" residual="<<pc(sol.R)<<"\n";std::exit(2);}
// All sets in opt are ordered by cardinality. When S is inserted, every intersection
// with a previous selected set is already processed. The intersection with full is S.
void gen(int i,U F){if(pc(F)>limit)return;if(i==(int)opt.size()){check(F);return;}gen(i+1,F);int s=opt[i];for(U q=F;q;q&=q-1){int t=first(q);int v=s&t;if(v!=s&&!(F&bit(v)))return;}gen(i+1,F|bit(s));}
int main(int argc,char**argv){k=argc>1?atoi(argv[1]):5;assert(1<=k&&k<=6);M=1<<k;limit=argc>2?atoi(argv[2]):M;forced=bit(0)|bit(M-1);for(int i=0;i<k;i++)forced|=bit(1<<i);for(int s=0;s<M;s++){for(int t=0;t<M;t++){if((s&t)==t)sub[s]|=bit(t);if((s&t)==s)sup[s]|=bit(t);}if(!(forced&bit(s)))opt.push_back(s);}std::stable_sort(opt.begin(),opt.end(),[](int a,int b){return pc(a)<pc(b);});gen(0,forced);uint64_t sum=0;for(int n=0;n<=M;n++)if(cnt[n]){std::cout<<n<<" "<<cnt[n]<<" "<<freecnt[n]<<" "<<greedycnt[n]<<" "<<dfscnt[n]<<" "<<bfscnt[n]<<" "<<failcnt[n]<<"\n";sum+=cnt[n];}std::cout<<"total "<<sum<<" DFS visits "<<nodes<<" max "<<maxnodes<<"\n";}
