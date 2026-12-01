#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <vector>
using namespace std;
using V=uint16_t;
constexpr int Q=1024, N=5, MOD=0x409;
int expv[2*(Q-1)], logv[Q], sc[4], c2f[Q], f2c[Q];
V mul[Q][Q], frob[5][Q], inv[Q][Q];
int sm[4][4];
struct Flat { vector<V> rows; vector<int> free; };
vector<Flat> flats[4];
void gen(int r,int j,int last,vector<int>& piv){
 if(j<r){for(int i=last+1;i<=N-r+j;i++){piv.push_back(i);gen(r,j+1,i,piv);piv.pop_back();}return;}
 vector<int> free;for(int i=0;i<N;i++){bool yes=false;for(int p:piv)yes|=i==p;if(!yes)free.push_back(i);}
 vector<pair<int,int>> cells;for(int i=0;i<r;i++)for(int k:free)if(k>piv[i])cells.push_back({i,k});
 for(int mask=0;mask<(1<<(2*cells.size()));mask++){
  vector<V> rows(r);for(int i=0;i<r;i++)rows[i]=1<<(2*piv[i]);
  for(int t=0;t<(int)cells.size();t++)rows[cells[t].first]|=((mask>>(2*t))&3)<<(2*cells[t].second);
  for(V &x:rows)x=c2f[x];flats[r].push_back({rows,free});
 }
}
struct CSpace{array<V,3> rows;array<V,64> vec;array<V,5> reps;array<uint8_t,Q> quot;};
vector<CSpace> cs;
void init(){
 int x=1;bool seen[Q]={};for(int i=0;i<Q-1;i++){assert(x&&!seen[x]);seen[x]=true;expv[i]=x;logv[x]=i;x<<=1;if(x&Q)x^=MOD;assert(i==Q-2||x!=1);}assert(x==1);
 for(int i=Q-1;i<2*(Q-1);i++)expv[i]=expv[i-(Q-1)];
 for(int a=1;a<Q;a++)for(int b=1;b<Q;b++)mul[a][b]=expv[logv[a]+logv[b]];
 sc[0]=0;sc[1]=1;sc[2]=expv[341];sc[3]=sc[2]^1;assert(mul[sc[2]][sc[2]]==sc[3]);
 for(int i=0;i<4;i++)for(int j=0;j<4;j++)for(int k=0;k<4;k++)if(mul[sc[i]][sc[j]]==sc[k])sm[i][j]=k;
 for(int a=0;a<Q;a++){int z=0;for(int j=0;j<N;j++)z^=mul[sc[(a>>(2*j))&3]][expv[j]];c2f[a]=z;f2c[z]=a;}
 for(int a=0;a<Q;a++)assert(f2c[c2f[a]]==a);
 for(int a=0;a<Q;a++){frob[0][a]=a;for(int j=1;j<5;j++){int b=frob[j-1][a];frob[j][a]=mul[mul[b][b]][mul[b][b]];}}
 vector<int> p;gen(2,0,-1,p);gen(3,0,-1,p);assert(flats[2].size()==5797&&flats[3].size()==5797);
 for(auto& c:flats[3]){
  CSpace C{};for(int i=0;i<3;i++)C.rows[i]=c.rows[i];
  for(int i=0;i<64;i++){int v=0;for(int j=0;j<3;j++)v^=mul[sc[(i>>(2*j))&3]][C.rows[j]];C.vec[i]=v;}
  bool used[Q]={};for(int i=0;i<16;i++){int r=c2f[((i&3)<<(2*c.free[0]))|((i>>2)<<(2*c.free[1]))];for(int c:C.vec){assert(!used[r^c]);used[r^c]=true;C.quot[r^c]=i;}if((i&3)==1)C.reps[i>>2]=r;if(i==4)C.reps[4]=r;}
  cs.push_back(C);
 }
}
int f(int s,int w,int x,int y){
 int a=frob[s][x],b=frob[(2*s)%5][x],c=frob[5-s][x],d=frob[(10-2*s)%5][x];
 int A=frob[s][y],B=frob[(2*s)%5][y],C=frob[5-s][y],D=frob[(10-2*s)%5][y];
 return mul[a][B]^mul[a][C]^mul[d][C]^mul[w][mul[b][A]^mul[c][A]^mul[c][D]];
}
int scaleq(int a,int c){return sm[a&3][c]|(sm[a>>2][c]<<2);}
void run(int s,int w){
 for(int a=1;a<Q;a++){bool seen[Q]={};for(int x=0;x<Q;x++){int y=f(s,w,x,a);assert(!seen[y]);seen[y]=true;inv[a][y]=x;}}
 for(int x=1;x<Q;x++){bool seen[Q]={};for(int a=0;a<Q;a++){int y=f(s,w,x,a);assert(!seen[y]);seen[y]=true;}}
 bool independent[16][16];for(int a=0;a<16;a++)for(int b=0;b<16;b++){independent[a][b]=true;for(int c=0;c<4;c++)if(scaleq(a,c)==b)independent[a][b]=false;}
 uint64_t tests=0, ipass=0,bpass=0,full=0;array<V,Q> g{};
 for(auto& u:flats[2]){
  V a=u.rows[0],b=u.rows[1];g[0]=0;bool seen[Q]={};seen[0]=true;for(int p=1;p<Q;p++){int x=inv[p][a];assert(!seen[x]);seen[x]=true;g[x]=inv[p][b];}
  for(auto& C:cs)for(int j=0;j<5;j++){
   tests++;int x=C.reps[j], y=g[x], X=C.quot[x], Y=C.quot[y];if(!independent[X][Y])continue;ipass++;
   if(C.quot[g[x^C.rows[0]]]!=Y||C.quot[g[x^C.rows[1]]]!=Y||C.quot[g[x^C.rows[2]]]!=Y)continue;bpass++;
   bool ok=true;for(int c:C.vec)if(C.quot[g[x^c]]!=Y){ok=false;break;}if(!ok)continue;full++;
   printf("WITNESS s=%d w=%d u=%u v=%u C=%u,%u,%u x=%d y=%d\n",s,w,a,b,C.rows[0],C.rows[1],C.rows[2],x,y);fflush(stdout);
  }
 }
 printf("s=%d w=%d tests=%llu independent=%llu basis_pass=%llu full=%llu\n",s,w,(unsigned long long)tests,(unsigned long long)ipass,(unsigned long long)bpass,(unsigned long long)full);fflush(stdout);
 assert(tests==uint64_t(5797)*5797*5);
}
int main(){init();for(int s=1;s<=4;s++)for(int w:{sc[2],sc[3]})run(s,w);}
