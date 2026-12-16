#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using namespace std;
using Mask=uint16_t;
const int N=15,S=5;
Mask bit(int i){return Mask(1)<<i;}
int pop(Mask x){return __builtin_popcount(x);}
using Part=array<Mask,S>;
struct Constraints{
 array<uint8_t,N> p; vector<Mask> lines;
 bool operator<(const Constraints&b)const{return p==b.p?lines<b.lines:p<b.p;}
};
Part src,dst;
vector<Mask> required;
Mask P=0;
array<uint8_t,N> goalrep;
Part targetGoal;
uint64_t nodes=0,normalized=0,paths=0,bad=0,dfs_nodes=0,maxdepth=0;
set<Constraints> done;
vector<Mask> fail_lines;
Constraints fail_c;
Mask cls(Mask x,const Constraints&c){Mask y=0;while(x){int i=__builtin_ctz(x);x^=bit(i);y|=bit(c.p[i]);}return y;}
Mask sat(Mask x,const Constraints&c){Mask y=cls(x,c),z=0;for(int i=0;i<N;i++)if(y&bit(c.p[i]))z|=bit(i);return z;}
bool forbidden(Mask t,const Constraints&c){if(pop(cls(t,c))<3)return true;for(auto l:c.lines)if((t&l)==t)return true;return false;}
void mergeclass(Constraints&c,int a,int b){a=c.p[a];b=c.p[b];if(a>b)swap(a,b);for(auto& x:c.p)if(x==b)x=a;}
bool consistent(Constraints&c){for(int i=0;i<N;i++)if(bool(P&bit(i))!=bool(P&bit(c.p[i])))return false;for(int i=0;i<S;i++)for(int j=0;j<i;j++)if(c.p[i]==c.p[j])return false;for(auto t:required)if(forbidden(t,c))return false;return true;}
using Path=vector<Part>;
uint64_t key(const Part&a){uint64_t k=0;for(int i=0;i<S-1;i++)k|=uint64_t(a[i])<<(N*i);return k;}
Mask goal(Mask x){Mask y=0;while(x){int i=__builtin_ctz(x);x^=bit(i);y|=bit(goalrep[i]);}return y;}
int wrong(const Part&a){int w=0;for(int i=0;i<S;i++)w+=pop(goal(a[i])&~targetGoal[i]);return w;}
struct Edge{int i,j;Mask a,b;int score;};
array<bool,1<<N> valid;
unordered_map<uint64_t,int> seen;
// Exact depth-first search; only prune by the W/2 lower bound and a previous failed state at larger budget.
bool route(Part &a,int rem,Path& path){
 dfs_nodes++; int w=wrong(a);if(w==0)return true;if(w>2*rem)return false;
 auto k=key(a);auto it=seen.find(k);if(it!=seen.end()&&it->second>=rem)return false;
 vector<Edge> edges;edges.reserve(90);
 for(int i=0;i<S;i++)for(int j=i+1;j<S;j++){
  Mask A=a[i],B=a[j];for(Mask x=A;x;x&=x-1){Mask aa=x&-x;for(Mask y=B;y;y&=y-1){Mask bb=y&-y;Mask u=A^aa^bb,v=B^aa^bb;if(!valid[u]||!valid[v])continue;int score=pop(goal(u)&targetGoal[i])+pop(goal(v)&targetGoal[j])-pop(goal(A)&targetGoal[i])-pop(goal(B)&targetGoal[j]);if(w-score>2*(rem-1))continue;edges.push_back({i,j,aa,bb,score});}}
 }
 stable_sort(edges.begin(),edges.end(),[](auto&x,auto&y){return x.score>y.score;});
 for(auto e:edges){auto x=e.a^e.b;a[e.i]^=x;a[e.j]^=x;path.push_back(a);if(route(a,rem-1,path))return true;path.pop_back();a[e.i]^=x;a[e.j]^=x;}
 seen[k]=rem;return false;
}
bool findpath(const Constraints&c,Path&path){for(int i=0;i<N;i++)goalrep[i]=(P&bit(i))?i:c.p[i];for(int i=0;i<S;i++)targetGoal[i]=goal(dst[i]);valid.fill(false);for(int i=0;i<N;i++)for(int j=0;j<i;j++)for(int k=0;k<j;k++){Mask t=bit(i)|bit(j)|bit(k);valid[t]=!forbidden(t,c);}seen.clear();Part a=src;path={src};return route(a,5,path);}
void printc(const Constraints&c){cerr<<"parallel:";for(int i=0;i<N;i++)cerr<<" "<<int(c.p[i]);cerr<<"\nlines:";for(auto l:c.lines){cerr<<" {";for(int i=0;i<N;i++)if(l&bit(i))cerr<<i<<",";cerr<<"}";}cerr<<"\n";}
bool check(Constraints c,int depth=0){
 nodes++;maxdepth=max(maxdepth,uint64_t(depth));
 for(auto&l:c.lines)l=sat(l,c);
 c.lines.erase(remove_if(c.lines.begin(),c.lines.end(),[&](Mask l){return pop(cls(l,c))<3;}),c.lines.end());
 sort(c.lines.begin(),c.lines.end());c.lines.erase(unique(c.lines.begin(),c.lines.end()),c.lines.end());
 if(!consistent(c))return true;
 if(done.contains(c))return true;
 // A line through the unique possible nontrivial actual parallel class cannot contain two other classes.
 for(auto l:c.lines)if(l&P){Mask x=cls(l&~P,c);if(pop(x)>=2){int a=__builtin_ctz(x);x^=bit(a);int b=__builtin_ctz(x);Constraints d=c;mergeclass(d,a,b);bool ok=check(d,depth+1);if(ok)done.insert(c);return ok;}}
 // When two required rank-two flats share two classes, an actual completion either identifies those classes or merges flats.
 for(int i=0;i<(int)c.lines.size();i++)for(int j=0;j<i;j++){
  Mask x=cls(c.lines[i]&c.lines[j],c);if(pop(x)>=2){
   int a=__builtin_ctz(x);x^=bit(a);int b=__builtin_ctz(x);
   Constraints d=c;mergeclass(d,a,b);if(!check(d,depth+1))return false;
   d=c;d.lines[j]|=d.lines[i];d.lines.erase(d.lines.begin()+i);if(!check(d,depth+1))return false;
   done.insert(c);return true;
  }
 }
 normalized++;
 if(normalized%1000==0)cerr<<"states "<<normalized<<" nodes "<<nodes<<" dfs "<<dfs_nodes<<" depth "<<maxdepth<<" memo "<<done.size()<<"\n";
 Path path;
 if(!findpath(c,path)){bad++;fail_c=c;cerr<<"FAIL relaxed state\n";printc(c);return false;}
 paths++;
 // Any completion invalidating this exact path must forbid one of the visited triples.
 set<Mask> todo;
 for(auto p:path)for(auto t:p)if(find(required.begin(),required.end(),t)==required.end())todo.insert(t);
 // Order by most overlap with current forced flats, to find strong obstructions first.
 vector<Mask> v(todo.begin(),todo.end());stable_sort(v.begin(),v.end(),[&](Mask a,Mask b){auto score=[&](Mask t){int s=0;for(auto l:c.lines)s+=pop(cls(t&l,c))>=2;return s;};return score(a)>score(b);});
 for(auto t:v){Constraints d=c;d.lines.push_back(t);if(!check(d,depth+1))return false;}
 done.insert(c);return true;
}
int main(){Constraints c;for(int i=0;i<N;i++)c.p[i]=i;for(int i=0;i<S;i++){Mask p=bit(S+2*i)|bit(S+2*i+1);src[i]=p|bit(i);dst[i]=p|bit((i+S-1)%S);required.push_back(src[i]);required.push_back(dst[i]);c.lines.push_back(p|bit((i+1)%S)|bit((i+3)%S));}int profiles=0; for(int m=-1;m<S;m++){for(int a=0;a<(1<<S);a++){if(m>=0&&(a&(1<<m|1<<((m+1)%S))))continue;P=m<0?0:bit(m);for(int i=0;i<S;i++)if(a>>i&1)P|=bit(S+2*i);Constraints d=c;if(P){int first=__builtin_ctz(P);for(int i=first+1;i<N;i++)if(P&bit(i))mergeclass(d,first,i);}done.clear();profiles++;if(!check(d)){cerr<<"profile P="<<P<<"\n";cout<<"FAIL profiles="<<profiles<<" nodes="<<nodes<<" normalized="<<normalized<<" dfs="<<dfs_nodes<<"\n";return 1;}cerr<<"profile "<<profiles<<" P="<<P<<" passed, normalized="<<normalized<<" nodes="<<nodes<<"\n";}}cout<<"PASS profiles="<<profiles<<" nodes="<<nodes<<" normalized="<<normalized<<" paths="<<paths<<" dfs="<<dfs_nodes<<" depth="<<maxdepth<<"\n";return 0;}
