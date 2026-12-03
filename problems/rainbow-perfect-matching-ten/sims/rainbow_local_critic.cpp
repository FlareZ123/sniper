// Independent component-partition census with local star constraints.
// Build with -DORDER=10 (all regimes) or -DORDER=12 (no type-2 covers, m=2..6).
#ifndef ORDER
#define ORDER 10
#endif
// g++ -O3 -std=c++17 -march=native -DORDER=10 rainbow_local_critic.cpp -o check
// ./check or ./check m (one missing-matching size)
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <numeric>
#include <unordered_map>
#include <vector>
using namespace std;
using Mask=__uint128_t;
using U64=uint64_t;
int pop(Mask m){return __builtin_popcountll((U64)m)+__builtin_popcountll((U64)(m>>64));}
int low(Mask m){return (U64)m?__builtin_ctzll((U64)m):64+__builtin_ctzll((U64)(m>>64));}
constexpr int N=ORDER, NE=N*(N-1)/2, V=1<<N, W=N==10?15:163, INF=100000000;
static_assert(N==10||N==12);
int id[N][N],u[NE],v[NE],forbidden_centers;Mask bit[NE];
struct Cover {Mask e;int centers;array<int,N> nbr{};array<U64,W> bad{},three{};int U=0;};
void gen(int free,int triples,Mask F,Mask E,int centers,vector<Cover>& out){
 if(!free){if(!triples)out.push_back({E,centers});return;}
 if(__builtin_popcount((unsigned)free)<3*triples)return;
 int a=__builtin_ctz((unsigned)free);free^=1<<a;
 for(int b=a+1;b<N;b++)if(free>>b&1){
  Mask e=bit[id[a][b]];
  if(!(e&F))gen(free^(1<<b),triples,F,E|e,centers,out);
  if(!triples)continue;
  for(int c=b+1;c<N;c++)if(free>>c&1){
   int vs[3]={a,b,c};for(int i=0;i<3;i++){
    int x=vs[i],y=vs[(i+1)%3],z=vs[(i+2)%3];Mask ee=bit[id[x][y]]|bit[id[x][z]];
    if(!(ee&F)&&!(forbidden_centers&(1<<x)))gen(free^(1<<b)^(1<<c),triples-1,F,E|ee,centers|(1<<x),out);
   }
  }
 }
}
vector<int> edgeids(Mask e){vector<int> out;for(;e;e&=e-1)out.push_back(low(e));return out;}
vector<int> reps(const vector<Cover>& cs,int m){
 vector<array<int,N>> gs;
 auto add=[&](initializer_list<pair<int,int>> swaps){array<int,N> p;iota(p.begin(),p.end(),0);for(auto [a,b]:swaps)swap(p[a],p[b]);gs.push_back(p);};
 for(int i=0;i<m;i++)add({{2*i,2*i+1}});
 for(int i=0;i<m-1;i++)add({{2*i,2*i+2},{2*i+1,2*i+3}});
 for(int i=2*m;i<N-1;i++)add({{i,i+1}});
 struct Hash{size_t operator()(Mask m)const{return hash<U64>{}((U64)m)^(hash<U64>{}((U64)(m>>64))*0x9e3779b97f4a7c15ULL);}};unordered_map<Mask,int,Hash> lookup;for(int i=0;i<(int)cs.size();i++)assert(lookup.emplace(cs[i].e,i).second);
 vector<int> out;vector<bool> seen(cs.size());
 for(int i=0;i<(int)cs.size();i++)if(!seen[i]){
  out.push_back(i);vector<int> todo{i};seen[i]=true;
  for(size_t j=0;j<todo.size();j++)for(auto const& p:gs){Mask x=0;for(int e:edgeids(cs[todo[j]].e))x|=bit[id[p[u[e]]][p[v[e]]]];int k=lookup.at(x);if(!seen[k]){seen[k]=true;todo.push_back(k);}}
 }
 return out;
}
void run(int m){
 Mask F=0;int miss[N]={};for(int i=0;i<m;i++){F|=bit[id[2*i][2*i+1]];miss[2*i]=1<<(2*i+1);miss[2*i+1]=1<<(2*i);}
 forbidden_centers=(1<<(2*m))-1;
 vector<Cover> C[2];C[0].reserve(10395);int f=N-2*m;C[1].reserve(f*(f-1)/2*45*28*15);gen(V-1,0,F,0,0,C[0]);gen(V-1,2,F,0,0,C[1]);
 C[1].erase(remove_if(C[1].begin(),C[1].end(),[&](Cover const& q){return q.centers&((1<<(2*m))-1);}),C[1].end());
 int P=C[0].size(),a=N-2-(N/2-m),b=N/2-m;int counts[2]={a,b};
 for(int t=0;t<2;t++)for(auto& x:C[t]){
  for(int e:edgeids(x.e)){x.nbr[u[e]]|=1<<v[e];x.nbr[v[e]]|=1<<u[e];}
  for(int j=0;j<P;j++){int r=pop(x.e&C[0][j].e);if(r>=2){x.bad[j>>6]|=1ULL<<(j&63);x.U++;}if(r>=3)x.three[j>>6]|=1ULL<<(j&63);}
 }
 int global[2]={INF,INF},globalSort[2]={INF,INF},pairMin[2][2]={{INF,INF},{INF,INF}};long long np=0;int nr[2]={0,0},impossible[2]={0,0};
 for(int t=0;t<2;t++)if(counts[t])for(int i:reps(C[t],m)){
  nr[t]++;auto const& x=C[t][i];int need[2]={a-(t==0),b-(t==1)};vector<int> sorted[2];
  static int best[N][2][V];for(auto& row:best)for(auto& r:row)fill(begin(r),end(r),INF);
  for(int z=0;z<2;z++)if(need[z])for(auto const& y:C[z])if(!(x.e&y.e)&&!(x.centers&y.centers)){
   int I=0,J=0;for(int k=0;k<(P+63)/64;k++){auto q=x.bad[k]&y.bad[k];I+=__builtin_popcountll(q);J+=__builtin_popcountll(q&(x.three[k]|y.three[k]));}
   int w=N==10?7*I-x.U-y.U:9*(2*I+J)-3*(x.U+y.U);np++;pairMin[t][z]=min(pairMin[t][z],w);sorted[z].push_back(w);
   for(int v=0;v<N;v++)best[v][z][y.nbr[v]]=min(best[v][z][y.nbr[v]],w);

  }
  bool feasible=true;int s=0;for(int z=0;z<2;z++){if((int)sorted[z].size()<need[z]){feasible=false;break;}sort(sorted[z].begin(),sorted[z].end());s+=accumulate(sorted[z].begin(),sorted[z].begin()+need[z],0);}
  if(!feasible){impossible[t]++;continue;}globalSort[t]=min(globalSort[t],s);int loc=s;
  for(int v=0;v<N;v++){
   int rest=(V-1)^((1<<v)|miss[v]|x.nbr[v]);
   static int dp[V][10][7];for(auto& p:dp)for(auto& q:p)fill(begin(q),end(q),INF);dp[0][0][0]=0;
   function<int(int,int,int)> solve=[&](int mask,int na,int nb){
    if(!mask)return na||nb?INF:0;if(na<0||nb<0||na+nb==0)return INF;
    int& ret=dp[mask][na][nb];if(ret!=INF)return ret;int f=mask&-mask;
    for(int z=0;z<2;z++)if(z?nb:na){
     auto go=[&](int sub){int w=best[v][z][sub];if(w==INF)return;int q=solve(mask^sub,na-(z==0),nb-(z==1));if(q!=INF)ret=min(ret,w+q);};
     go(f);if(z==1)for(int r=mask^f;r;r&=r-1)go(f|(r&-r));
    }
    return ret;
   };
   int val=solve(rest,need[0],need[1]);if(val==INF){feasible=false;break;}loc=max(loc,val);
  }
  if(feasible)global[t]=min(global[t],loc);else impossible[t]++;
 }
 int scale=N==10?14:54;long long lower=scale*P,sortlower=scale*P,pairlower=scale*P;
 for(int t=0;t<2;t++)if(counts[t]){assert(global[t]!=INF);lower+=counts[t]*global[t];sortlower+=counts[t]*globalSort[t];for(int z=0;z<2;z++)if(counts[z]-(z==t))pairlower+=counts[t]*(counts[z]-(z==t))*pairMin[t][z];}
 const int expect10[]={1092,768,664,532,439,336};
 const int expect12[]={0,0,5556,4878,4542,4476,3510};
 assert(lower==(N==10?expect10[m]:expect12[m]));
 cout<<"m="<<m<<" P="<<P<<" covers="<<C[0].size()<<","<<C[1].size()<<" reps="<<nr[0]<<","<<nr[1]<<" pairs="<<np<<" impossible="<<impossible[0]<<","<<impossible[1]<<" loc="<<global[0]<<","<<global[1]<<" pairScaledR="<<pairlower<<" sortScaledR="<<sortlower<<" localScaledR="<<lower<<" R>="<<(lower+scale-1)/scale<<endl;
}
int main(int argc,char**argv){int k=0;for(int i=0;i<N;i++)for(int j=i+1;j<N;j++){id[i][j]=id[j][i]=k;u[k]=i;v[k]=j;bit[k]=Mask(1)<<k;k++;}int start=N==10?0:2,end=N/2; if(argc>1){start=end=atoi(argv[1]);assert(start>=(N==10?0:2)&&end<=N/2);}for(int m=start;m<=end;m++)run(m);}
