#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <cstdint>
#include <cstdlib>
using namespace std;
constexpr int W=160, SZ=W*W, C0=80*W+80;
const int dirs[4]={1,-1,W,-W};
struct Pos {int a[8];int n=0;void add(int p){for(int i=0;i<n;++i)if(a[i]==p)return;a[n++]=p;}};
struct Move {int x,y;bool hor;Pos c;};
bool board[SZ];uint8_t fill5[SZ];int lim,side=5;bool recent=false;vector<pair<int,int>> path;uint64_t nodes[60];
Pos completion(int x,int y){Pos c;auto full=[&](int p){return board[p]||p==x||p==y;};for(int v:{x,y})for(int a:{0,-1,-W,-W-1}){int p=v+a;if(full(p)&&full(p+1)&&full(p+W)&&full(p+W+1))c.add(p);}return c;}
bool allowed(Pos const&c,Pos const&p){if(!p.n)return true;for(int i=0;i<c.n;++i){bool ok=false;for(int j=0;j<p.n;++j)if(c.a[i]/W!=p.a[j]/W&&c.a[i]%W!=p.a[j]%W){ok=true;break;}if(!ok)return false;}return true;}
int moves(int h,bool hor,Pos const&p,Move*all){int n=0;bool forced=false;for(int d:dirs){int x=h+d;if(board[x])continue;for(int e:dirs){int y=x+e;if(board[y])continue;bool ho=abs(e)==1;auto c=completion(x,y);if(!allowed(c,p)||(!c.n&&ho==hor))continue;if(c.n){if(!forced){n=0;forced=true;}}else if(forced)continue;all[n++]={x,y,ho,c};}}return n;}
bool add(int p){board[p]=true;bool found=false;for(int i=0;i<side;++i)for(int j=0;j<side;++j)if(++fill5[p-i*W-j]==side*side)found=true;return found;}
void rem(int p){board[p]=false;for(int i=0;i<side;++i)for(int j=0;j<side;++j)--fill5[p-i*W-j];}
void printpath(){for(auto [x,y]:path)cout<<x/W-80<<" "<<x%W-80<<" "<<y/W-80<<" "<<y%W-80<<"\n";cout.flush();}
bool dfs(int h,bool hor,Pos const&p,int t){++nodes[t];if(t==lim)return false;Move all[16];int n=moves(h,hor,p,all);for(int i=0;i<n;++i){auto&m=all[i];bool a=add(m.x),b=add(m.y);path.emplace_back(m.x,m.y);if(a||b){++nodes[t+1];cout<<"FOUND side="<<side<<" recent="<<recent<<" turns="<<t+1<<"\n";printpath();return true;}if(dfs(m.y,m.hor,(recent||m.c.n)?m.c:p,t+1))return true;path.pop_back();rem(m.x);rem(m.y);}return false;}
int main(int argc,char**argv){lim=atoi(argv[1]);recent=atoi(argv[2]);if(argc>=4)side=atoi(argv[3]);if(lim>34||side>8){cerr<<"bound too large for padding/counter";return 2;}int x=C0,y=x+1,z=y+W,w=x+W;add(x);add(y);add(z);add(w);path={{x,y},{z,w}};Pos p;p.add(x);bool yes=dfs(w,true,p,2);if(!yes)cout<<"NO side="<<side<<" recent="<<recent<<" lim="<<lim<<"\n";for(int i=2;i<=lim;++i)cout<<i<<" "<<nodes[i]<<"\n";}
