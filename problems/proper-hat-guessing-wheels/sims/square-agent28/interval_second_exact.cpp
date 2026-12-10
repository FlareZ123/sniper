/* Exact exclusion search for the second interval-Lehman orbit at c=5.
   See square-normalized-equivalence-agent28.md for correctness conditions.
   C++17, no external dependencies. All subsets are 25-bit masks. */
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <functional>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
constexpr int c=5,n=25,L=630,W=(L+63)/64; using Mask=uint32_t;
constexpr Mask FULL=(1u<<n)-1;
int pc(Mask x){return __builtin_popcount(x);} int low(Mask x){return __builtin_ctz(x);}
struct Bits{
 array<uint64_t,W> w{};
 bool operator==(const Bits& b)const{return w==b.w;}
 bool operator<(const Bits& b)const{return w<b.w;}
 Bits operator&(const Bits& b)const{Bits a;for(int i=0;i<W;i++)a.w[i]=w[i]&b.w[i];return a;}
 Bits operator^(const Bits& b)const{Bits a;for(int i=0;i<W;i++)a.w[i]=w[i]^b.w[i];return a;}
 void set(int k){w[k/64]|=1ull<<(k%64);} bool has(int k)const{return w[k/64]>>(k%64)&1;}
 int count()const{int s=0;for(auto x:w)s+=__builtin_popcountll(x);return s;}
 vector<int> elems()const{vector<int> a;for(int i=0;i<W;i++){auto x=w[i];while(x){int k=__builtin_ctzll(x);a.push_back(i*64+k);x&=x-1;}}return a;}
};
struct H{size_t operator()(const Bits& b)const{size_t h=0x9e3779b97f4a7c15ull;for(auto x:b.w)h^=x+0x9e3779b97f4a7c15ull+(h<<6)+(h>>2);return h;}};
array<Mask,L>S,T;array<Bits,n>byS,byT;array<Bits,L> comp;
array<array<Bits,n>,n> pcmap;Bits ALL;array<int,n>p;
map<string,uint64_t> st;unordered_map<Bits,bool,H> cache;
vector<int> partvec;
void init(){
 set<Mask> sets;array<int,c>g;
 function<void(int,int)> rec=[&](int i,int left){if(i==c){if(left)return;for(int j=0;j<n;j++){int z=j;Mask s=0;for(int k=0;k<c;k++){s|=1u<<z;z=(z+c+1-g[k])%n;}assert(z==j&&pc(s)==c);sets.insert(s);}return;}
 for(int a=0;a<=left;a++){g[i]=a;rec(i+1,left-a);}};rec(0,c);assert(sets.size()==L);
 int k=0;set<Mask> tt;for(auto s:sets){Mask t=0;for(int i=0;i<n;i++){Mask r=0;for(int j=0;j<=c;j++)r|=1u<<((i+j)%n);int h=pc(r&s);assert(h==1||h==2);if(h==2)t|=1u<<i;}assert(pc(t)==c);tt.insert(t);S[k]=s;T[k]=t;ALL.set(k);for(int i=0;i<n;i++){if(s>>i&1)byS[i].set(k);if(t>>i&1)byT[i].set(k);}k++;}assert(tt.size()==L);
 for(int i=0;i<L;i++)for(int j=0;j<L;j++)if(pc(S[i]&S[j])==pc(T[i]&T[j]))comp[i].set(j);
 for(int i=0;i<n;i++)for(int j=0;j<n;j++)pcmap[i][j]=ALL^(byT[i]^byS[j]);
}
// M=I+G has no triple identical columns or rows. Every row appears in c columns,
// so at least ceil(c/2) DISTINCT candidate supports through each label are needed.
bool coverage(const Bits&a){if(a.count()<(n+1)/2)return false;array<Bits,n>sig;
 for(int i=0;i<n;i++){sig[i]=a&byT[i];if(sig[i].count()<(c+1)/2)return false;}
 sort(sig.begin(),sig.end());for(int i=2;i<n;i++)if(sig[i]==sig[i-2])return false;return true;
}
// Exact cover of 'left' by one choice per specified center.  Keep only supports
// compatible with all selected pretransversals: any actual p preserves intersections.
using Domains=array<vector<int>,n>;
struct Choice{int k;Mask block;};
bool tile(Mask left, vector<vector<Choice>>& ds, Bits allowed){
 if(ds.empty())return left==0;
 int best=-1,sz=1000000; vector<vector<Choice>> sub;sub.reserve(ds.size());
 for(int i=0;i<(int)ds.size();i++){vector<Choice> a;for(auto x:ds[i])if(allowed.has(x.k)&&(x.block&left)==x.block)a.push_back(x);if(a.empty())return false;if((int)a.size()<sz){sz=a.size();best=i;}sub.push_back(move(a));}
 auto cand=move(sub[best]);sub.erase(sub.begin()+best);for(auto x:cand)if(tile(left^x.block,sub,allowed&comp[x.k]))return true;return false;
}
bool strong0(const Bits&a){
 if(!coverage(a))return false;
 Domains D,E;for(int i=0;i<n;i++)for(int k:a.elems())((T[k]>>i&1)?D[i]:E[i]).push_back(k);
 for(;;){int old=0;for(int i=0;i<n;i++)old+=D[i].size()+E[i].size();
  for(int h=0;h<n;h++){
   vector<int> de,ee; vector<char> eok(L);
   for(int t:D[h]){Mask left=FULL^T[t];Bits ca=a&comp[t];
    // N(M-I)=J-M: for centers j in M_h minus h, N_j partvec its complement.
    vector<vector<Choice>> rev;
    for(Mask z=T[t]^(1u<<h);z;z&=z-1){int j=low(z);vector<Choice> opts;for(int k:E[j])if(ca.has(k)&&(T[k]&left)==T[k])opts.push_back({k,T[k]});rev.push_back(move(opts));}
    if(!tile(left,rev,ca))continue;
    // (M-I)(I+N)=J-I: for centers j in N_h, M_j minus j partvec complement M_h.
    // Precompute candidate lists for all possible centers.
    array<vector<Choice>,n> opts;
    for(int j=0;j<n;j++)if(j!=h)for(int k:D[j]){Mask b=T[k]^(1u<<j);if(ca.has(k)&&(b&left)==b)opts[j].push_back({k,b});}
    bool ok=false;
    for(int s:E[h])if(ca.has(s)){vector<vector<Choice>> ds;for(Mask z=T[s];z;z&=z-1)ds.push_back(opts[low(z)]);if(tile(left,ds,ca&comp[s])){ok=true;eok[s]=1;}}
    if(ok)de.push_back(t);
   }
   if(de.empty())return false;
   for(int s:E[h])if(eok[s])ee.push_back(s);
   if(ee.empty())return false;
   D[h]=move(de);E[h]=move(ee);
  }
  int now=0;for(int i=0;i<n;i++)now+=D[i].size()+E[i].size();if(now==old)return true;
 }
}
bool strong(const Bits&a){auto it=cache.find(a);if(it!=cache.end())return it->second;bool b=strong0(a);if(cache.size()<1000000)cache.emplace(a,b);return b;}
Mask rot(Mask m,int k){return k?((m<<k)|(m>>(n-k)))&FULL:m;}
Mask refl(Mask m){Mask r=0;while(m){int i=low(m);m&=m-1;r|=1u<<((n-i)%n);}return r;}
bool canon(){vector<Mask> a;for(int k:partvec)a.push_back(S[k]);sort(a.begin(),a.end());for(int r=0;r<2;r++)for(int k=0;k<n;k++){vector<Mask> b;for(auto x:a)b.push_back(rot(r?refl(x):x,k));sort(b.begin(),b.end());if(b<a)return false;}return true;}
// Matching search within a selected partvec (S_j,T_j). No diagonal-one
// assumption on C'. Forbid p(i)-i = t(c+1), 1<=t<c, by zero diagonal G'.
array<Mask,n>domain;
void psearch(Mask left,Mask unused,const Bits&a){
 st["matching_nodes"]++;if(!coverage(a))return;
 if(a.count()<=90&&!strong(a)){st["strong_prune"]++;return;}
 if(!left){st["matching_cover"]++;if(!strong(a)){st["strong_leaf_prune"]++;return;}st["residuals"]++;cout<<"RESIDUAL "<<a.count()<<" p";for(int x:p)cout<<" "<<x;cout<<"\n";return;}
 int best=-1;vector<pair<int,Bits>> choices;
 for(Mask z=left;z;z&=z-1){int i=low(z);vector<pair<int,Bits>> q;for(Mask w=domain[i]&unused;w;w&=w-1){int j=low(w);int d=(j-i+n)%n;if(d&&d%(c+1)==0)continue;Bits na=a&pcmap[i][j];if(coverage(na))q.push_back({j,na});}if(q.empty())return;if(best<0||q.size()<choices.size()){best=i;choices=move(q);}if(choices.size()==1)break;}
 for(auto& q:choices){p[best]=q.first;psearch(left^(1u<<best),unused^(1u<<q.first),q.second);p[best]=-1;}
}
void rec(Mask left,const Bits&a){st["partition_nodes"]++;if(!coverage(a)){st["partition_prune"]++;return;}
 if(!left){st["partition_covered"]++;if(!canon())return;st["orbits"]++;if(!strong(a)){st["partition_strong_prune"]++;return;}st["partition_strong_pass"]++;for(int k:partvec)for(Mask z=T[k];z;z&=z-1)domain[low(z)]=S[k];psearch(FULL,FULL,a);if(st["partition_strong_pass"]%20==0){cerr<<"progress orbits "<<st["orbits"]<<" pass "<<st["partition_strong_pass"]<<" nodes "<<st["matching_nodes"]<<" residual "<<st["residuals"]<<" cache "<<cache.size()<<"\n";}return;}
 int i=low(left);for(int k:(a&byS[i]).elems())if((S[k]&left)==S[k]){partvec.push_back(k);rec(left^S[k],a&comp[k]);partvec.pop_back();}
}
int main(){init();p.fill(-1);rec(FULL,ALL);for(auto& x:st)cout<<x.first<<" "<<x.second<<"\n";cout<<"cache "<<cache.size()<<"\n";}
