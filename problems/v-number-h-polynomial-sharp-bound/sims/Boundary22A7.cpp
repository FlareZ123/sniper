// Independent order-22 boundary certificate, Agent 7, 2026-12-13.
// This corroborates the degree-four / 11-vertex residual-component case.
// Labels: 0 = center, 1..4 = boundary, 5..10 = three disjoint K2.
// J (11 vertices) is abstracted by its nonempty neighbor mask T in boundary.
#include <array>
#include <cstdio>
#include <utility>
#include <vector>
using namespace std;
constexpr int N=11, B=30, Q=2016, FULL=2047;
array<int,N> g{};
constexpr int bound[23]={0,0,1,1,1,2,2,2,3,3,3,4,4,4,5,5,5,6,6,6,7,7,8};
long long bases=0, tests=0, failures=0;
int pc(int m){return __builtin_popcount((unsigned)m);}
int first(int m){return __builtin_ctz((unsigned)m);}
void add(int a,int b){g[a]|=1<<b;g[b]|=1<<a;}
void rem(int a,int b){g[a]&=~(1<<b);g[b]&=~(1<<a);}
int component(int m){int c=m&-m,r=c;while(r){int i=first(r);r&=r-1;int z=g[i]&m&~c;c|=z;r|=z;}return c;}
// Returns -1 if S is not independent; otherwise its closed neighborhood.
int closed(int S){int D=S;for(int x=S;x;x&=x-1){int h=g[first(x)];if(h&S)return -1;D|=h;}return D;}
int touched_pairs(int S){int t=0;for(int x=S;x;x&=x-1)t|=g[first(x)]&Q;int k=0;for(int j=0;j<3;j++)k+=bool(t&(3<<(5+2*j)));return k;}
// Every possible residual boundary graph is examined via an explicit witness.
bool witness(int T){for(int S=1;S<=FULL;S++){int k=pc(S);if(k>3)continue;int D=closed(S);if(D<0)continue;int m=FULL&~D,jn=0,cost=k;while(m){int c=component(m);m&=~c;if(c&T)jn+=pc(c);else cost+=bound[pc(c)];}
  if(!(S&T))cost+=bound[11+jn]; // J intact; every marked component joins J.
  else if(jn==0)cost+=4; // J-X, |X|>=1, max degree four implies v<=4.
  else cost+=(10+jn)/2; // J lost >=1 vertex; half-order bound on combined union.
  if(cost<=7)return true;
}return false;}
void complete(){for(int j=0;j<3;j++){int a=5+2*j,b=a+1;if(!(g[a]&B)&&!(g[b]&B))return;if(pc(g[a])>4||pc(g[b])>4)return;}
  // Necessary tight-extension load condition on every maximal independent S of B.
  for(int s=2;s<=B;s+=2){if(s&~B)continue;int d=closed(s);if(d>=0&&(d&B)==B&&touched_pairs(s)>pc(s)-1)return;}
  ++bases;int can=0;for(int v=1;v<=4;v++)if(pc(g[v])<=3)can|=1<<v;
  for(int T=can;T;T=(T-1)&can){++tests;if(!witness(T)){++failures;printf("FAIL T=%d rows=%d,%d,%d,%d\n",T,g[1],g[2],g[3],g[4]);}}
}
void assign(int i){if(i==5){complete();return;}int k=4-pc(g[i]);for(int a=0;a<64;a++){if(pc(a)>k)continue;for(int j=0;j<6;j++)if(a>>j&1)add(i,j+5);assign(i+1);for(int j=0;j<6;j++)if(a>>j&1)rem(i,j+5);}}
int main(){for(int b=1;b<=4;b++)add(0,b);for(int j=0;j<3;j++)add(5+2*j,6+2*j);vector<pair<int,int>> E;for(int a=1;a<=4;a++)for(int b=a+1;b<=4;b++)E.push_back({a,b});for(int mask=0;mask<64;mask++){for(int k=0;k<6;k++)if(mask>>k&1)add(E[k].first,E[k].second);assign(1);for(int k=0;k<6;k++)if(mask>>k&1)rem(E[k].first,E[k].second);}
  printf("base graphs %lld; marked graphs %lld; failures %lld\n",bases,tests,failures);
  return failures||bases!=2636988||tests!=11764312;
}
