// Exact enumeration of lattice orthogonal rep-4 sets by contraction-map closure.
// C++17, no external dependencies.  Source and target cells indexed row-major.
#include <algorithm>
#include <array>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <set>
#include <string>
#include <vector>
using namespace std;
struct Map {int x,y,w,h,swap,sx,sy,mask; vector<int> child,parent;};
struct Search {
 int W,H,N,QN; bool residual; vector<Map> maps; vector<vector<unsigned char>> compatible; vector<int> side[4],chosen,cells,covered; vector<unsigned char> in,used; vector<int> minId;
 uint64_t tries[5]{},passes[5]{},leaves=0,exact=0,invalid=0; set<string> shapes; set<string> surprises; uint64_t family=0;
 Search(int w,int h,bool rr):W(w),H(h),N(w*h),QN(4*w*h),residual(rr),in(N),used(QN){
  for(int s=0;s<2;s++) {int tw=s?H:W,th=s?W:H;if(tw>2*W||th>2*H)continue;for(int y=0;y+th<=2*H;y++)for(int x=0;x+tw<=2*W;x++)for(int sx=0;sx<2;sx++)for(int sy=0;sy<2;sy++){
   Map m{x,y,tw,th,s,sx,sy,(x==0?1:0)|(x+tw==2*W?2:0)|(y==0?4:0)|(y+th==2*H?8:0),{}, {}};m.child.resize(N);m.parent.resize(N);
   for(int a=0;a<N;a++){int X=a%W,Y=a/W,u=s?Y:X,v=s?X:Y;if(sx)u=tw-1-u;if(sy)v=th-1-v;u+=x;v+=y;m.child[a]=u+2*W*v;m.parent[a]=u/2+W*(v/2);}
   int id=maps.size();maps.push_back(move(m));for(int i=0;i<4;i++)if(maps.back().mask&(1<<i))side[i].push_back(id);
  }}
  int M=maps.size();compatible.assign(M,vector<unsigned char>(M,1));
  for(int i=0;i<M;i++)for(int j=0;j<=i;j++){auto&a=maps[i];auto&b=maps[j];bool axb=a.x<=b.x&&b.x+b.w<=a.x+a.w, bxa=b.x<=a.x&&a.x+a.w<=b.x+b.w, ayb=a.y<=b.y&&b.y+b.h<=a.y+a.h,bya=b.y<=a.y&&a.y+a.h<=b.y+b.h;compatible[i][j]=compatible[j][i]=!((axb&&bya)||(bxa&&ayb));}
  in[0]=1;cells.push_back(0);minId.assign(4,0);
 }
 bool addImage(int id,int p){auto&m=maps[id];int q=m.child[p];if(used[q])return false;used[q]=1;covered.push_back(q);int a=m.parent[p];if(!in[a]){in[a]=1;cells.push_back(a);}return true;}
 bool extend(int id,size_t old){for(size_t k=0;k<old;k++)if(!addImage(id,cells[k]))return false;for(size_t k=old;k<cells.size();k++){int p=cells[k];for(int j:chosen)if(!addImage(j,p))return false;}return true;}
 void undo(size_t n,size_t q){while(cells.size()>n){in[cells.back()]=0;cells.pop_back();}while(covered.size()>q){used[covered.back()]=0;covered.pop_back();}}
 bool isolated()const{for(int i:chosen){auto&a=maps[i];bool overlap=false;for(int j:chosen)if(i!=j){auto&b=maps[j];if(max(a.x,b.x)<min(a.x+a.w,b.x+b.w)&&max(a.y,b.y)<min(a.y+a.h,b.y+b.h)){overlap=true;break;}}if(!overlap)return true;}return false;}
 bool connected()const{vector<unsigned char> seen(N);vector<int> q{0};seen[0]=1;for(size_t i=0;i<q.size();i++){int p=q[i],x=p%W,y=p/W;auto push=[&](int a){if(in[a]&&!seen[a]){seen[a]=1;q.push_back(a);}};if(x)push(p-1);if(x+1<W)push(p+1);if(y)push(p-W);if(y+1<H)push(p+W);}return q.size()==cells.size();}
 string canonical()const{string best;for(int s=0;s<=(W==H);s++)for(int a=0;a<2;a++)for(int b=0;b<2;b++){string z(N,'0');for(int p:cells){int x=p%W,y=p/W;if(s)swap(x,y);if(a)x=W-1-x;if(b)y=H-1-y;z[x+W*y]='1';}if(best.empty()||z<best)best=z;}return best;}
 bool known()const{if((int)cells.size()==N)return true;for(int sx=0;sx<2;sx++)for(int sy=0;sy<2;sy++){int minx=W,miny=H,maxx=-1,maxy=-1,count=0;for(int y=0;y<H;y++)for(int x=0;x<W;x++){int u=sx?W-1-x:x,v=sy?H-1-y:y;if(!in[u+W*v]){minx=min(minx,x);miny=min(miny,y);maxx=max(maxx,x);maxy=max(maxy,y);count++;}}if(maxx!=W-1||maxy!=H-1||minx<=0||miny<=0||count!=(W-minx)*(H-miny))continue;int a=minx,b=W-a,c=miny,d=H-c;if((a==b&&c==d)||(a==b&&a==c&&d==2*a)||(a==b&&a==d&&c==2*a)||(c==d&&c==a&&b==2*c)||(c==d&&c==b&&a==2*c))return true;}return false;}
 void leaf(){leaves++;int xmax=0,ymax=0;for(int p:cells){xmax=max(xmax,p%W);ymax=max(ymax,p/W);}if(xmax!=W-1||ymax!=H-1||!connected()){invalid++;return;}exact++;string k=canonical();if(shapes.insert(k).second){if(known())family++;else{surprises.insert(k);cerr<<"SURPRISE "<<W<<"x"<<H<<" area="<<cells.size()<<"\n";for(int y=H-1;y>=0;y--){for(int x=0;x<W;x++)cerr<<(in[x+W*y]?'#':'.');cerr<<"\n";}for(int id:chosen){auto&m=maps[id];cerr<<" map "<<m.x<<","<<m.y<<" "<<m.w<<"x"<<m.h<<" swap="<<m.swap<<" sx="<<m.sx<<" sy="<<m.sy<<"\n";}}}}
 // Canonical anchor enumeration: the first BL map is unique by crossed boxes.
 // For an uncovered extreme side, choose its least-ID map in the completed set.
 // Future choices respecting this lower bound make the path unique.
 void rec(int mask,int fillLow){int k=chosen.size();if(k==4){if(mask==15)leaf();return;}int missing=-1;for(int s=0;s<4;s++)if(!(mask&(1<<s))){missing=s;break;}bool fill=missing<0;int M=fill?maps.size():side[missing].size();for(int idx=fill?fillLow:0;idx<M;idx++){int id=fill?idx:side[missing][idx];auto&m=maps[id];if((m.mask&5)==5)continue;bool ok=true;for(int s=0;s<4;s++)if((m.mask&(1<<s))&&id<minId[s]){ok=false;break;}if(!ok)continue;for(int j:chosen)if(!compatible[id][j]){ok=false;break;}if(!ok)continue;int newmask=mask|m.mask;if(k==3&&newmask!=15)continue;chosen.push_back(id);if(residual&&k==3&&isolated()){chosen.pop_back();continue;}tries[k+1]++;size_t old=cells.size(),q=covered.size();if(extend(id,old)){passes[k+1]++;int prev=-1;if(!fill){prev=minId[missing];minId[missing]=id+1;}rec(newmask,fill?id+1:0);if(!fill)minId[missing]=prev;}undo(old,q);chosen.pop_back();}}
 void run(){auto t=chrono::steady_clock::now();for(int id:side[0])if((maps[id].mask&5)==5){chosen.push_back(id);tries[1]++;if(extend(id,1)){passes[1]++;rec(maps[id].mask,0);}undo(1,0);chosen.pop_back();}double sec=chrono::duration<double>(chrono::steady_clock::now()-t).count();cout<<W<<"x"<<H<<" maps="<<maps.size()<<" tries=";for(int k=1;k<=4;k++)cout<<(k==1?"":"/")<<tries[k];cout<<" passes=";for(int k=1;k<=4;k++)cout<<(k==1?"":"/")<<passes[k];cout<<" leaves="<<leaves<<" invalid="<<invalid<<" tilings="<<exact<<" shapes="<<shapes.size()<<" known="<<family<<" surprises="<<surprises.size()<<" seconds="<<sec<<endl;}
};
int main(int argc,char**argv){if(argc<3){cerr<<"usage: box_search W H [residual] OR box_search MAXW 0 [residual]\n";return 2;}int W=atoi(argv[1]),H=atoi(argv[2]);bool residual=argc>=4&&atoi(argv[3]);if(H){Search s(W,H,residual);s.run();}else for(int w=1;w<=W;w++)for(int h=max(1,(w+1)/2);h<=w;h++){Search s(w,h,residual);s.run();}return 0;}
