// Exact support-only exclusion of a 12-vertex 29-edge Property O candidate.
// Compile: g++ -O3 -std=c++17 check_frontier12_88.cpp -o check12
// Run ./check12, or ./check12 6, 7, 8, 9 for individual fixed maximal types.
#include <cstdint>
#include <cstdlib>
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <vector>
using namespace std;
struct H{string label; int n; vector<int> e; array<int,12>d{};};
H make(string label,int n,vector<int> e){H h{label,n,e,{}};assert(e.size()==14); for(auto s:e)for(int j=0;j<n;j++)if(s>>j&1)h.d[j]++;return h;}
H fromstr(string label,int n,string s){vector<int>e;int a=0;for(char c:s){if(c==' '){if(a)e.push_back(a);a=0;}else a|=1<<(c-'0');}if(a)e.push_back(a);return make(label,n,e);}
H special(int n,int a){int r=11-n;int q=(1<<a)-1; q|=((1<<(r-a))-1)<<3; q|=((1<<(n-6))-1)<<6;assert(__builtin_popcount(q)==5);vector<int>e;for(int x=1;x<8;x++)if(__builtin_popcount(x)==2)for(int y=1;y<8;y++)if(__builtin_popcount(y)==2)e.push_back(x|(y<<3));for(int x=q;x;x=(x-1)&q)if(__builtin_popcount(x)==4)e.push_back(x);return make(to_string(n)+"s"+to_string(a),n,e);}
vector<H> hs;
constexpr int N=12;
using Fam=array<uint16_t,14>;
vector<int> join(const vector<int>&a,const Fam&b){vector<int>c;set_union(a.begin(),a.end(),b.begin(),b.end(),back_inserter(c));return c;}
array<int,12> deg(const vector<int>&e){array<int,12>d{};for(int x:e)for(;x;x&=x-1)d[__builtin_ctz(x)]++;return d;}
// Necessary conditions for an unordered support union to extend to G.
bool allowed(const vector<int>&e){if(e.size()>29)return false;int m=29-e.size(),def=0,charge=0;auto d=deg(e);for(int j=0;j<N;j++){int z=max(0,8-d[j]);def+=z;if(z>m)return false;charge+=max(0,(d[j]+2)/4-2);}return def<=4*m&&charge<=29-2*N;}
// All labeled potential tight types in a completion of fixed maximal A.
vector<Fam> allC(const H&A){set<Fam> pool;Fam f;vector<int> a=A.e;sort(a.begin(),a.end());
for(const H&B:hs){if(B.n>A.n)continue;long long checked=0,pass=0;for(int r=max(0,A.n+B.n-N);r<=min(A.n,B.n);r++){int bp=1<<B.n;array<int,12>mv{};for(int S=0;S<bp;S++)if(__builtin_popcount(S)==r){vector<int>sel;int nxt=A.n;for(int i=0;i<B.n;i++)if(S>>i&1)sel.push_back(i);else mv[i]=nxt++;auto visit=[&](auto&&self,int k,int used)->void{if(k<r){for(int i=0;i<A.n;i++)if(!(used>>i&1)){mv[sel[k]]=i;self(self,k+1,used|(1<<i));}return;}checked++;int j=0;for(int x:B.e){int y=0;for(;x;x&=x-1)y|=1<<mv[__builtin_ctz(x)];f[j++]=y;}sort(f.begin(),f.end());if(!allowed(join(a,f)))return;pass++;
// Expand all outside labels, preserving A.
array<int,12>pi;iota(pi.begin(),pi.end(),0);do{Fam g;int k=0;for(int x:f){int y=0;for(;x;x&=x-1)y|=1<<pi[__builtin_ctz(x)];g[k++]=y;}sort(g.begin(),g.end());pool.insert(g);}while(next_permutation(pi.begin()+A.n,pi.begin()+N));};visit(visit,0,0);}}
cerr<<A.label<<" vs "<<B.label<<" checked "<<checked<<" pass "<<pass<<" pool "<<pool.size()<<'\n';}
return vector<Fam>(pool.begin(),pool.end());}
int act(const Fam&f){int z=0;for(int x:f)z|=x;return z;}
// Each pattern has monochromaticity probability strictly below 7/12:
// disjoint pair, tetrahedron star, or six-support prism star.
vector<vector<int>> patterns(const vector<int>&g){vector<vector<int>>out;for(int a:g)for(int b:g)if(a<b&&!(a&b))out.push_back({a,b});set<int> G(g.begin(),g.end());
for(int v=0;v<N;v++){map<int,vector<int>>cnt;for(int e:g)if(e>>v&1){int h=e^(1<<v);for(int k=0;k<N;k++)if(k!=v&&!(h>>k&1))cnt[h|(1<<k)].push_back(e);}for(auto&[h,c]:cnt)if(c.size()==4)out.push_back(c);}
for(int v=0;v<N;v++)for(int t=0;t<(1<<N);t++)if(__builtin_popcount(t)==3&&!(t>>v&1)){vector<vector<int>>L;for(int u=0;u<N;u++)if(u!=v&&!(t>>u&1)){vector<int>l;for(int z=t;z;z&=z-1){int e=(1<<v)|(1<<u)|(t^(z&-z));if(G.count(e))l.push_back(e);}if(l.size()==3)L.push_back(l);}for(int i=0;i<(int)L.size();i++)for(int j=i+1;j<(int)L.size();j++){auto v=L[i];v.insert(v.end(),L[j].begin(),L[j].end());out.push_back(v);}}
return out;}
struct Search{long long states=0,dead=0,leaves=0,duplicate=0;map<int,long long>depth;set<vector<int>>seen,open;vector<Fam>pool;
void rec(const vector<int>&U,const vector<int>&cand,int level){if(!seen.insert(U).second){duplicate++;return;}states++;depth[level]++;vector<int>inside,remain;int VA=0;vector<int>group(U.size());for(int j:cand){auto&f=pool[j];if(includes(U.begin(),U.end(),f.begin(),f.end())){inside.push_back(j);VA|=act(f);map<pair<int,bool>,int>idx;vector<int>g;for(int i=0;i<(int)U.size();i++){auto key=make_pair(group[i],binary_search(f.begin(),f.end(),U[i]));auto [it,newp]=idx.emplace(key,idx.size());g.push_back(it->second);}group=g;}else if(allowed(join(U,f)))remain.push_back(j);}
// Any missing vertex or forbidden monochromatic pattern requires at least
// one further actual tight family. Branch on the cheapest requirement.
vector<int>best;bool have=false;auto consider=[&](const vector<int>&branches){if(!have||branches.size()<best.size()){best=branches;have=true;}};
for(int v=0;v<N;v++)if(!(VA>>v&1)){vector<int>br;for(int j:remain)if(act(pool[j])>>v&1)br.push_back(j);consider(br);}
if(!have||!best.empty()){map<int,vector<int>>gs;for(int i=0;i<(int)U.size();i++)gs[group[i]].push_back(U[i]);for(auto&[x,g]:gs){if(g.size()<2)continue;for(auto&D:patterns(g)){vector<int>br;for(int j:remain){int c=0;for(int e:D)c+=binary_search(pool[j].begin(),pool[j].end(),e);if(c&&c<(int)D.size())br.push_back(j);}consider(br);if(best.empty())break;}if(have&&best.empty())break;}}
if(!have){leaves++;open.insert(U);return;}if(best.empty()){dead++;return;}
vector<int>next=inside;next.insert(next.end(),remain.begin(),remain.end());for(int j:best)rec(join(U,pool[j]),next,level+1);
}
};
int main(int argc,char**argv){
hs={fromstr("6",6,"0123 0124 0134 0234 1234 0125 0135 0235 1235 0145 0245 1245 0345 1345"),fromstr("7a",7,"0123 0134 0234 1234 0135 0235 1235 0145 0245 1245 0126 0136 0236 1236"),fromstr("7b",7,"0124 0134 0125 0235 1235 0145 0345 1345 0136 0236 1236 0146 0246 1246"),fromstr("7c",7,"1234 0235 0145 1245 0345 2345 0236 1236 0146 0346 1346 0156 0256 1256"),fromstr("7d",7,"0123 1235 0145 0245 1345 2345 0236 0146 0246 1346 2346 0156 1256 0356"),fromstr("7e",7,"0123 0124 0235 0145 1345 2345 0136 1246 0346 2346 0256 1256 1356 0456"),special(8,3),special(8,2),special(9,2),special(9,1)};
long long totalCases=0,totalStates=0,totalLeaves=0;
for(int ai=6;ai<=9;ai++){if(argc>1 && ai!=atoi(argv[1]))continue;
 auto A=hs[ai];auto pool=allC(A);vector<int>a=A.e;sort(a.begin(),a.end());Fam af;copy(a.begin(),a.end(),af.begin());assert(binary_search(pool.begin(),pool.end(),af));
 // Enumerate the stabilizer of the fixed A and all permutations of its exterior.
 vector<array<int,12>> aut;array<int,12>pi;iota(pi.begin(),pi.end(),0);
 do{vector<int>z;for(int e:a){int f=0;for(;e;e&=e-1)f|=1<<pi[__builtin_ctz(e)];z.push_back(f);}sort(z.begin(),z.end());if(z!=a)continue;do{aut.push_back(pi);}while(next_permutation(pi.begin()+A.n,pi.begin()+N));}while(next_permutation(pi.begin(),pi.begin()+A.n));
 set<Fam> cases;int tested=0;for(auto&f:pool){if(__builtin_popcount(act(f)&~((1<<A.n)-1))<2)continue;tested++;Fam best=f;for(auto&pp:aut){Fam g;int k=0;for(int e:f){int h=0;for(;e;e&=e-1)h|=1<<pp[__builtin_ctz(e)];g[k++]=h;}sort(g.begin(),g.end());best=min(best,g);}cases.insert(best);}
 long long st=0,dead=0,leaves=0,dup=0;map<int,long long>depth;
 for(auto&f:cases){auto U=join(a,f);Search sr;sr.pool=pool;vector<int>cand;for(int i=0;i<(int)pool.size();i++)if(allowed(join(U,pool[i])))cand.push_back(i);sr.rec(U,cand,0);st+=sr.states;dead+=sr.dead;leaves+=sr.leaves;dup+=sr.duplicate;for(auto[x,y]:sr.depth)depth[x]+=y;for(auto&h:sr.open){cout<<"OPEN";for(int e:h)cout<<" "<<e;cout<<"\n";}}
 cout<<A.label<<" pool="<<pool.size()<<" tested="<<tested<<" pair_orbits="<<cases.size()<<" states="<<st<<" dead="<<dead<<" open="<<leaves<<" duplicates="<<dup<<" depth=";for(auto[x,y]:depth)cout<<x<<":"<<y<<",";cout<<"\n";
 const int expectedPool[4]={39,35,1652,1652},expectedCases[4]={0,0,86,80},expectedStates[4]={0,0,131,125};
 assert(pool.size()==expectedPool[ai-6]&&cases.size()==expectedCases[ai-6]&&st==expectedStates[ai-6]&&leaves==0);
 totalCases+=cases.size();totalStates+=st;totalLeaves+=leaves;
}
cout<<"TOTAL pair_orbits="<<totalCases<<" states="<<totalStates<<" open="<<totalLeaves<<"\n";
assert(totalLeaves==0);if(argc==1)assert(totalCases==166&&totalStates==256);
}
