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
void check(const std::vector<U>& rows){int n=rows.size()+k+2;ct[n]++;Solver sol(rows);if(!sol.R){freecnt[n]++;return;}if(sol.greedy()){assert(sol.replay());greedycnt[n]++;return;}if(sol.dfs(0,0)){assert(sol.replay());dfscnt[n]++;visits+=sol.nodes;maxvisits=std::max(maxvisits,sol.nodes);return;}visits+=sol.nodes;maxvisits=std::max(maxvisits,sol.nodes);if(sol.bfs()){bfscnt[n]++;return;}std::cerr<<"LOSER k="<<k<<" n="<<n<<" rows";for(U x:rows)std::cerr<<" "<<x;std::cerr<<" residual="<<pc(sol.R)<<"\n";std::exit(2);}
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
 void add(U S,int size){if(size<minsz||size>=k)return;for(U A:rows){if(A==S)return;U V=A&S;if(pc(V)<=1||V==A)continue;if(std::find(rows.begin(),rows.end(),V)==rows.end())return;}std::vector<U> a=rows;a.push_back(S);next.insert(Canon(a).run());}
 void gen(int i,U S,int size){if(size>=k||size+remaining[i]<minsz)return;if(i==(int)twin.size()){add(S,size);return;}int j=0;for(U x:choices[i])gen(i+1,S|x,size+j++);}
};
// Two last rows checked together, relying on all smaller orders already certified.
// This includes all raw two-row extensions of every canonical (N-2)-element parent.
struct Candidate{U S,L;int c;};
uint64_t parent_count=0,raw_candidates=0,pairs=0,closed_pairs=0,bottom0=0,nonzero=0,pruned_pairs=0,checked=0;
uint64_t fastgreedy=0,fastdfs=0,fastbfs=0,fastnodes=0,fastmax=0;
std::vector<uint32_t> stamp;uint32_t epoch=0;
void fresh(){if(++epoch==0){std::fill(stamp.begin(),stamp.end(),0);epoch=1;}}
struct FastSolver{
 U goal,mask[32];int c[32],rem[32],lab[32],seq[4096],len=0,tot=0,q=0;uint64_t nodes=0;
 FastSolver(U R,const int*cs,const U*up,int n):goal(R){for(int i=0;i<n;i++)if((R&bit(i))&&cs[i]){c[i]=cs[i];rem[i]=abs(cs[i]);tot+=rem[i];mask[i]=up[i]&R;lab[q++]=i;}assert(tot<4096);std::stable_sort(lab,lab+q,[&](int a,int b){if((c[a]<0)!=(c[b]<0))return c[a]<0;return c[a]<0?pc(mask[a])>pc(mask[b]):pc(mask[a])<pc(mask[b]);});}
 bool legal(U A,int s){return c[s]>0?!(A&mask[s]):(A&mask[s])==mask[s];}
 bool greedy(){U A=0;for(int d=0;d<tot;d++){int t=-1;for(int j=0;j<q;j++){int s=lab[j];if(rem[s]&&legal(A,s)){t=s;break;}}if(t<0){for(int i=0;i<len;i++)rem[seq[i]]++;len=0;return false;}--rem[t];A^=mask[t];seq[len++]=t;}assert(A==goal);return true;}
 bool dfs(U A){++nodes;if(len==tot){assert(A==goal);return true;}if(stamp[A]==epoch)return false;stamp[A]=epoch;for(int j=0;j<q;j++){int s=lab[j];if(rem[s]&&legal(A,s)){--rem[s];seq[len++]=s;if(dfs(A^mask[s]))return true;--len;++rem[s];}}return false;}
 bool replay(){U A=0;int ct[32]={};for(int i=0;i<len;i++){int s=seq[i];assert(c[s]&&legal(A,s));A^=mask[s];++ct[s];}for(int j=0;j<q;j++){int s=lab[j];assert(ct[s]==abs(c[s]));}return A==goal;}
 bool bfs(){fresh();std::vector<U> queue{0};stamp[0]=epoch;for(size_t i=0;i<queue.size();i++){U A=queue[i];if(A==goal)return true;for(int j=0;j<q;j++){int s=lab[j];U hit=A&mask[s];if(hit&&hit!=mask[s])continue;U B=A^mask[s];if(stamp[B]!=epoch){stamp[B]=epoch;queue.push_back(B);}}}return false;}
 bool run(){if(greedy()){assert(replay());++fastgreedy;return true;}fresh();if(dfs(0)){assert(replay());++fastdfs;fastnodes+=nodes;fastmax=std::max(fastmax,nodes);return true;}fastnodes+=nodes;fastmax=std::max(fastmax,nodes);if(bfs()){++fastbfs;return true;}return false;}
};
std::vector<U> subsets[32];unsigned char present[1<<12];
void initpairs(){assert(k<=12&&N<=24);stamp.resize(U(1)<<(N-1));for(int m=2;m<k;m++)for(U s=1;s<bit(k)-1;s++)if(pc(s)>=m)subsets[m].push_back(s);}
// All old rows ordered by numerical value; strict subsets precede supersets.
void paircheck(std::vector<U> rows){
 ++parent_count;std::sort(rows.begin(),rows.end());const int nr=rows.size(),m=k+nr;assert(m+3==N-1);
 U up[32],L[32],Z=0,all=(bit(m)-1);int c[32],B=1-k,ms=2;
 for(int i=0;i<k;i++){c[i]=1;up[i]=L[i]=bit(i);}for(int i=0;i<nr;i++){
   U A=rows[i];present[A]=1;ms=std::max(ms,pc(A));U l=A|bit(k+i);int v=1-pc(A);
   for(int j=0;j<i;j++)if((rows[j]&A)==rows[j]){l|=bit(k+j);v-=c[k+j];}
   c[k+i]=v;B-=v;L[k+i]=l;up[k+i]=bit(k+i);
   for(U q=l&~bit(k+i);q;q&=q-1)up[first(q)]|=bit(k+i);
   if(!v)Z|=l;
 }
 std::vector<Candidate> cand;
 for(U S:subsets[ms]){
  if(present[S])continue;bool ok=true;U l=S;int v=1-pc(S);
  for(int i=0;i<nr;i++){U V=S&rows[i];if(V==rows[i]){l|=bit(k+i);v-=c[k+i];}else if(pc(V)>1&&!present[V]){ok=false;break;}}
  if(ok)cand.push_back({S,l,v});
 }
 raw_candidates+=cand.size();
 // Iterate every unordered pair (numeric order ensures strict subsets first).
 for(size_t a=0;a<cand.size();a++)for(size_t b=a+1;b<cand.size();b++){
   const auto &s=cand[a],&t=cand[b];++pairs;U inter=s.S&t.S;bool nested=(inter==s.S);
   int cs=s.c,ct=t.c-(nested?cs:0),bf=B-cs-ct;
   // Maximal proper new rows must be zero unless bottom is zero.
   if(bf&& (ct||(!nested&&cs))){++pruned_pairs;continue;}
   if(!nested&&pc(inter)>1&&!present[inter])continue;
   ++closed_pairs;
   U ls=s.L|bit(m),lt=t.L|bit(m+1)|(nested?bit(m):0),R;
   if(!bf){R=bit(m+3)-1;++bottom0;}
   else{R=Z|(cs?0:ls)|(ct?0:lt);if(R!=(bit(m+2)-1)){++pruned_pairs;continue;}++nonzero;}
   U u[32];int cc[32];for(int i=0;i<m;i++){cc[i]=c[i];u[i]=up[i]|((ls&bit(i))?bit(m):0)|((lt&bit(i))?bit(m+1):0)|bit(m+2);}cc[m]=cs;cc[m+1]=ct;cc[m+2]=bf;
   u[m]=bit(m)|bit(m+2)|(nested?bit(m+1):0);u[m+1]=bit(m+1)|bit(m+2);u[m+2]=bit(m+2);
   ++checked;FastSolver sol(R,cc,u,m+3);
   if(!sol.run()){std::cerr<<"LOSER k="<<k<<" n="<<N<<" rows";for(U A:rows)std::cerr<<" "<<A;std::cerr<<" "<<s.S<<" "<<t.S<<" residual="<<pc(R)<<"\n";std::exit(2);}
 }
 for(U A:rows)present[A]=0;
}
int main(int argc,char**argv){k=argc>1?atoi(argv[1]):7;N=argc>2?atoi(argv[2]):21;assert(k>=2&&k<=12&&N>=k+4&&N<=24);maxr=N-k-4;assert(maxr<=15&&maxr*k<=128);initpairs();std::unordered_set<Code,Hash> cur{0};auto start=std::chrono::steady_clock::now();for(r=0;r<=maxr;r++){std::unordered_set<Code,Hash> next;for(Code key:cur){auto rows=decode(key,r);if(r==maxr)paircheck(rows);else Extend(rows,next).gen(0,0,0);}std::cout<<"k="<<k<<" parent_n="<<k+r+2<<" total="<<cur.size()<<" next="<<next.size()<<" seconds="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count()<<std::endl;cur.swap(next);}std::cout<<"N="<<N<<" k="<<k<<" parents="<<parent_count<<" candidates="<<raw_candidates<<" pairs="<<pairs<<" eligible_closed="<<closed_pairs<<" pruned="<<pruned_pairs<<" bottom0="<<bottom0<<" nonzero="<<nonzero<<" checked="<<checked<<" greedy="<<fastgreedy<<" DFS="<<fastdfs<<" BFS="<<fastbfs<<" DFSnodes="<<fastnodes<<" max="<<fastmax<<std::endl;}
