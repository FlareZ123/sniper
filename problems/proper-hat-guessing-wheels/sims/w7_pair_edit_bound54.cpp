// Agent 54, 2026-12-11. Exact two-world seed-repair bound for proper W7, q=8.
// g++ -O3 -std=c++17 w7_pair_edit_bound54.cpp -o check54
// ./check54 20 1       (distance bound, xor difference between modified hubs)
// No SAT solver, external input, randomized search or hash collision assumptions.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <climits>
#include <iostream>
#include <set>
#include <string>
#include <utility>
#include <vector>
using namespace std;
constexpr int M=7,Q=8;
const string seed[M]={
 "6666636666765455472526677233664723444472346646234",
 "6666742666364375257526665622634374453437436665652",
 "6656325644544166561557612121637333374777456666343",
 "6766632716771161166117117711611161177777356166642",
 "7455354645631174527116161111616111177277726366636",
 "4322333511531141124115115311411241153222224322333",
 "5555444511113141111413363331212223221233313422232"};
using Clause=vector<int>;using Word=array<int,M>;
struct Atom {int group,side,i,a,b,x;};
vector<Atom> atoms{{-1,-1,-1,-1,-1,-1}};
int ids[2][M][Q][Q][Q]{};
vector<int> initial, value, countTrue, unsat, position, changed, stamp;
vector<vector<int>> occurrence;
vector<Clause> clauses;
vector<bool> fixedGroup, forbidden;
long long nodes=0,prunes=0,maxdepth=0;
int limit;
chrono::steady_clock::time_point start;
int guess(int i,int a,int b){return seed[i][7*(a-1)+b-1]-'0';}
int prev(int i){return (i+M-1)%M;}int next(int i){return (i+1)%M;}
void addAtomGroups(){
 for(int side=0;side<2;side++)for(int i=0;i<M;i++)for(int a=1;a<Q;a++)for(int b=1;b<Q;b++){
  assert(seed[i].size()==49);int g=initial.size();initial.push_back(0);
  for(int x=1;x<Q;x++)if(x!=a&&x!=b){int z=atoms.size();atoms.push_back({g,side,i,a,b,x});ids[side][i][a][b][x]=z;if(x==guess(i,a,b))initial[g]=z;}
  assert(initial[g]);
 }
 assert(initial.size()==686&&atoms.size()==3529);
}
template<class F> void properWords(int d,F f){Word w{};auto rec=[&](auto&&self,int i)->void{
 if(i==M){if(w[0]!=w[M-1])f(w);return;}
 for(w[i]=1;w[i]<Q;w[i]++)if(w[i]!=d&&(!i||w[i]!=w[i-1]))self(self,i+1);
 };rec(rec,0);}
