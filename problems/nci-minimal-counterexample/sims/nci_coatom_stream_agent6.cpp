#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <unordered_set>
#include <vector>
using U=uint64_t;using Code=__uint128_t;
U bit(int x){return U(1)<<x;}
int pc(U x){return __builtin_popcountll(x);}
int first(U x){return __builtin_ctzll(x);}
struct Hash{size_t operator()(Code x)const {U lo=x,hi=x>>64;lo^=hi+0x9e3779b97f4a7c15ULL+(lo<<6)+(lo>>2);lo^=lo>>30;lo*=0xbf58476d1ce4e5b9ULL;lo^=lo>>27;lo*=0x94d049bb133111ebULL;return lo^(lo>>31);}};
int k,N,r,maxr;
uint64_t pruned[65];
uint64_t ct[65],freecnt[65],greedycnt[65],dfscnt[65],bfscnt[65],visits=0,maxvisits=0;
// Each residual state is represented by bits of actual closed-set indices, not masks of atoms.
struct Solver{
 U R=0,goal; int n,coeff[64],rem[64]; U masks[64],lower[64];std::vector<int> labels,seq;
 std::unordered_set<U> seen;
 int total=0;uint64_t nodes=0;
 Solver(const std::vector<U>& rows){
   std::vector<U> F{0,(bit(k)-1)};for(int a=0;a<k;a++)F.push_back(bit(a));F.insert(F.end(),rows.begin(),rows.end());std::sort(F.begin(),F.end());assert(std::adjacent_find(F.begin(),F.end())==F.end());n=F.size();assert(n<64);coeff[0]=-1;
   for(int i=1;i<n;i++){int c=0;lower[i]=bit(i);for(int j=0;j<i;j++)if((F[i]&F[j])==F[j]){c-=coeff[j];lower[i]|=bit(j);}coeff[i]=c;if(!c)R|=lower[i];}
   R&=~U(1);goal=R;
   for(U q=R;q;q&=q-1){int s=first(q);if(coeff[s]){labels.push_back(s);masks[s]=0;for(U u=R;u;u&=u-1){int t=first(u);if((F[t]&F[s])==F[s])masks[s]|=bit(t);}rem[s]=std::abs(coeff[s]);total+=rem[s];}}
   std::stable_sort(labels.begin(),labels.end(),[&](int a,int b){if((coeff[a]<0)!=(coeff[b]<0))return coeff[a]<0;return coeff[a]<0 ? pc(masks[a])>pc(masks[b]) : pc(masks[a])<pc(masks[b]);});
 }
 bool legal(U A,int s){return coeff[s]>0 ? !(A&masks[s]) : (A&masks[s])==masks[s];}
 bool greedy(){U A=0;for(int d=0;d<total;d++){int t=-1;for(int s:labels)if(rem[s]&&legal(A,s)){t=s;break;}if(t<0){for(int s:seq)rem[s]++;seq.clear();return false;}--rem[t];A^=masks[t];seq.push_back(t);}assert(A==goal);return true;}
 bool dfs(U A,int d){++nodes;if(d==total){assert(A==goal);return true;}if(!seen.insert(A).second)return false;for(int s:labels)if(rem[s]&&legal(A,s)){--rem[s];seq.push_back(s);if(dfs(A^masks[s],d+1))return true;seq.pop_back();++rem[s];}return false;}
 bool replay(){U A=0;int ct[64]={};for(int s:seq){assert(coeff[s]&&legal(A,s));A^=masks[s];ct[s]++;}for(int s:labels)assert(ct[s]==std::abs(coeff[s]));return A==goal;}
 bool bfs(){std::vector<U> queue{0};seen.clear();seen.insert(0);for(size_t i=0;i<queue.size();i++){U A=queue[i];if(A==goal)return true;for(int s:labels){U hit=A&masks[s];if(hit&&hit!=masks[s])continue;U B=A^masks[s];if(seen.insert(B).second)queue.push_back(B);}}return false;}
};
void check(const std::vector<U>& rows){int n=rows.size()+k+2;ct[n]++;Solver sol(rows);if(!sol.R){freecnt[n]++;return;}if(n==N&&pc(sol.R)<n-2){pruned[n]++;return;}if(sol.greedy()){assert(sol.replay());greedycnt[n]++;return;}if(sol.dfs(0,0)){assert(sol.replay());dfscnt[n]++;visits+=sol.nodes;maxvisits=std::max(maxvisits,sol.nodes);return;}visits+=sol.nodes;maxvisits=std::max(maxvisits,sol.nodes);if(sol.bfs()){bfscnt[n]++;return;}std::cerr<<"LOSER k="<<k<<" n="<<n<<" rows";for(U x:rows)std::cerr<<" "<<x;std::cerr<<" residual="<<pc(sol.R)<<"\n";std::exit(2);}
// Canonical exact key: sorted column incidence patterns, minimized over all row orders
// respecting the invariant row colors obtained by deterministic pair-intersection refinement.
struct Canon{
 int l;const std::vector<U>& rows;int col[32],color[16],sz[16],inter[16][16],perm[16],idx[16];Code best;bool has=false;
 Canon(const std::vector<U>& a):l(a.size()),rows(a){assert(l<=15&&k<=31&&l*k<=128);for(int i=0;i<l;i++){sz[i]=color[i]=pc(a[i]);for(int j=0;j<l;j++)inter[i][j]=pc(a[i]&a[j]);}for(int j=0;j<k;j++){col[j]=0;for(int i=0;i<l;i++)if(a[i]&bit(j))col[j]|=1<<i;}}
 void refine(){
   int oldcount=-1;while(true){std::vector<std::pair<std::vector<int>,int>> sig;for(int i=0;i<l;i++){std::vector<int> s{color[i]};std::vector<int> t;for(int j=0;j<l;j++)if(i!=j)t.push_back(color[j]*32+inter[i][j]);std::sort(t.begin(),t.end());s.insert(s.end(),t.begin(),t.end());sig.push_back({s,i});}std::sort(sig.begin(),sig.end());int c=-1;for(int z=0;z<l;z++){if(!z||sig[z].first!=sig[z-1].first)c++;color[sig[z].second]=c;idx[z]=sig[z].second;}if(c+1==oldcount||c+1==l)break;oldcount=c+1;}
 }
 void get(int p){if(p==l){int v[32];for(int j=0;j<k;j++){int x=0;for(int i=0;i<l;i++)if(col[j]&(1<<perm[i]))x|=1<<i;v[j]=x;}std::sort(v,v+k);Code c=0;for(int j=k-1;j>=0;j--)c=(c<<l)|v[j];if(!has||c<best){best=c;has=true;}return;}int e=p;while(e<l&&color[idx[e]]==color[idx[p]])e++;std::sort(idx+p,idx+e);do{for(int j=p;j<e;j++)perm[j]=idx[j];get(e);}while(std::next_permutation(idx+p,idx+e));}
 Code run(){if(!l)return 0;refine();get(0);assert(has);return best;}
};
std::vector<U> decode(Code key,int l){std::vector<U> rows(l);for(int j=0;j<k;j++){int c=key&((1<<l)-1);key>>=l;for(int i=0;i<l;i++)if(c&(1<<i))rows[i]|=bit(j);}assert(key==0);return rows;}
// In a partial system, atoms with identical membership patterns are twins.
// A new row is represented by the number chosen from each twin class. Any subset
// is twin-permutation-equivalent to exactly one candidate before additional row automorphisms.
struct Extend{
 const std::vector<U>& rows;std::unordered_set<Code,Hash>& next;
 std::vector<U> twin;std::vector<std::vector<U>> choices;int minsz;std::vector<int> remaining;
 Extend(const std::vector<U>& a,std::unordered_set<Code,Hash>& n):rows(a),next(n){
  std::map<int,U> groups;for(int j=0;j<k;j++){int c=0;for(int i=0;i<(int)a.size();i++)if(a[i]&bit(j))c|=1<<i;groups[c]|=bit(j);}for(auto [c,S]:groups){twin.push_back(S);std::vector<U> x{0};U y=0;for(U q=S;q;q&=q-1){y|=bit(first(q));x.push_back(y);}choices.push_back(x);}remaining.resize(twin.size()+1);for(int i=(int)twin.size()-1;i>=0;i--)remaining[i]=remaining[i+1]+pc(twin[i]);minsz=2;for(U A:a)minsz=std::max(minsz,pc(A));
 }
 void add(U S,int size){if(size<minsz||size>=k)return;for(U A:rows){if(A==S)return;U V=A&S;if(pc(V)<=1||V==A)continue;if(std::find(rows.begin(),rows.end(),V)==rows.end())return;}std::vector<U> a=rows;a.push_back(S);if(r+1==maxr)check(a);else next.insert(Canon(a).run());}
 void gen(int i,U S,int size){if(size>=k||size+remaining[i]<minsz)return;if(i==(int)twin.size()){add(S,size);return;}int j=0;for(U x:choices[i])gen(i+1,S|x,size+j++);}
};
int main(int argc,char**argv){k=argc>1?atoi(argv[1]):7;N=argc>2?atoi(argv[2]):16;assert(k>=2&&k<=30&&N>=k+2&&N<64);maxr=std::min(N-k-2,(1<<std::min(k,20))-k-2);assert(maxr<=15&&maxr*k<=128);std::unordered_set<Code,Hash> cur{0};auto start=std::chrono::steady_clock::now();for(r=0;r<=maxr;r++){std::unordered_set<Code,Hash> next;for(Code c:cur){auto rows=decode(c,r);if(r==maxr){if(maxr==0)check(rows);break;}if(r+1==maxr)++ct[k+r+2];Extend(rows,next).gen(0,0,0);}int n=k+r+2;if(r+1==maxr)assert(ct[n]==cur.size());std::cout<<"k="<<k<<" n="<<n<<" total="<<ct[n]<<" free="<<freecnt[n]<<" greedy="<<greedycnt[n]<<" DFS="<<dfscnt[n]<<" pruned="<<pruned[n]<<" BFS="<<bfscnt[n]<<" next="<<next.size()<<" seconds="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count()<<std::endl;cur.swap(next);}std::cout<<"DFS visits "<<visits<<" max "<<maxvisits<<std::endl;}
