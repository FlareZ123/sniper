#include <array>
#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
using Mask=__uint128_t;
constexpr int N=125;
constexpr Mask FULL=(Mask(1)<<N)-1;
int addv[N][N],mulv[5][N],negv[N];
Mask forbidden,support;
int dig(int a,int i){while(i--)a/=5; return a%5;}
int plusv(int a,int b){int out=0,w=1;for(int i=0;i<3;i++){out+=w*((dig(a,i)+dig(b,i))%5);w*=5;}return out;}
int timesv(int a,int k){int out=0,w=1;for(int i=0;i<3;i++){out+=w*(dig(a,i)*k%5);w*=5;}return out;}
Mask bit(int a){return Mask(1)<<a;}
int pop(Mask s){return __builtin_popcountll((uint64_t)s)+__builtin_popcountll((uint64_t)(s>>64));}
int first(Mask s){uint64_t lo=(uint64_t)s;return lo?__builtin_ctzll(lo):64+__builtin_ctzll((uint64_t)(s>>64));}
Mask shift(Mask s,int a){Mask r=0;while(s){int u=first(s);s&=s-1;r|=bit(addv[a][u]);}return r;}
Mask sumset(Mask a,Mask b){Mask r=0;while(a){int u=first(a);a&=a-1;r|=shift(b,u);}return r;}
Mask negmask(Mask a){Mask r=0;while(a){int u=first(a);a&=a-1;r|=bit(negv[u]);}return r;}
vector<int> members(Mask a){vector<int> r;while(a){int u=first(a);a&=a-1;r.push_back(u);}return r;}
int mod5(int n){return (n%5+5)%5;}
void setup(){
 for(int a=0;a<N;a++){for(int b=0;b<N;b++)addv[a][b]=plusv(a,b);for(int k=0;k<5;k++)mulv[k][a]=timesv(a,k);negv[a]=mulv[4][a];}
 array<int,12> y={17,17,23,23,55,55,80,80,68,68,93,93};
 int T=0;for(int v:y)T=addv[T][v];assert(negv[T]==3);
 for(int m=1;m<(1<<12)-1;m++){int g=0,s=0;for(int j=0;j<12;j++)if(m>>j&1){g^=j+4;s=addv[s][y[j]];}if(!g)forbidden|=bit(negv[s]);}
 for(int v=0;v<N;v++){int z0=addv[v][1],x=dig(z0,0),y=dig(z0,1),z=dig(z0,2);if(mod5(x*x*x+2*x*x*y+3*x*z*z+y*y*y+y))support|=bit(v);}
 assert(pop(forbidden)==24&&pop(support)==94&&!(forbidden&support));
}
struct Search{
 Mask K,bad,allowed;
 int target,depth;
 array<uint64_t,10> visits{};
 uint64_t survivors=0;
 vector<int> seq;
 void dfs(int d,int lo,Mask sums,int total){
  ++visits[d];
  // Every remaining factor can at most double the current translated block support.
  if(pop(sumset(K,sums))*(1<<(depth-d))<pop(support))return;
  if(d==depth){if(total==target&&!(support&~sumset(K,sums))){++survivors;if(survivors<=4){cerr<<"SURVIVOR";for(int a:seq)cerr<<" "<<a;cerr<<"\n";}}return;}
  if(d+1==depth){int a=addv[target][negv[total]];if(a<lo||!(allowed&bit(a)))return;Mask t=shift(sums,a);if(t&bad)return;seq.push_back(a);dfs(d+1,a,sums|t,target);seq.pop_back();return;}
  Mask opts=allowed&~(bit(lo)-1);
  while(opts){int a=first(opts);opts&=opts-1;Mask t=shift(sums,a);if(t&bad)continue;seq.push_back(a);dfs(d+1,a,sums|t,addv[total][a]);seq.pop_back();}
 }
 Search(Mask k,int T,int d):K(k),target(T),depth(d){
  // For a nonempty remaining subset, K+sum must avoid F and 0.
  bad=sumset(forbidden|bit(0),negmask(K));allowed=FULL&~bad;
 }
 void run(){
  // The empty remaining subset is permitted, but K itself must avoid F.
  if(K&forbidden)return;
  if(!(allowed&bit(target)))return;
  if(support&~sumset(K,allowed|bit(0)))return;
  dfs(0,1,bit(0),0);
 }
};
void seven_plane(){
 for(int u=1;u<N;u++){
  bool witness=false;for(int q:members(support)){
   int n=0;for(int k=0;k<5;k++)n+=bool(forbidden&bit(addv[q][mulv[k][u]]));
   if(n>=2){witness=true;break;}
  }assert(witness);
 }
 cout<<"seven-plane: 124 directions certified\n";
}
void five_plane(){
 set<pair<Mask,int>> cases;
 for(int u=1;u<N;u++)for(int t=1;t<5;t++){
  // Odd support about T/2, q(0)=1 and q(T)=-1: size two or four.
  cases.emplace(bit(0)|bit(mulv[t][u]),mulv[t][u]);
 }
 // Four-point support already impossible. Two-point support is {0,T}.
 int viable=0;uint64_t surv=0;array<uint64_t,10> vv{};
 for(auto [K,T]:cases){Search s(K,addv[3][negv[T]],8);s.run();if(!s.visits[0])continue;++viable;surv+=s.survivors;for(int i=0;i<10;i++)vv[i]+=s.visits[i];}
 cout<<"five-plane unique "<<cases.size()<<" viable "<<viable<<" aggregate visits";for(int i=0;i<=8;i++)cout<<" "<<vv[i];cout<<" survivors "<<surv<<"\n";
 assert(surv==0);
}
void line_cases(){
 set<pair<Mask,int>> cases;
 // All rank-one quadratic polynomials on a projected line with q(0)=q(T)=1:
 // q(k u)=1+c*k*(k-t), c nonzero. Including c=0 only adds a support-five case.
 for(int u=1;u<N;u++)for(int t=0;t<5;t++)for(int c=0;c<5;c++){
   Mask K=0;for(int k=0;k<5;k++)if(mod5(1+c*k*(k-t)))K|=bit(mulv[k][u]);
   cases.emplace(K,mulv[t][u]);
 }
 int viable=0;uint64_t surv=0;array<uint64_t,10> vv{};
 for(auto [K,T]:cases){Search s(K,addv[3][negv[T]],7);s.run();if(!s.visits[0])continue;++viable;surv+=s.survivors;for(int i=0;i<10;i++)vv[i]+=s.visits[i];cout<<"case K";for(int k:members(K))cout<<" "<<k;cout<<" T "<<T<<" visits";for(int i=0;i<=7;i++)cout<<" "<<s.visits[i];cout<<" survivors "<<s.survivors<<"\n";}
 cout<<"unique cases "<<cases.size()<<" viable "<<viable<<" aggregate visits";for(int i=0;i<=7;i++)cout<<" "<<vv[i];cout<<" survivors "<<surv<<"\n";
 assert(surv==0);
}

