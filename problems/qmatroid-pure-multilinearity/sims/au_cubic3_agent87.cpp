#include <array>
#include <vector>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <algorithm>
#include <chrono>
#include <cassert>
using namespace std;
using u8=uint8_t; using u32=uint32_t; using u64=uint64_t;
constexpr int K=27, M=K*K*K;
int add[K][K], mul[K][K], neg[K], inv[K], tr[K], frob[K];
int digit[K][3]; u8 L[M][K]; bool invertible[M];
int e[3]={1,3,9}; int lin(const array<int,3>& v){return v[0]+K*v[1]+K*K*v[2];}
int smul(int c,int x){return mul[c][x];}
int powk(int a,int n){int r=1;while(n){if(n&1)r=mul[r][a];a=mul[a][a];n>>=1;}return r;}
void setup(){
 for(int x=0;x<K;x++)for(int i=0,t=x;i<3;i++,t/=3)digit[x][i]=t%3;
 for(int x=0;x<K;x++)for(int y=0;y<K;y++){
  int a=0,p=1;for(int i=0;i<3;i++,p*=3)a+=p*((digit[x][i]+digit[y][i])%3);add[x][y]=a;
  int c[5]={};for(int i=0;i<3;i++)for(int j=0;j<3;j++)c[i+j]+=digit[x][i]*digit[y][j];
  for(int i=4;i>=3;i--){c[i-2]+=c[i];c[i-3]+=c[i];}mul[x][y]=c[0]%3+3*(c[1]%3)+9*(c[2]%3);
 }
 for(int x=0;x<K;x++){
  neg[x]=add[x][x];frob[x]=powk(x,3);int t=add[add[x][frob[x]]][powk(x,9)];assert(t<3);tr[x]=t;
  if(x)inv[x]=powk(x,25);assert(!x||mul[x][inv[x]]==1);
 }
 for(int n=0;n<M;n++){
  int a=n%K,b=n/K%K,c=n/(K*K);u32 seen=0;
  for(int x=0;x<K;x++){
   int t=add[add[smul(digit[x][0],a)][smul(digit[x][1],b)]][smul(digit[x][2],c)];L[n][x]=t;seen|=1u<<t;
  }
  invertible[n]=(seen==(1u<<K)-1);
 }
}
struct Mask {u64 lo=0,hi=0;void set(int i){if(i<64)lo|=1ull<<i;else hi|=1ull<<(i-64);} bool nonzero()const{return lo||hi;} void remove(Mask m){lo&=~m.lo;hi&=~m.hi;} bool test(int i)const{return i<64?(lo>>i&1):(hi>>(i-64)&1);}};
struct Direction {int u,a; vector<int> reps; Mask value[3]; int gval[K];};
struct Run {
 int F[K], mode; vector<Direction> dirs; bool qseen[M]={};
 u64 qcount=0,rcount=0,rnonempty=0,gcount=0,solutions=0,ext=0,extcount=0,globalcount=0;
 int firstmask[13][K], b[13][K], qterm[13][K], rhs[13][K], rp[13][K];
 Run(int md):mode(md){
  for(int x=0;x<K;x++)F[x]=mode==0?frob[x]:mode==1?powk(x,9):add[frob[x]][neg[powk(x,9)]];
  bool seen[K]={}; for(int u=1;u<K;u++)if(u<neg[u]){
   Direction d;d.u=u;d.a=neg[mul[F[u]][inv[u]]];assert(!seen[d.a]);seen[d.a]=true;
   bool taken[K]={};for(int z=0;z<K;z++)if(!taken[z]){d.reps.push_back(z);for(int c=0;c<3;c++)taken[add[z][smul(c,u)]]=true;}
   assert(d.reps.size()==9);for(int g=0;g<K;g++)d.gval[g]=tr[mul[g][u]];
   for(int r=0;r<K;r++)for(int dd=0;dd<3;dd++)d.value[(tr[mul[d.a][r]]+dd)%3].set(3*r+dd);
   dirs.push_back(d);
  }assert(dirs.size()==13);
 }
 void qorbit(int q){
  // p and c with F(pu)=c F(u); also apply Frobenius and F* scaling.
  for(int p=1;p<K;p++){
   int c=-1;for(int u=1;u<K;u++)if(F[u]){c=mul[F[mul[p][u]]][inv[F[u]]];break;}
   bool ok=c>0;for(int u=0;u<K;u++)if(F[mul[p][u]]!=mul[c<0?0:c][F[u]])ok=false;
   if(!ok)continue;
   for(int j=0;j<3;j++)for(int eps=1;eps<=2;eps++){
    array<int,3> out;int exp= j==0?1:j==1?3:9, iexp=j==0?1:j==1?9:3;
    for(int i=0;i<3;i++)out[i]=smul(eps,powk(mul[c][L[q][mul[p][powk(e[i],exp)]]],iexp));
    int t=lin(out);assert(invertible[t]);qseen[t]=true;
   }
  }
  assert(qseen[q]);
 }
 // Extend P on the second K-coordinate beyond v in F, checking no K-eigenvector.
 // Input P(u,0)=(R u,Q u), P(0,1)=(r,0).
 bool extendible(int q,int R,int r){
  // For v != 0, let a=P1(0,v), b=P2(0,v). Forbidden iff a = z/v*(Q z+b)-R z.
  vector<int> good[K]; bool allow[K][K*K]={};
  for(int v=1;v<K;v++)if(v<neg[v]){
   for(int b0=0;b0<K;b0++){
    u32 bad=0;for(int z=0;z<K;z++){int a0=add[mul[mul[z][inv[v]]][add[L[q][z]][b0]]][neg[L[R][z]]];bad|=1u<<a0;}
    for(int a0=0;a0<K;a0++)if(!(bad>>a0&1)){int code=a0+K*b0;allow[v][code]=true;good[v].push_back(code);}
   }
  }
  assert(allow[1][r]);
  // Every local obstruction has Q in the two-sided scalar/Frobenius orbit of 2432.
  bool orbit[M]={}; for(int alpha=1;alpha<K;alpha++)for(int beta=1;beta<K;beta++)for(int j=0;j<3;j++){
   int exp=j==0?1:j==1?3:9, iexp=j==0?1:j==1?9:3;array<int,3> col;
   for(int i=0;i<3;i++) col[i]=mul[alpha][powk(L[2432][mul[beta][powk(e[i],exp)]],iexp)];
   orbit[lin(col)]=true;
  }
  u64 count=0,gcount=0;
  // Values at basis 3 and 9. Complete all 13 F-projective v-directions.
  for(int a:good[3])for(int b:good[9]){
   bool ok=true;for(int v=1;v<K;v++)if(v<neg[v]){
    int x=add[add[smul(digit[v][0],r)][smul(digit[v][1],a%K)]][smul(digit[v][2],b%K)];
    int y=add[smul(digit[v][1],a/K)][smul(digit[v][2],b/K)];
    if(!allow[v][x+K*y]){ok=false;break;}
   }
   if(!ok)continue;
   count++;
   // Necessary off-diagonal orbit on every K-line (z,1).
   for(int z=0;z<K&&ok;z++){
    array<int,3> col;
    for(int i=0;i<3;i++){
     int input=mul[z][e[i]], sx=i==0?r:i==1?a%K:b%K, sy=i==0?0:i==1?a/K:b/K;
     col[i]=add[add[L[R][input]][sx]][neg[mul[z][add[L[q][input]][sy]]]];
    }
    if(!orbit[lin(col)])ok=false;
   }
   if(ok){gcount++;printf("global possibility Q=%d R=%d r=%d columns=%d,%d\n",q,R,r,a,b);}
  }
  extcount+=count;globalcount+=gcount;
  printf("extension census Q=%d R=%d r=%d extensions=%llu global=%llu\n",q,R,r,(unsigned long long)count,(unsigned long long)gcount);fflush(stdout);
  return count!=0;
 }
 void runQ(int q){
  qcount++;int shift[K];bool rseen[M]={};
  for(int w=0;w<K;w++){
   array<int,3> v;for(int i=0;i<3;i++)v[i]=add[mul[w][L[q][e[i]]]][mul[L[q][w]][e[i]]];shift[w]=lin(v);
  }
  for(int i=0;i<13;i++){
   int u=dirs[i].u,a=dirs[i].a;
   for(int z:dirs[i].reps){int bb=neg[add[F[z]][mul[a][z]]];b[i][z]=bb;firstmask[i][z]=tr[mul[bb][L[q][u]]];qterm[i][z]=tr[mul[bb][L[q][z]]];}
  }
  // Canonical R representatives under R -> R - w Q - Q(w) I.
  for(int R=0;R<M;R++)if(!rseen[R]){
   rcount++;
   for(int w=0;w<K;w++){
    array<int,3> v;for(int i=0;i<3;i++)v[i]=add[L[R][e[i]]][L[shift[w]][e[i]]];rseen[lin(v)]=true;
   }
   u32 bad=0;for(int z=0;z<K;z++)bad|=1u<<add[mul[z][L[q][z]]][neg[L[R][z]]];
   if(bad==(1u<<K)-1)continue;
   rnonempty++;Mask allowed;for(int r=0;r<K;r++)if(!(bad>>r&1))for(int d=0;d<3;d++)allowed.set(3*r+d);
   for(int i=0;i<13;i++){
    int a=dirs[i].a,u=dirs[i].u;rp[i][0]=tr[mul[a][L[R][u]]];
    for(int z:dirs[i].reps)rhs[i][z]=(3*2-tr[mul[a][L[R][z]]]-qterm[i][z])%3;
   }
   for(int g=0;g<K;g++){
    Mask poss=allowed;
    for(int i=0;i<13&&poss.nonzero();i++){
     Direction &d=dirs[i];int target=(6-d.gval[g]-rp[i][0])%3;int forbidden=0;
     for(int z:d.reps)if(firstmask[i][z]==target){int val=(rhs[i][z]+3-tr[mul[g][z]])%3;forbidden|=1<<val;}
     if(forbidden==7){poss={};break;}
     for(int val=0;val<3;val++)if(forbidden>>val&1)poss.remove(d.value[val]);
    }
    if(!poss.nonzero())continue;
    gcount++;
    for(int i=0;i<81;i++)if(poss.test(i)){
     int r=i/3,d=i%3;solutions++;bool good=extendible(q,R,r);ext+=good;
     if(solutions<=20||good){printf("survivor mode=%d Q=%d R=%d r=%d g=%d d=%d extend=%d\n",mode,q,R,r,g,d,good);fflush(stdout);}
    }
   }
  }
 }
 void run(){
  for(int q=0;q<M;q++)if(invertible[q]&&!qseen[q]){qorbit(q);runQ(q);if(qcount%100==0){printf("progress mode=%d Q=%llu R=%llu solutions=%llu ext=%llu\n",mode,(unsigned long long)qcount,(unsigned long long)rcount,(unsigned long long)solutions,(unsigned long long)ext);fflush(stdout);}}
  printf("DONE mode=%d Q=%llu R=%llu Rnonempty=%llu gnonempty=%llu local=%llu extendible=%llu extensions=%llu global=%llu\n",mode,(unsigned long long)qcount,(unsigned long long)rcount,(unsigned long long)rnonempty,(unsigned long long)gcount,(unsigned long long)solutions,(unsigned long long)ext,(unsigned long long)extcount,(unsigned long long)globalcount);fflush(stdout);
 }
};
int main(int argc,char**argv){setup();int n=0;for(bool x:invertible)n+=x;printf("GL3(F3)=%d\n",n);assert(n==11232);if(argc>1){Run r(atoi(argv[1]));r.run();}else for(int i=0;i<3;i++){Run r(i);r.run();}}
