#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <numeric>
#include <queue>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using boost::multiprecision::cpp_int;
using U=uint64_t; using W=__uint128_t;
constexpr U SCALE=1ULL<<60;
struct Group {int p,A,d; cpp_int c; vector<int> h; vector<U> low; vector<unsigned char> reach;};
bool prime(int x){if(x<2)return false;for(int y=2;y*y<=x;y++)if(x%y==0)return false;return true;}
int inv(int a,int p){for(int i=1;i<p;i++)if(a*i%p==1)return i;abort();}
int mod(const cpp_int& x,int p){return (x%p).convert_to<int>();}
cpp_int lcm_to(int n){cpp_int L=1;for(int p=2;p<=n;p++)if(prime(p)){int v=p;while(v<=n/p)v*=p;L*=v;}return L;}
int small_lcm(int n){int d=1;for(int i=2;i<=n;i++)d=lcm(d,i);return d;}
// Maximal-prime-power decomposition is due to Agent54; this integrates it
// with the partitioned streaming CRT search and a yes/no exact excess DP.
vector<Group> groups(int n,const cpp_int& L){vector<Group> g;for(int p=n;p>=2;p--)if(prime(p)){int A=p;while(A<=n/p)A*=p;assert(W(A)*A>n);int d=small_lcm(n/A);assert(d>0&&W(A)*d<=100000000);cpp_int c=L/(A*d);int ci=inv(mod(c,p),p);vector<int> ds(p,INT_MAX);priority_queue<pair<int,int>,vector<pair<int,int>>,greater<pair<int,int>>> H;ds[0]=0;H.push({0,0});while(!H.empty()){auto [dist,a]=H.top();H.pop();if(dist!=ds[a])continue;for(int j=1;j<=n/A;j++){int w=d/j,b=(a+w)%p;if(dist+w<ds[b]){ds[b]=dist+w;H.push({dist+w,b});}}}Group G{p,A,d,c,vector<int>(p),vector<U>(p),{}};
 int B=(A/p)*d;
 // A residue excess p*s contributes s/B. If B<=n, denominator B
 // is smooth: every prime-power factor is below the maximal power.
 if(B>n){G.reach.assign(A*d,0);G.reach[0]=1;for(int j=1;j<=n/A;j++){int w=d/j;for(int h=w;h<A*d;h++)if(G.reach[h-w])G.reach[h]=1;}}
 for(int r=0;r<p;r++){G.h[r]=ds[(p-(r*ci)%p)%p];assert(G.h[r]!=INT_MAX);G.low[r]=(W(SCALE)*G.h[r])/(A*d);}g.push_back(move(G));}return g;}
