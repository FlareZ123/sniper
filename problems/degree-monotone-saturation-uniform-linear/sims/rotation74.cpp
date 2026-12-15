#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <queue>
#include <string>
#include <unordered_set>
#include <vector>
using namespace std;
using U=uint64_t;
int n,girth=7;
vector<U> adj;
uint64_t nodes=0,dead=0,cyclic=0,leaves=0,rotations=0,maxrot=0;
uint64_t budget=0;
bool stopAtFirst=true;
struct Closure {bool cycle=false; U endpoints=0; vector<U> endpairs; size_t states=0;};
Closure close_paths(){
 Closure c;c.endpairs.assign(n,0);
 vector<string> Q;unordered_set<string> seen;
 string s(n,0);for(int i=0;i<n;++i)s[i]=char(i);
 Q.push_back(s);seen.insert(s);
 for(size_t qi=0;qi<Q.size();++qi){
  string p=Q[qi];int a=p.front(),b=p.back();c.endpoints|=(U(1)<<a)|(U(1)<<b);c.endpairs[a]|=U(1)<<b;c.endpairs[b]|=U(1)<<a;
  if(adj[a]&(U(1)<<b)){c.cycle=true;break;}
  for(int direction=0;direction<2;++direction){
   int x=p.front();U A=adj[x];
   for(int j=2;j<n-1;++j)if(A&(U(1)<<p[j])){
    string t=p;reverse(t.begin(),t.begin()+j);if(t.front()>t.back())reverse(t.begin(),t.end());
    if(seen.insert(t).second)Q.push_back(move(t));
   }
   reverse(p.begin(),p.end());
  }
 }
 c.states=Q.size();rotations+=c.states;maxrot=max<uint64_t>(maxrot,c.states);return c;
}
U near(int x){U vis=U(1)<<x,fr=vis;for(int d=0;d<girth-2;++d){U next=0;while(fr){int i=countr_zero(fr);fr&=fr-1;next|=adj[i];}fr=next&~vis;vis|=fr;}return vis;}
void add(int a,int b){adj[a]|=U(1)<<b;adj[b]|=U(1)<<a;}
void del(int a,int b){adj[a]&=~(U(1)<<b);adj[b]&=~(U(1)<<a);}
void printGraph(const Closure &c){cout<<"LEAF n="<<n<<" endpoints="<<popcount(c.endpoints)<<" states="<<c.states<<" chords=";for(int a=0;a<n;++a)for(int b=a+2;b<n;++b)if(adj[a]&(U(1)<<b))cout<<a<<'-'<<b<<',';cout<<"\n";}
bool dfs(){
 ++nodes;if(budget&&nodes>budget){cerr<<"BUDGET\n";exit(3);}auto c=close_paths();if(c.cycle){++cyclic;return false;}
 int best=-1,bscore=100000;vector<int> choices;
 for(int x=0;x<n;++x)if((c.endpoints>>x&1)&&popcount(adj[x])<3){
  int need=3-popcount(adj[x]);U forbidden=near(x)|c.endpairs[x];vector<int> A;for(int y=0;y<n;++y)if(!(forbidden>>y&1)&&popcount(adj[y])<3)A.push_back(y);
  if((int)A.size()<need){++dead;return false;}
  int score=need==1?A.size():A.size()*(A.size()-1)/2;
  if(score<bscore){best=x;bscore=score;choices=move(A);}
 }
 if(best<0){
  bool deficient=false;for(U a:adj)if(popcount(a)<3)deficient=true;
  if(!deficient){++dead;return false;}
  ++leaves;if(leaves<=3)printGraph(c);return stopAtFirst;
 }
 int need=3-popcount(adj[best]);
 if(need==1){for(int y:choices){add(best,y);bool done=dfs();del(best,y);if(done)return true;}}
 else{assert(need==2);for(size_t i=0;i<choices.size();++i){int y=choices[i];add(best,y);U forbidden=near(best);for(size_t j=i+1;j<choices.size();++j){int z=choices[j];if(forbidden>>z&1)continue;add(best,z);bool done=dfs();del(best,z);if(done){del(best,y);return true;}}del(best,y);}}
 return false;
}
int main(int argc,char**argv){int lo=atoi(argv[1]),hi=atoi(argv[2]);if(argc>3)girth=atoi(argv[3]);if(argc>4)stopAtFirst=atoi(argv[4]);if(argc>5)budget=strtoull(argv[5],nullptr,10);for(n=lo;n<=hi;++n){adj.assign(n,0);for(int i=0;i+1<n;++i)add(i,i+1);nodes=dead=cyclic=leaves=rotations=maxrot=0;bool found=dfs();cout<<"TOTAL n="<<n<<" girth="<<girth<<" found="<<found<<" nodes="<<nodes<<" dead="<<dead<<" cyclic="<<cyclic<<" leaves="<<leaves<<" rotations="<<rotations<<" maxrot="<<maxrot<<endl;}}
