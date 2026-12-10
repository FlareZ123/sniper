// Exact enumeration of (2,6)-regular sets in the literal 56-vertex graph.
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <map>
#include <vector>
#include <algorithm>
using U=uint64_t;
constexpr int N=56;
constexpr U ALL=(1ULL<<N)-1;
const std::array<int,N> masks={1656,1926,6246,6552,27808,29504,43532,46098,49364,49450,73930,74036,84498,87052,101696,103072,140357,151683,165937,197385,272643,279077,296073,331857,395968,398624,417816,491526,533137,542793,561413,590883,655532,655698,706048,735232,789524,791050,827488,868736,1060905,1066257,1081923,1116293,1182730,1184276,1220992,1261664,1310898,1311052,1366016,1385984,1575712,1578176,1597446,1671192};
std::array<U,N> adj{};
uint64_t nodes=0, leaves=0;
std::map<std::vector<int>,std::pair<uint64_t,U>> census;
int pop(U x){return std::popcount(x);}
int first(U x){return std::countr_zero(x);}
void record(U a){
 assert(pop(a)==24);
 for(int i=0;i<N;i++)assert(pop(adj[i]&a)+4*int((a>>i)&1)==6);
 U unseen=a; std::vector<int> sizes;
 while(unseen){U comp=unseen&-unseen, frontier=comp;
   while(frontier){int i=first(frontier);frontier&=frontier-1;U next=adj[i]&a&~comp;comp|=next;frontier|=next;}
   sizes.push_back(pop(comp));unseen&=~comp;
 }
 std::sort(sizes.begin(),sizes.end());auto &p=census[sizes];p.first++;p.second=a;leaves++;
}
void dfs(U a,U z){
 ++nodes;
 U u=ALL&~(a|z);
 // Each equation is 4*x_i + sum_{j~i} x_j = 6.  For an unknown x_i,
 // test both allowed target neighbor sums, 6 (x_i=0) and 2 (x_i=1).
 for(;;){
   U a0=a,z0=z;
   int n=pop(a),m=pop(u);
   if(n>24||n+m<24)return;
   if(n==24)z|=u;
   if(n+m==24)a|=u;
   u=ALL&~(a|z);
   for(int i=0;i<N;i++){
     U bit=1ULL<<i, rest=adj[i]&u;
     int lo=pop(adj[i]&a), hi=lo+pop(rest);
     bool can0=!(a&bit)&&lo<=6&&hi>=6;
     bool can1=!(z&bit)&&lo<=2&&hi>=2;
     if(!can0&&!can1)return;
     if(!can0)a|=bit;
     if(!can1)z|=bit;
     if(!can0||!can1){int t=can0?6:2;
       if(lo==t)z|=rest;
       if(hi==t)a|=rest;
     }
     if(a&z)return;
     u=ALL&~(a|z);
   }
   if(a==a0&&z==z0)break;
 }
 if(!u){record(a);return;}
 // A deterministic branching heuristic; affects runtime only.
 int best=-1,score=-1;
 for(U v=u;v;v&=v-1){int i=first(v);int s=0;
   for(U w=adj[i]|(1ULL<<i);w;w&=w-1){int j=first(w);int k=pop(adj[j]&u);if((a|z)&(1ULL<<j))s+=64/(1+k);else s+=16/(1+k);}
   if(s>score){best=i;score=s;}
 }
 assert(best>=0);U b=1ULL<<best;dfs(a|b,z);dfs(a,z|b);
}
int main(){for(int i=0;i<N;i++){for(int j=0;j<N;j++)if(i!=j&&!(masks[i]&masks[j]))adj[i]|=1ULL<<j;assert(pop(adj[i])==10);}
 dfs(0,0);
 printf("nodes=%llu solutions=%llu\n",(unsigned long long)nodes,(unsigned long long)leaves);
 uint64_t opt=0;for(auto &[sizes,p]:census){for(int s:sizes)printf("%d ",s);printf(": %llu example=",(unsigned long long)p.first);for(U v=p.second;v;v&=v-1)printf("%d,",first(v));puts("");if(sizes.back()<=12)opt+=p.first;}printf("optimal residuals=%llu\n",(unsigned long long)opt);
}
