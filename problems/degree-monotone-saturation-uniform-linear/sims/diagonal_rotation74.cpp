#include <algorithm>
#include <bit>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <string>
#include <unordered_set>
#include <vector>
using namespace std;using U=uint64_t;
int n,L,girth=7;U def=0;vector<U> adj;uint64_t nodes=0,dead=0,bad=0,leaves=0,rotations=0,maxrot=0,patterns=0,budget=0;
bool stopAtFirst=true;
struct Closure{bool reject=false;U endpoints=0;vector<U> endpairs;};
Closure close_paths(){Closure c;c.endpairs.assign(L,0);vector<string> Q;unordered_set<string> seen;string s(L,0);for(int i=0;i<L;++i)s[i]=char(i);Q.push_back(s);seen.insert(s);for(size_t qi=0;qi<Q.size();++qi){string p=Q[qi];int a=p.front(),b=p.back();U ep=(U(1)<<a)|(U(1)<<b);c.endpoints|=ep;c.endpairs[a]|=U(1)<<b;c.endpairs[b]|=U(1)<<a;if((ep&def)||(adj[a]&(U(1)<<b))){c.reject=true;break;}for(int direction=0;direction<2;++direction){int x=p.front();U A=adj[x];for(int j=2;j<L-1;++j)if(A&(U(1)<<p[j])){string t=p;reverse(t.begin(),t.begin()+j);if(t.front()>t.back())reverse(t.begin(),t.end());if(seen.insert(t).second)Q.push_back(move(t));}reverse(p.begin(),p.end());}}rotations+=Q.size();maxrot=max<uint64_t>(maxrot,Q.size());return c;}
void add(int a,int b){adj[a]|=U(1)<<b;adj[b]|=U(1)<<a;}void del(int a,int b){adj[a]&=~(U(1)<<b);adj[b]&=~(U(1)<<a);}
U near(int x){U vis=U(1)<<x,fr=vis;for(int d=0;d<girth-2;++d){U next=0;while(fr){int i=countr_zero(fr);fr&=fr-1;next|=adj[i];}fr=next&~vis;vis|=fr;}return vis;}
void printGraph(const Closure &c){cout<<"LEAF n="<<n<<" endpoints="<<popcount(c.endpoints)<<" chords=";for(int a=0;a<n;++a)for(int b=a+2;b<n;++b)if(adj[a]&(U(1)<<b))cout<<a<<'-'<<b<<',';cout<<"\n";}
bool dfs(){++nodes;if(budget&&nodes>budget){cerr<<"BUDGET n="<<n<<"\n";exit(3);}auto c=close_paths();if(c.reject){++bad;return false;}int best=-1,bscore=100000;vector<int> choices;
 // Every missing degree must eventually be filled. Prefer mandatory rotation endpoints,
 // but any vertex is safe to branch on. This is a necessary-condition-only search.
 for(int x=0;x<L;++x)if(popcount(adj[x])<3){int need=3-popcount(adj[x]);U forbidden=near(x)|c.endpairs[x];vector<int>A;for(int y=0;y<L;++y)if(!(forbidden>>y&1)&&popcount(adj[y])<3)A.push_back(y);if((int)A.size()<need){++dead;return false;}int score=(need==1?A.size():A.size()*(A.size()-1)/2)*2+!(c.endpoints>>x&1);if(score<bscore){best=x;bscore=score;choices=move(A);}}
 if(best<0){++leaves;if(leaves<=3)printGraph(c);return stopAtFirst;}
 int need=3-popcount(adj[best]);if(need==1){for(int y:choices){add(best,y);bool done=dfs();del(best,y);if(done)return true;}}else{assert(need==2);for(size_t i=0;i<choices.size();++i){int y=choices[i];add(best,y);U forbidden=near(best);for(size_t j=i+1;j<choices.size();++j){int z=choices[j];if(forbidden>>z&1)continue;add(best,z);bool done=dfs();del(best,z);if(done){del(best,y);return true;}}del(best,y);}}return false;}
int main(int argc,char**argv){int lo=atoi(argv[1]),hi=atoi(argv[2]);if(argc>3)stopAtFirst=atoi(argv[3]);if(argc>4)budget=strtoull(argv[4],nullptr,10);for(n=lo;n<=hi;n+=2){L=n-1;nodes=dead=bad=leaves=rotations=maxrot=patterns=0;bool found=false;for(int i=6;i<L-1&&!found;++i)for(int j=i+5;j<L-1&&!found;++j){adj.assign(n,0);for(int p=0;p+1<L;++p)add(p,p+1);def=(U(1)<<1)|(U(1)<<i)|(U(1)<<j);add(1,L);add(i,L);add(j,L);++patterns;found=dfs();}cout<<"TOTAL n="<<n<<" found="<<found<<" patterns="<<patterns<<" nodes="<<nodes<<" dead="<<dead<<" bad="<<bad<<" leaves="<<leaves<<" rotations="<<rotations<<" maxrot="<<maxrot<<endl;}}