void generate(int difference){
 // The four fixed hub worlds are a coset of H={0,1,2,3}; normalized
 // relative to any modified hub, their differences are 4,5,6,7.
 // Enumerate with the fixed world normalized to 0 and modified world d.
 set<Clause> seen;long long crossWords=0,crossResidual=0;
 for(int d=4;d<Q;d++)properWords(d,[&](const Word&w){++crossWords;
  for(int i=0;i<M;i++)if(guess(i,w[prev(i)],w[next(i)])==w[i])return;
  ++crossResidual;Clause c;for(int i=0;i<M;i++)c.push_back(ids[0][i][w[prev(i)]^d][w[next(i)]^d][w[i]^d]);
  sort(c.begin(),c.end());if(seen.insert(c).second){clauses.push_back(c);for(int&z:c)z+=1764;clauses.push_back(c);}
 });
 assert(crossWords==312480&&seen.size()==45298);long long joint=0;
 properWords(difference,[&](const Word&w){++joint;Clause c;for(int i=0;i<M;i++){
  c.push_back(ids[0][i][w[prev(i)]][w[next(i)]][w[i]]);
  c.push_back(ids[1][i][w[prev(i)]^difference][w[next(i)]^difference][w[i]^difference]);
 }clauses.push_back(move(c));});
 assert(joint==78120&&clauses.size()==168716);
 cerr<<"cross words "<<crossWords<<", cross residual "<<crossResidual<<", distinct "<<seen.size()<<", joint words "<<joint<<'\n';
}
void addU(int c){position[c]=unsat.size();unsat.push_back(c);}
void delU(int c){int p=position[c];assert(p>=0);int z=unsat.back();unsat[p]=z;position[z]=p;unsat.pop_back();position[c]=-1;}
void flip(int a){int v=atoms[a].group,b=value[v];assert(a!=b);value[v]=a;for(int c:occurrence[b])if(--countTrue[c]==0)addU(c);for(int c:occurrence[a])if(countTrue[c]++==0)delU(c);}
bool available(int a){return !fixedGroup[atoms[a].group]&&!forbidden[a];}
bool search(){
 ++nodes;maxdepth=max(maxdepth,(long long)changed.size());
 if(nodes%1000000==0)cerr<<"nodes "<<nodes<<" prunes "<<prunes<<" depth "<<changed.size()<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<'\n';
 if(unsat.empty()){
  // Independently check all clauses against the complete value assignment.
  for(const Clause&c:clauses){bool hit=false;for(int a:c)hit|=value[atoms[a].group]==a;assert(hit);}
  cout<<"SAT repair";for(int a:changed){auto z=atoms[a];cout<<" ("<<z.side<<','<<z.i<<','<<z.a<<','<<z.b<<','<<z.x<<')';}cout<<'\n';return true;
 }
 int rem=limit-(int)changed.size();if(!rem)return false;
 int chosen=-1,nmin=INT_MAX;vector<pair<int,int>> conflicts;conflicts.reserve(unsat.size());
 for(int c:unsat){int n=0;for(int a:clauses[c])n+=available(a);if(!n){++prunes;return false;}if(n<nmin){chosen=c;nmin=n;}conflicts.emplace_back(n,c);}
 // Every currently false clause needs at least one new group in its
 // available support. A disjoint family of supports costs one edit each.
 sort(conflicts.begin(),conflicts.end());fill(stamp.begin(),stamp.end(),0);int bound=0;
 for(auto [n,c]:conflicts){bool disjoint=true;for(int a:clauses[c])if(available(a)&&stamp[atoms[a].group]){disjoint=false;break;}if(!disjoint)continue;if(++bound>rem){++prunes;return false;}for(int a:clauses[c])if(available(a))stamp[atoms[a].group]=1;}
 // Partition possible completions by the first satisfied literal of a
 // currently false clause. An edit fixes its group permanently on a branch.
 vector<int>cand;for(int a:clauses[chosen])if(available(a))cand.push_back(a);
 sort(cand.begin(),cand.end(),[](int a,int b){auto score=[](int a){int n=0;for(int c:occurrence[a])n+=countTrue[c]==0;return n;};int x=score(a),y=score(b);return x!=y?x>y:a<b;});
 vector<int> blocked;
 for(int a:cand){int v=atoms[a].group;if(!available(a))continue;fixedGroup[v]=true;changed.push_back(a);flip(a);if(search())return true;flip(initial[v]);changed.pop_back();fixedGroup[v]=false;forbidden[a]=true;blocked.push_back(a);}
 for(int a:blocked)forbidden[a]=false;return false;
}
int main(int argc,char**argv){limit=argc>1?stoi(argv[1]):20;int d=argc>2?stoi(argv[2]):1;assert(limit>=0&&limit<=686&&1<=d&&d<=3);addAtomGroups();generate(d);
 occurrence.resize(atoms.size());for(int c=0;c<(int)clauses.size();c++)for(int a:clauses[c]){assert(a>0);occurrence[a].push_back(c);}
 value=initial;countTrue.resize(clauses.size());position.assign(clauses.size(),-1);fixedGroup.resize(initial.size());forbidden.resize(atoms.size());stamp.resize(initial.size());
 for(int a:value)for(int c:occurrence[a])countTrue[c]++;for(int c=0;c<(int)clauses.size();c++)if(countTrue[c]==0)addU(c);
 assert(unsat.size()==8);cerr<<"groups "<<initial.size()<<" clauses "<<clauses.size()<<" initial false "<<unsat.size()<<'\n';start=chrono::steady_clock::now();bool ok=search();cout<<(ok?"SAT":"UNSAT")<<" bound "<<limit<<" d "<<d<<" nodes "<<nodes<<" prunes "<<prunes<<" maxdepth "<<maxdepth<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<'\n';
 return ok?1:0;
}
