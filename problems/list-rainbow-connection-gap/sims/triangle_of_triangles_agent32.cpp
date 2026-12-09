// Exact finite proof of 3-list rainbow connectivity of the triangle of triangles.
// Compile: g++ -std=c++17 -O3 triangle_of_triangles_agent32.cpp -o triangle-check
// Do not compile with -DNDEBUG. See companion manuscript for the finite reduction.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <tuple>
#include <vector>
using namespace std;
using A3=array<int,3>;
struct Group { A3 l; vector<int> hit; int u; array<int,8> sig;};
vector<int> triples; vector<Group> groups; vector<vector<int>> subtr(256); vector<uint64_t> subbits(256); map<A3,int> gi;
int pc(int n){return __builtin_popcount((unsigned)n);}
// counts of each Venn class, canonicalized over the six list permutations
array<int,8> sig(A3 a){array<int,8> best;best.fill(99);sort(a.begin(),a.end());do{array<int,8> cnt{};for(int j=0;j<8;j++){int p=0;for(int i=0;i<3;i++)if(a[i]&(1<<j))p|=1<<i;cnt[p]++;}best=min(best,cnt);}while(next_permutation(a.begin(),a.end()));return best;}
vector<int> minimal_hits(A3 a){vector<int> h;for(int i=0;i<256;i++){if(!(i&a[0])||!(i&a[1])||!(i&a[2]))continue;bool minimal=true;for(int j=0;j<8;j++)if(i&(1<<j)){int k=i^(1<<j);if((k&a[0])&&(k&a[1])&&(k&a[2])){minimal=false;break;}}if(minimal)h.push_back(i);}return h;}
long long tested=0,bad=0;set<array<int,9>> badrows;
// enumerate all 3 distinct triples that cover all pair-union constraints
void cover(const vector<int>& unions,uint64_t chosen,int depth,const Group& a,const Group& b){
 int best=-1,n=999;for(int u:unions)if(!(subbits[u]&chosen)){int s=pc(u);if(s<n){best=u;n=s;}}
 if(best<0){assert(depth==3);A3 cs;int i=0;for(int k=0;k<(int)triples.size();k++)if(chosen>>k&1)cs[i++]=triples[k];assert(i==3);sort(cs.begin(),cs.end());
  // if any group contains a color exclusive to that group, it cannot be bad (diagnostic)
  const Group& c=groups.at(gi.at(cs));assert((a.u&~(b.u|c.u))==0&&(b.u&~(a.u|c.u))==0&&(c.u&~(a.u|b.u))==0);
  array<int,9> row;copy(a.l.begin(),a.l.end(),row.begin());copy(b.l.begin(),b.l.end(),row.begin()+3);copy(cs.begin(),cs.end(),row.begin()+6);badrows.insert(row);bad++;return;
 }
 if(depth==3)return;
 for(int id:subtr[best])cover(unions,chosen|(1ULL<<id),depth+1,a,b);
}
void enumerate_bad_core(){for(int m=0;m<256;m++)if(pc(m)==3)triples.push_back(m);assert(triples.size()==56);
 for(int u=0;u<256;u++)for(int k=0;k<56;k++)if((triples[k]&u)==triples[k]){subtr[u].push_back(k);subbits[u]|=1ULL<<k;}
 map<array<int,8>,int> repr;
 for(int i=0;i<56;i++)for(int j=i+1;j<56;j++)for(int k=j+1;k<56;k++){
  A3 a{triples[i],triples[j],triples[k]};auto s=sig(a);int g=groups.size();gi[a]=g;groups.push_back({a,minimal_hits(a),a[0]|a[1]|a[2],s});repr.emplace(s,g);
 }
 cout<<"groups="<<groups.size()<<" types="<<repr.size()<<endl;
 for(auto [s,i]:repr){const Group &a=groups[i];long long start=bad;
  for(const Group& b:groups){
   if(b.sig<a.sig)continue; // choose a group with lex least Venn signature; C checked after construction or redundant
   bool flag[256]={};int n3=0;bool skip=false;
   for(int h:a.hit){for(int j:b.hit)if((h&j)==0){int u=h|j;if(pc(u)<3){skip=true;break;}if(!flag[u]&&pc(u)==3&&++n3>3){skip=true;break;}flag[u]=true;}if(skip)break;}
   if(skip)continue;
   vector<int> u;for(int j=0;j<256;j++)if(flag[j]){bool min=true;for(int k=(j-1)&j;k>0;k=(k-1)&j)if(flag[k]){min=false;break;}if(min)u.push_back(j);}
   assert(!u.empty());tested++;cover(u,0,0,a,b);
  }
  cout<<"type";for(int m:a.l)cout<<" "<<m;cout<<" bad completions "<<bad-start<<" unique "<<badrows.size()<<endl;
 }
 cout<<"tested pairs "<<tested<<" bad leaves "<<bad<<" unique rows "<<badrows.size()<<endl;
}