void shift_or(vector<U>& bits,U shift,U D){U words=shift/64,sh=shift%64;for(U i=bits.size();i-->words;){U x=bits[i-words]<<sh;if(sh&&i>words)x|=bits[i-words-1]>>(64-sh);bits[i]|=x;}if(D%64)bits.back()&=(1ULL<<(D%64))-1;}
vector<U> smooth_bits(int n,U D,const vector<Group>& gs){vector<U> a((D+63)/64);a[0]=1;for(int x=2;x<=n;x++){bool smooth=true;for(auto& G:gs)if(x%G.A==0){smooth=false;break;}if(!smooth)continue;assert(D%x==0);for(U w=D/x;w<D;w*=2){shift_or(a,w,D);if(w>=(D+1)/2)break;}}return a;}
// A model of the exact coin problem at n. The large-prime groups and
// smooth bitset implement the exact decomposition of Agent15/22.
struct Model {
 int n; cpp_int L,P; U D; vector<Group> gs; vector<U> bits; U best;
 Model(int n_,U upper):n(n_),L(lcm_to(n)),P(1),best(upper+1){
  gs=groups(n,L);for(auto& G:gs)P*=G.p;D=(L/P).convert_to<U>();assert(cpp_int(D)==L/P);bits=smooth_bits(n,D,gs);
 }
 bool feasible(U r)const {
  cpp_int T=L-r;for(auto& G:gs){T-=G.c*G.h[r%G.p];if(T<0)return false;}
  assert(T%P==0);U q=(T/P).convert_to<U>();assert(q<D);if((bits[q/64]>>(q%64))&1)return true;
  // For nontransferable groups B=(A/p)*d>n, keep every attainable h
  // congruent to the minimum modulo p. An increment p*s has weight s*D/B.
  // Convolve each finite option set with the reachable smooth weights.
  vector<U> cur(bits.begin(),bits.begin()+q/64+1);if((q+1)%64)cur.back()&=(1ULL<<((q+1)%64))-1;
  for(auto& G:gs)if(!G.reach.empty()){
    U B=U(G.A/G.p)*G.d;assert(D%B==0);U unit=D/B;int h0=G.h[r%G.p];vector<U> nxt(cur.size(),0);
    for(int h=h0;h<(int)G.reach.size();h+=G.p)if(G.reach[h]){
      U sh=U((h-h0)/G.p)*unit;if(sh>q)break;U w=sh/64,b=sh%64;
      for(U i=w;i<nxt.size();i++){U x=cur[i-w]<<b;if(b&&i>w)x|=cur[i-w-1]>>(64-b);nxt[i]|=x;}
    }
    if((nxt[q/64]>>(q%64))&1)return true;
    if((q+1)%64)nxt.back()&=(1ULL<<((q+1)%64))-1;cur.swap(nxt);
  }
  return false;
 }
};
// Fast exact remainders for 64-bit inputs. With mu=floor(2^64/p), the
// approximate quotient differs from floor(r/p) by at most one, so one
// conditional subtraction gives the exact remainder.
struct FG {
 int p; U mu; vector<U> low; vector<int> sorted;
 explicit FG(const Group& G):p(G.p),mu((W(1)<<64)/G.p),low(G.low),sorted(G.p){iota(sorted.begin(),sorted.end(),0);sort(sorted.begin(),sorted.end(),[&](int a,int b){return low[a]<low[b];});}
 int rem(U r)const {U q=(W(r)*mu)>>64;U v=r-q*p;if(v>=U(p))v-=p;return int(v);}
};
struct Search {
 vector<Model>& models;const Model& top; vector<FG> g;U bound,threshold;vector<int> block,rest;vector<U> modulus;vector<int> invs;U nodes=0,checked=0,surv=0,accepted=0;
 Search(vector<Model>& m,U upper):models(m),top(m.back()),bound(upper+1){for(auto& G:top.gs)g.emplace_back(G);}
 void check(U r,U low,int at){
  if(!r)return;checked++;
  for(int j=at;j<(int)block.size();j++){auto& G=g[block[j]];low+=G.low[G.rem(r)];if(low>threshold)return;}
  for(int j:rest){auto& G=g[j];low+=G.low[G.rem(r)];if(low>SCALE)return;}
  surv++;
  if(!top.feasible(r))return;accepted++;
  // Even if r does not improve the last model, it can improve an earlier
  // one. A feasible deficit at an earlier n must be feasible at the last.
  for(auto& M:models)if(r<M.best&&(&M==&top||M.feasible(r))){M.best=r;cerr<<"  improve n="<<M.n<<" to "<<r<<endl;}
  bound=0;for(auto& M:models)bound=max(bound,M.best);
 }
 void scan(U r,U M,U low,int at){for(U rr=r;rr<bound;){check(rr,low,at);if(M>=bound-rr)break;rr+=M;}}
 void rec(int at,U r,U low){
  if(r>=bound)return;nodes++;
  U M=modulus[at];
  if(at==(int)block.size()||M>=bound||M==0){assert(M);scan(r,M,low,at);return;}
  auto& G=g[block[at]];
  U count=(bound-1-r)/M+1;
  // If the progression is already short, evaluating all remaining costs
  // directly is cheaper than enumerating and joining the next CRT class.
  // The cut does not omit any candidate.
  if(count<=U(G.p/3+1)||modulus[at+1]==0){scan(r,M,low,at);return;}
  int a0=G.rem(r),iv=invs[at];
  for(int a:G.sorted){U v=low+G.low[a];if(v>threshold)break;int k=((a+G.p-a0)*iv)%G.p;W nr=W(r)+W(M)*k;if(nr<bound)rec(at+1,U(nr),v);}
 }
 void run_block(const vector<int>& ids,U th){
  threshold=th;block=ids;rest.clear();vector<char> in(g.size());for(int j:ids)in[j]=1;for(int j=0;j<(int)g.size();j++)if(!in[j])rest.push_back(j);
  modulus.assign(ids.size()+1,0);invs.assign(ids.size(),0);modulus[0]=1;
  for(int i=0;i<(int)ids.size();i++){U M=modulus[i];int p=g[ids[i]].p;if(M&&W(M)*p<=numeric_limits<U>::max()){invs[i]=inv(M%p,p);modulus[i+1]=M*p;}}
  U oldn=nodes,oldc=checked,olds=surv,olda=accepted;cerr<<"stream block size="<<ids.size()<<" threshold="<<threshold<<" bound="<<bound<<endl;
  rec(0,0,0);
  cerr<<"stream done nodes="<<nodes-oldn<<" checked="<<checked-oldc<<" survivors="<<surv-olds<<" accepted="<<accepted-olda<<" bound="<<bound<<endl;
 }
};
// All n in the batch have identical L. Use the largest n as a necessary
// screen for every earlier n, and keep an independent exact best for each.
// A pigeonhole partition covers all possible exact survivors.
int main(int argc,char**argv){if(argc<5){cerr<<"usage first_n last_n prev_raw_deficit partition_count [selected_group_count(0=all)]\n";return 2;}int lo=atoi(argv[1]),hi=atoi(argv[2]),K=atoi(argv[4]),use=argc>5?atoi(argv[5]):0;U prev=stoull(argv[3]);cpp_int prevL=lcm_to(lo-1),L=lcm_to(hi);assert(L==lcm_to(lo));cpp_int up=(L/prevL)*prev;assert(up<numeric_limits<U>::max());U upper=up.convert_to<U>();if(argc>6)upper=min(upper,U(stoull(argv[6])));vector<Model> models;for(int n=lo;n<=hi;n++){models.emplace_back(n,upper);assert(models.back().L==L);}Search s(models,upper);int gs=s.g.size();if(!use)use=gs;assert(K>=1&&use>=K&&use<=gs);vector<vector<int>> blocks(K);for(int j=0;j<use;j++)blocks[j%K].push_back(j);cerr<<"batch "<<lo<<".."<<hi<<" groups="<<gs<<" selected="<<use<<" D="<<models.back().D<<" upper="<<upper<<endl;for(auto& block:blocks)s.run_block(block,SCALE/K);for(auto& m:models){if(m.best>upper){cout<<m.n<<" "<<L<<" 0\n";return 1;}cout<<m.n<<" "<<L<<" "<<m.best<<" "<<s.nodes<<" "<<s.checked<<" "<<s.surv<<"\n";}return 0;}
