#include <algorithm>
#include <array>
#include <bitset>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <tuple>
#include <unordered_set>
#include <vector>
using namespace std;
constexpr int MAX=1024;
using Mask=bitset<MAX>;
struct Move { int x,y; vector<int> p; };
struct State { Mask s; int h; bool hor; array<int,6> p; bool operator==(const State& t) const {return s==t.s&&h==t.h&&hor==t.hor&&p==t.p;}};
struct Hash { size_t operator()(const State& t) const { size_t a=hash<Mask>{}(t.s); a=a*31+t.h; a=a*31+t.hor;for(int z:t.p)a=a*31+z;return a;}};
int H,W,B,R,N; int Bcount; vector<int> cycle; vector<int> idx; vector<array<int,4>> nbr, corners; vector<vector<int>> incident; vector<bool> inb; unordered_set<State,Hash> seen; uint64_t visits=0; int best=0,bestCorners=0; vector<pair<int,int>> path,bestPath; bool stop=false; uint64_t cap=0;
int r(int x){return x/B;} int c(int x){return x%B;} bool hor(int x,int y){return r(x)==r(y);} int id(int x,int y){return x*B+y;}
vector<int> blocks(const Mask& s,int x,int y){vector<int> p;for(int q:{x,y})for(int a:incident[q]){if(find(p.begin(),p.end(),a)!=p.end())continue;bool full=true;for(int b:corners[a])if(b!=x&&b!=y&&!s[b]){full=false;break;}if(full)p.push_back(a);}sort(p.begin(),p.end());return p;}
bool aligned(const vector<int>& P,const vector<int>& C){if(P.empty())return true;for(int a:C){bool ok=false;for(int b:P)if(r(a)!=r(b)&&c(a)!=c(b)){ok=true;break;}if(!ok)return false;}return true;}
vector<Move> moves(const Mask&s,int h,bool hh,const vector<int>& P){vector<Move> yes,no;for(int x:nbr[h])if(!s[x])for(int y:nbr[x])if(y!=x&&!s[y]){auto C=blocks(s,x,y);if(!aligned(P,C))continue;if(!C.empty())yes.push_back({x,y,C});else if(hor(x,y)!=hh)no.push_back({x,y,C});}return yes.empty()?no:yes;}
bool extend(const Mask&s,int n,int x){int i=idx[x];return i<0||n==0||s[cycle[(i+cycle.size()-1)%cycle.size()]]||s[cycle[(i+1)%cycle.size()]];}
int countCorners(const Mask&s){return s[id(2,2)]+s[id(2,W+1)]+s[id(H+1,2)]+s[id(H+1,W+1)];}
// In the remaining graph every unvisited perimeter vertex must occur in a
// simple path starting at h. A degree-one vertex must be the unique terminal.
// Its parity must match h. The perimeter set must also be reachable from h.
bool feasible(const Mask& s,int h,int n){
 int terminals=0;
 for(int x:cycle)if(!s[x]){
  int degree=0;for(int y:nbr[x])if(inb[y]&&(!s[y]||y==h))degree++;
  if(degree==0)return false;
  if(degree==1){if((r(x)+c(x)-r(h)-c(h))%2!=0||++terminals>1)return false;}
 }
 Mask vis;vector<int> todo;vis.set(h);todo.push_back(h);int left=Bcount-n;
 for(size_t i=0;i<todo.size()&&left>0;i++)for(int y:nbr[todo[i]])if(inb[y]&&!s[y]&&!vis[y]){vis.set(y);todo.push_back(y);if(idx[y]>=0)left--;}
 return left==0;
}
bool dfs(Mask s,int h,bool hh,const vector<int>& P,int n){if(cap&&visits>=cap){stop=true;return false;}visits++;int nc=countCorners(s);if(n>best){best=n;bestPath=path;if(best>=Bcount-4){cerr<<"best "<<best<<" / "<<Bcount<<" corners "<<nc<<" visits "<<visits<<"\n";}}bestCorners=max(bestCorners,nc);if(n==Bcount){bestPath=path;return true;}if(!feasible(s,h,n))return false;State key{};key.s=s;key.h=h;key.hor=hh;key.p.fill(-1);for(size_t i=0;i<P.size();i++)key.p[i]=P[i];if(seen.find(key)!=seen.end())return false;
 auto ms=moves(s,h,hh,P);sort(ms.begin(),ms.end(),[](auto&a,auto&b){return (idx[a.x]>=0)+(idx[a.y]>=0)>(idx[b.x]>=0)+(idx[b.y]>=0);});
 for(const auto&m:ms){if(!inb[m.x]||!inb[m.y])continue;if(!extend(s,n,m.x))continue;Mask t=s;t.set(m.x);int nn=n+(idx[m.x]>=0);if(!extend(t,nn,m.y))continue;t.set(m.y);nn+=(idx[m.y]>=0);path.push_back({m.x,m.y});if(dfs(t,m.y,hor(m.x,m.y),m.p,nn))return true;path.pop_back();if(stop)return false;}
 if(seen.size()<2000000)seen.insert(key);return false;}
int main(int argc,char**argv){if(argc<3)return 2;H=atoi(argv[1]);W=atoi(argv[2]);if(argc>=4)cap=stoull(argv[3]);B=W+4;R=H+4;N=B*R;if(N>MAX||H<3||W<3||H%2==0||W%2==0)return 2;idx.assign(N,-1);inb.assign(N,false);nbr.resize(N);incident.resize(N);corners.resize(N);for(int i=1;i<R-1;i++)for(int j=1;j<B-1;j++){int a=id(i,j);nbr[a]={a-B,a+B,a-1,a+1};}for(int i=0;i<R-1;i++)for(int j=0;j<B-1;j++){int a=id(i,j);corners[a]={a,a+1,a+B,a+B+1};for(int z:corners[a])incident[z].push_back(a);}for(int i=2;i<H+2;i++)for(int j=2;j<W+2;j++)inb[id(i,j)]=true;for(int j=2;j<W+1;j++)cycle.push_back(id(2,j));for(int i=2;i<H+1;i++)cycle.push_back(id(i,W+1));for(int j=W+1;j>2;j--)cycle.push_back(id(H+1,j));for(int i=H+1;i>2;i--)cycle.push_back(id(i,2));Bcount=cycle.size();for(int i=0;i<Bcount;i++)idx[cycle[i]]=i;
 bool found=false;for(int i=2;i<=2+(H-1)/2&&!found&&!stop;i++)for(int j=2;j<=2+(W-1)/2&&!found&&!stop;j++){if((i+j)%2==0)continue;int x=id(i,j);for(int y:nbr[x]){if(!inb[y])continue;Mask s;s.set(x);s.set(y);path={{x,y}};if(dfs(s,y,hor(x,y),{},(idx[x]>=0)+(idx[y]>=0))){found=true;break;}if(stop)break;}}
 cout<<H<<"x"<<W<<" visits="<<visits<<" seen="<<seen.size()<<" max="<<best<<"/"<<Bcount<<" corners="<<bestCorners<<" found="<<found<<" capped="<<stop<<"\n";for(auto [x,y]:bestPath)cout<<"(("<<r(x)-2<<","<<c(x)-2<<"),("<<r(y)-2<<","<<c(y)-2<<")) ";cout<<"\n";
}