void plane_cases(){
 set<Mask> planes;
 vector<pair<int,int>> bases;
 for(int u=1;u<N;u++)for(int v=1;v<N;v++){
  Mask L=0;for(int x=0;x<5;x++)L|=bit(mulv[x][u]);if(L&bit(v))continue;
  Mask W=0;for(int x=0;x<5;x++)for(int y=0;y<5;y++)W|=bit(addv[mulv[x][u]][mulv[y][v]]);
  if(planes.insert(W).second)bases.emplace_back(u,v);
 }
 assert(planes.size()==31);
 uint64_t raw=0;set<pair<Mask,int>> cases;
 for(auto [u,v]:bases)for(int tx=0;tx<5;tx++)for(int ty=0;ty<5;ty++)for(int a=0;a<5;a++)for(int b=0;b<5;b++)for(int c=0;c<5;c++){
  if(!mod5(4*a*c-b*b))continue;
  ++raw;Mask K=0;
  for(int x=0;x<5;x++)for(int y=0;y<5;y++)if(mod5(1+a*x*(x-tx)+b*(x*y-3*(x*ty+y*tx))+c*y*(y-ty)))K|=bit(addv[mulv[x][u]][mulv[y][v]]);
  cases.emplace(K,addv[mulv[tx][u]][mulv[ty][v]]);
 }
 int viable=0;uint64_t surv=0;array<uint64_t,10> vv{};
 for(auto [K,T]:cases){Search s(K,addv[3][negv[T]],3);s.run();if(!s.visits[0])continue;++viable;surv+=s.survivors;for(int i=0;i<10;i++)vv[i]+=s.visits[i];}
 cout<<"plane raw "<<raw<<" unique cases "<<cases.size()<<" viable "<<viable<<" aggregate visits";for(int i=0;i<=3;i++)cout<<" "<<vv[i];cout<<" survivors "<<surv<<"\n";
 assert(surv==0);
}
int main(){setup();seven_plane();five_plane();line_cases();plane_cases();}
