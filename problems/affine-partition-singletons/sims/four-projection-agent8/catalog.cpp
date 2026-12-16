#include <array>
#include <vector>
#include <cstdint>
#include <iostream>
#include <cassert>
using namespace std;
constexpr int p=17, D=4,N=68,M=289;
struct Pt {int x,y;array<int,D> a;};
vector<Pt> pts; vector<int> row[N]; uint8_t cap[N],taken[M];
vector<int> selected; uint64_t nodes=0,sols=0,m4=0,m5=0,m6=0,deg[17]={};
int powtab[17][17],target;bool dirty;
void record(){++sols; int mx=0; for(int k=4;k<=8;k++){ bool ok=true; for(int j=0;j<=k;j++){int s=0; for(int v:selected) s+=powtab[pts[v].x][j]*powtab[pts[v].y][k-j]; if(s%17) {ok=false;break;}} if(ok){if(k==4)++m4;if(k==5&&mx==0)++m5;if(k==6&&mx==0)++m6;} else if(!mx){mx=k;if(k==4)return;} } if(!mx)mx=9; ++deg[16-mx]; cout<<mx;for(int v:selected)cout<<" "<<pts[v].x*17+pts[v].y;cout<<"\n";}
bool legal(int v){if(taken[v])return false;for(int a:pts[v].a)if(!cap[a])return false;return true;}
void add(int v){taken[v]=1;selected.push_back(v);for(int a:pts[v].a){--cap[a];}}
void rem(int v){taken[v]=0;selected.pop_back();for(int a:pts[v].a){++cap[a];}}
void dfs(){++nodes; if(selected.size()==target){record();return;} int best=-1,nb=100;int opt[17]; for(int a=0;a<N;a++)if(cap[a]){int k=0;for(int v:row[a])if(legal(v))k++;if(k<cap[a])return;if(k-cap[a]<nb){best=a;nb=k-cap[a];if(nb==0)break;}}
 assert(best>=0);int k=0; for(int v:row[best])if(legal(v))opt[k++]=v; int need=cap[best];if(need==1){for(int i=0;i<k;i++){add(opt[i]);dfs();rem(opt[i]);}}
 else {for(int i=0;i<k;i++)for(int j=i+1;j<k;j++){int a=opt[i],b=opt[j];add(a);if(legal(b)){add(b);dfs();rem(b);}rem(a);}}
}
int main(int argc,char**argv){for(int a=0;a<17;a++){powtab[a][0]=1;for(int k=1;k<17;k++)powtab[a][k]=powtab[a][k-1]*a%17;}int t=atoi(argv[1]);dirty=atoi(argv[2]);target=17+dirty;for(int x=0;x<17;x++)for(int y=0;y<17;y++)if(x||y||!dirty){Pt v{x,y,{x,17+y,34+(x+y)%17,51+(x+t*y)%17}};int n=pts.size();pts.push_back(v);for(int a:v.a)row[a].push_back(n);}for(int a=0;a<N;a++)cap[a]=1+(dirty&&a%17==0);add(0);dfs();cerr<<"t="<<t<<" dirty="<<dirty<<" nodes="<<nodes<<" sols="<<sols<<" m4="<<m4<<" m5="<<m5<<" m6="<<m6<<"\n";for(int d=0;d<17;d++)if(deg[d])cerr<<d<<" "<<deg[d]<<"\n";}
