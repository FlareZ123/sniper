#include <array>
#include <vector>
#include <cstdint>
#include <iostream>
#include <cassert>
using namespace std;
constexpr int p=17, D=5,N=85,M=289;
struct Pt {int x,y;array<int,D> a;};
vector<Pt> pts; vector<int> row[N]; uint8_t cap[N],taken[M];
vector<int> selected; uint64_t nodes=0,sols=0,deg[17]={};int powtab[17][17],target,qx,qy,neg;
void record(){++sols; int mx=0; for(int k=4;k<=8;k++){ bool ok=true; for(int j=0;j<=k;j++){int s=0; for(int v:selected) s+=powtab[pts[v].x][j]*powtab[pts[v].y][k-j]; if(neg==2)s-=powtab[qx][j]*powtab[qy][k-j]; if(s%17) {ok=false;break;}} if(!ok){mx=k;break;}} if(!mx)mx=9;++deg[mx];if(mx<6)return;cout<<mx<<" "<<neg<<" "<<qx*17+qy;for(int v:selected)cout<<" "<<pts[v].x*17+pts[v].y;cout<<"\n";}
bool legal(int v){if(taken[v])return false;for(int a:pts[v].a)if(!cap[a])return false;return true;}
void add(int v){taken[v]=1;selected.push_back(v);for(int a:pts[v].a)--cap[a];}
void rem(int v){taken[v]=0;selected.pop_back();for(int a:pts[v].a)++cap[a];}
void dfs();void fillrow(int*opts,int k,int pos,int need){if(!need){dfs();return;}for(int i=pos;i<=k-need;i++){int v=opts[i];if(legal(v)){add(v);fillrow(opts,k,i+1,need-1);rem(v);}}}
void dfs(){++nodes; if(selected.size()==target){record();return;} int best=-1,nb=100;int opt[17]; for(int a=0;a<N;a++)if(cap[a]){int k=0;for(int v:row[a])if(legal(v))k++;if(k<cap[a])return;if(k-cap[a]<nb){best=a;nb=k-cap[a];if(nb==0)break;}}
 assert(best>=0);int k=0; for(int v:row[best])if(legal(v))opt[k++]=v; fillrow(opt,k,0,cap[best]);}
int main(int argc,char**argv){for(int a=0;a<17;a++){powtab[a][0]=1;for(int k=1;k<17;k++)powtab[a][k]=powtab[a][k-1]*a%17;}int t=atoi(argv[1]),s=atoi(argv[2]);neg=atoi(argv[3]);int Q=atoi(argv[4]);qx=Q/17;qy=Q%17;target=17+neg;auto lab=[&](int x,int y){return array<int,D>{x,17+y,34+(x+y)%17,51+(x+t*y)%17,68+(x+s*y)%17};};for(int x=0;x<17;x++)for(int y=0;y<17;y++)if((!neg||x||y)&&(neg!=2||x!=qx||y!=qy)){Pt v{x,y,lab(x,y)};int n=pts.size();pts.push_back(v);for(int a:v.a)row[a].push_back(n);}for(int a=0;a<N;a++)cap[a]=1;for(int a:lab(0,0))if(neg)cap[a]++;for(int a:lab(qx,qy))if(neg==2)cap[a]++;if(neg<2||(!qx&&!qy))add(0);dfs();cerr<<"t="<<t<<" s="<<s<<" neg="<<neg<<" Q="<<Q<<" nodes="<<nodes<<" sols="<<sols<<" deg=";for(int k=4;k<=9;k++)cerr<<deg[k]<<",";cerr<<"\n";}