using A9=array<int,9>;
vector<int> bits(int m){vector<int> v;while(m){int b=m&-m;v.push_back(b);m-=b;}return v;}
// Returns true if there is an assignment to inner lists that blocks every repair plan.
// A plan is an array of 0 or a forbidden triple for each internal edge.
bool obstruction(const vector<A3>& plans,A3 &assigned){
 int best=-1,n=4;
 for(int i=0;i<(int)plans.size();i++){
  const auto &p=plans[i];bool sat=false;int count=0;
  for(int j=0;j<3;j++)if(p[j]){if(assigned[j]==p[j]){sat=true;break;}if(!assigned[j])count++;}
  if(sat)continue;
  if(!count)return false;
  if(count<n){n=count;best=i;}
 }
 if(best<0)return true;
 for(int j=0;j<3;j++)if(plans[best][j]&&!assigned[j]){assigned[j]=plans[best][j];if(obstruction(plans,assigned))return true;assigned[j]=0;}
 return false;
}
void plans_for_spokes(const A3& x,const array<int,6>& s,set<A3>& plans){
 int both[3];for(int i=0;i<3;i++)both[i]=s[2*i]|s[2*i+1];
 vector<pair<int,int>> conflicts;
 for(int i=0;i<3;i++)for(int j=i+1;j<3;j++)if(both[i]&both[j])conflicts.push_back({i,j});
 for(int o=0;o<(1<<(int)conflicts.size());o++){
  A3 p{};bool ok=true;
  for(int k=0;k<(int)conflicts.size();k++){
   auto [i,j]=conflicts[k];int r=(o>>k&1)?i:j;
   if(pc(both[r])!=2||p[r]){ok=false;break;}
   p[r]=both[r]|x[3-i-j];assert(pc(p[r])==3);
  }
  if(ok)plans.insert(p);
 }
}
void sp_rec(const A3& x,const array<int,6>& allowed,int i,array<int,6>& s,set<A3>& plans){
 if(i==6){plans_for_spokes(x,s,plans);return;}
 for(int b:bits(allowed[i])){s[i]=b;sp_rec(x,allowed,i+1,s,plans);}
}
set<A3> make_plans(const A9& a){
 set<A3> plans;
 for(int x0:bits(a[0]))for(int x1:bits(a[3]))for(int x2:bits(a[6])){
  if(x0==x1||x0==x2||x1==x2)continue;
  A3 x{x0,x1,x2};array<int,6> allowed,s;
  for(int i=0;i<3;i++)for(int j=0;j<2;j++){allowed[2*i+j]=a[3*i+1+j]&~(x[(i+1)%3]|x[(i+2)%3]);assert(allowed[2*i+j]);}
  sp_rec(x,allowed,0,s,plans);
 }
 return plans;
}
void verify_repairs(){long long rows=0,placements=0,bad=0,total_plans=0;
 for(const A9& r:badrows){rows++;
  for(int t=0;t<27;t++){
   A9 a=r;int n=t;for(int i=0;i<3;i++){swap(a[3*i],a[3*i+n%3]);n/=3;}
   const auto ps=make_plans(a);vector<A3> plans(ps.begin(),ps.end());A3 assigned{};placements++;total_plans+=plans.size();
   if(obstruction(plans,assigned)){bad++;if(bad<=20){cout<<"BAD ";for(int x:a)cout<<x<<" ";cout<<" inner:";for(int x:assigned)cout<<" "<<x;cout<<" plans="<<plans.size()<<endl;}}
  }
 }
 cout<<"rows="<<rows<<" placements="<<placements<<" plan clauses="<<total_plans<<" bad="<<bad<<"\n";
 assert(rows==907 && placements==24489 && total_plans==4954628 && bad==0);
}

int main(){enumerate_bad_core();assert(tested==86690 && bad==1207 && badrows.size()==907);verify_repairs();cout<<"PASS\n";}
