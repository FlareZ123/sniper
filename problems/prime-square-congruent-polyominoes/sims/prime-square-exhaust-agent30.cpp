#include <array>
#include <vector>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <algorithm>
#include <numeric>
#include <chrono>
#include <cstring>
using namespace std;
constexpr int W=32, MAX=23;
int p,fullmask;
uint8_t state[W*W]; // 0 unseen, 1 frontier, 2 occupied, 3 rejected at this level
int untried[4*MAX+10], cells[MAX];
uint32_t board[MAX+2]; // actual rows 1..p; sentinel rows 0,p+1 full
struct Ori { int w,h,anchor; uint32_t rows[MAX]; } ori[8];
int nor;
uint64_t shapes=0,passed=0,solves=0,nodes=0,success=0,bars=0;
int solOri[MAX],solR[MAX],solC[MAX];
int part=-1,nparts=1;
uint64_t skipped=0;
bool stopAtFirst=false;
inline bool noIsolates(){
 for(int r=1;r<=p;r++){
  uint32_t e=fullmask^board[r];
  if(e & ~((e<<1)|(e>>1)|(fullmask^board[r-1])|(fullmask^board[r+1]))) return false;
 }
 return true;
}
inline bool componentsOK(){
 uint32_t rem[MAX+2]={};int total=0;
 for(int r=1;r<=p;r++){rem[r]=fullmask^board[r];total+=__builtin_popcount(rem[r]);}
 while(total){int r=1;while(!rem[r])++r;uint32_t vis[MAX+2]={};vis[r]=rem[r]&-rem[r];bool changed;
  do{changed=false;for(int a=1;a<=p;a++){uint32_t v=vis[a];uint32_t next=rem[a]&(v|(v<<1)|(v>>1)|vis[a-1]|vis[a+1]);while(next!=v){v=next;next=rem[a]&(v|(v<<1)|(v>>1)|vis[a-1]|vis[a+1]);}if(v!=vis[a]){vis[a]=v;changed=true;}}
   for(int a=p;a>=1;a--){uint32_t v=vis[a],next=rem[a]&(v|(v<<1)|(v>>1)|vis[a-1]|vis[a+1]);while(next!=v){v=next;next=rem[a]&(v|(v<<1)|(v>>1)|vis[a-1]|vis[a+1]);}if(v!=vis[a]){vis[a]=v;changed=true;}}
  }while(changed);
  int count=0;for(int a=1;a<=p;a++){count+=__builtin_popcount(vis[a]);rem[a]^=vis[a];}if(count%p)return false;total-=count;
 }
 return true;
}
bool tile(int k,int firstrow){
 ++nodes;
 int r=firstrow;while(r<=p&&board[r]==(uint32_t)fullmask)++r;
 if(r>p)return true;
 int c=__builtin_ctz(fullmask^board[r]);
 for(int o=0;o<nor;o++){
  const Ori &a=ori[o];int t=c-a.anchor;
  if(t<0||t+a.w>p||r+a.h>p+1)continue;
  bool ok=true;for(int j=0;j<a.h;j++)if(board[r+j]&(a.rows[j]<<t)){ok=false;break;}if(!ok)continue;
  for(int j=0;j<a.h;j++)board[r+j]|=a.rows[j]<<t;
  solOri[k]=o;solR[k]=r-1;solC[k]=t;
  // Cheap isolated-cell rejection; full component test only in the late search.
  if(noIsolates() && (k<5||k%3!=2||componentsOK()) && tile(k+1,r))return true;
  for(int j=0;j<a.h;j++)board[r+j]^=a.rows[j]<<t;
 }
 return false;
}
void testshape(){
 ++shapes;
 if(part>=0 && (shapes-1)%nparts!=(uint64_t)part){++skipped;return;}
 int bal=0,minx=p,miny=p,maxx=0,maxy=0;uint32_t orig[MAX]={},trans[MAX]={};
 for(int i=0;i<p;i++){int x=cells[i]%W,y=cells[i]/W;bal+=((x+y)&1)?-1:1;maxx=max(maxx,x);maxy=max(maxy,y);orig[y]|=1u<<x;trans[x]|=1u<<y;}
 if(abs(bal)!=1)return;
 if(maxx==0||maxy==0){++bars;return;}
 // The board transpose fixes the upper-left corner; choose one of the two reflected corner shapes.
 for(int r=0;r<p;r++){if(orig[r]<trans[r])break;if(orig[r]>trans[r])return;}
 ++passed;
 // Generate normalized D4 images; orientation's lex-first cell is at (anchor,0).
 nor=0;
 for(int g=0;g<8;g++){
  int xx[MAX],yy[MAX],mnx=100,mny=100,mxx=-100,mxy=-100;
  for(int i=0;i<p;i++){int x=cells[i]%W,y=cells[i]/W;if(g&1)swap(x,y);if(g&2)x=-x;if(g&4)y=-y;xx[i]=x;yy[i]=y;mnx=min(mnx,x);mxx=max(mxx,x);mny=min(mny,y);mxy=max(mxy,y);}
  Ori a{};a.w=mxx-mnx+1;a.h=mxy-mny+1;for(int i=0;i<p;i++)a.rows[yy[i]-mny]|=1u<<(xx[i]-mnx);a.anchor=__builtin_ctz(a.rows[0]);
  bool dup=false;for(int o=0;o<nor;o++)if(a.w==ori[o].w&&a.h==ori[o].h&&memcmp(a.rows,ori[o].rows,sizeof(a.rows))==0){dup=true;break;}if(!dup)ori[nor++]=a;
 }
 // A nonbar p-omino in a p-square cannot span both board corners on one edge.
 // The first corner tile is exactly the enumerated shape, not an arbitrary placement.
 board[0]=board[p+1]=fullmask;for(int r=1;r<=p;r++)board[r]=orig[r-1];
 if(!noIsolates())return;
 ++solves;
 if(tile(1,1)){
  ++success;printf("NONBAR p=%d shape=",p);for(int i=0;i<p;i++)printf("(%d,%d)",cells[i]%W,cells[i]/W);printf(" placements=");for(int k=1;k<p;k++)printf("[%d,%d,%d]",solOri[k],solR[k],solC[k]);puts("");fflush(stdout);if(stopAtFirst)exit(1);
 }
}
inline void add(int v,int &tail){if(state[v]==0){state[v]=1;untried[tail++]=v;}}
void enumerate(int k,int head,int tail){
 if(k==p){testshape();return;}
 for(int i=head;i<tail;i++){
  int v=untried[i];state[v]=2;cells[k]=v;int nt=tail;int x=v%W,y=v/W;
  if(x+1<p)add(v+1,nt);if(x>0)add(v-1,nt);if(y+1<p)add(v+W,nt);if(y>0)add(v-W,nt);
  enumerate(k+1,i+1,nt);
  for(int j=tail;j<nt;j++)state[untried[j]]=0;
  state[v]=3;
 }
 for(int i=head;i<tail;i++)state[untried[i]]=1;
}
int main(int argc,char**argv){
 p=argc>1?atoi(argv[1]):7;if(p<3||p>MAX)return 2;fullmask=(1<<p)-1;
 if(argc>3){part=atoi(argv[2]);nparts=atoi(argv[3]);if(part<0||part>=nparts)return 3;}
 auto start=chrono::steady_clock::now();state[0]=2;cells[0]=0;int t=0;add(1,t);add(W,t);enumerate(1,0,t);
 double sec=chrono::duration<double>(chrono::steady_clock::now()-start).count();
 printf("p=%d part=%d/%d cornerShapes=%llu skipped=%llu bars=%llu filtered=%llu searched=%llu nodes=%llu nonbar=%llu seconds=%.3f\n",p,part,nparts,(unsigned long long)shapes,(unsigned long long)skipped,(unsigned long long)bars,(unsigned long long)passed,(unsigned long long)solves,(unsigned long long)nodes,(unsigned long long)success,sec);
}
