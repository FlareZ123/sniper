// Exact integer graph completion, with forced-edge incompatibility pruning.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <vector>
#include <unordered_set>
#include <string>
#include <set>
using namespace std;
constexpr int N=20,E=N*(N-1)/2;
using Mat=array<array<int,N>,N>;
using Adj=array<uint32_t,N>;
struct Edge{int u,v;};
vector<Edge> es;
Mat L,A;
long long calls,forcedfail,possiblefail,pathfail;
constexpr int INF=100;
void setedge(Adj &a,int u,int v){a[u]|=1u<<v;a[v]|=1u<<u;}
bool has(const Adj&a,int u,int v){return (a[u]>>v)&1u;}
void rem(Adj&a,int u,int v){a[u]&=~(1u<<v);a[v]&=~(1u<<u);}
Mat dist(const Adj &a){Mat D;for(int u=0;u<N;u++){D[u].fill(INF);D[u][u]=0;uint32_t m=1u<<u,q=m;int k=0;while(q){k++;uint32_t p=0;while(q){int x=__builtin_ctz(q);q&=q-1;p|=a[x];}q=p&~m;m|=q;for(uint32_t s=q;s;s&=s-1)D[u][__builtin_ctz(s)]=k;}}return D;}
bool lowerok(const Mat&D){for(auto [u,v]:es)if(D[u][v]<L[u][v])return false;return true;}
bool upperok(const Mat&D){for(auto [u,v]:es)if(D[u][v]>A[u][v])return false;return true;}
bool addok(const Mat &D,int u,int v,Mat &R){if(D[u][v]==1){R=D;return true;}for(int i=0;i<N;i++){R[i][i]=0;for(int j=i+1;j<N;j++){int d=min({D[i][j],D[i][u]+1+D[v][j],D[i][v]+1+D[u][j]});if(d<L[i][j])return false;R[i][j]=R[j][i]=d;}}return true;}
struct Path{Adj edges;Mat D;};
struct Hash{size_t operator()(const Adj&a) const{size_t h=0;for(auto u:a)h=h*1000003+u;return h;}};
unordered_set<Adj,Hash> seen;
// Enumerate possible simple paths <= length bound, testing each added edge against all lower bounds.
// Cut off only a branching family that cannot beat an already completely enumerated one.
void paths(int x,int v,int left,uint32_t vis,const Adj &P,const Mat &PD,const Mat &D,const Adj &F,vector<Path>&out,unordered_set<Adj,Hash>&dup,size_t cutoff){
 if(out.size()>=cutoff)return;
 if(x==v){if(dup.insert(F).second)out.push_back({F,D});return;}
 if(left<PD[x][v])return;
 uint32_t m=P[x]&~vis;
 while(m){int y=__builtin_ctz(m);m&=m-1;if(PD[y][v]>left-1)continue;
  if(has(F,x,y)){paths(y,v,left-1,vis|(1u<<y),P,PD,D,F,out,dup,cutoff);}
  else{Mat B;if(!addok(D,x,y,B))continue;Adj G=F;setedge(G,x,y);paths(y,v,left-1,vis|(1u<<y),P,PD,B,G,out,dup,cutoff);}
  if(out.size()>=cutoff)return;
 }
}
Adj witness;
bool search(const Adj&F,const Mat&D,Adj P){if(!seen.insert(F).second)return false;calls++;if(!lowerok(D)){forcedfail++;return false;}if(upperok(D)){witness=F;return true;}
 for(auto [u,v]:es)if(has(P,u,v)&&!has(F,u,v)){Mat B;if(!addok(D,u,v,B))rem(P,u,v);}
 Mat PD=dist(P);if(!upperok(PD)){possiblefail++;return false;}
 vector<Edge> fail;for(auto e:es)if(D[e.u][e.v]>A[e.u][e.v])fail.push_back(e);
 sort(fail.begin(),fail.end(),[](Edge a,Edge b){return A[a.u][a.v]<A[b.u][b.v];});
 vector<Path> best;bool first=true;
 for(auto [u,v]:fail){vector<Path> opts;unordered_set<Adj,Hash> dup;size_t cutoff=first?SIZE_MAX:best.size();paths(u,v,A[u][v],1u<<u,P,PD,D,F,opts,dup,cutoff);if(opts.empty()){pathfail++;return false;}if(first||opts.size()<best.size()){best=move(opts);first=false;}if(best.size()==1)break;}
 for(auto &p:best)if(search(p.edges,p.D,P))return true;
 return false;
}
int main(int argc,char **argv){for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)es.push_back({i,j});for(int k=1;k<argc;k++){ifstream f(argv[k]);assert(f);long long ct=0,win=0;calls=forcedfail=possiblefail=pathfail=0;while(f>>L[0][1]){for(int i=1;i<E;i++){auto [u,v]=es[i];assert(f>>L[u][v]);}for(auto [u,v]:es)assert(f>>A[u][v]);for(auto [u,v]:es){A[v][u]=A[u][v];L[v][u]=L[u][v];assert(L[u][v]<=A[u][v]);}for(int i=0;i<N;i++)L[i][i]=A[i][i]=0;Adj F{},P{};for(auto [u,v]:es){if(L[u][v]==1)setedge(P,u,v);if(A[u][v]==1)setedge(F,u,v);}seen.clear();ct++;if(search(F,dist(F),P)){win++;cout<<"FOUND "<<argv[k]<<" case "<<ct<<" edges";for(auto [u,v]:es)if(has(witness,u,v))cout<<" "<<u<<","<<v;cout<<endl;}if(ct%10000==0)cout<<"progress "<<argv[k]<<" "<<ct<<" "<<calls<<endl;}cout<<"COMPLETE "<<argv[k]<<" cases "<<ct<<" realizable "<<win<<" calls "<<calls<<" forcedfail "<<forcedfail<<" possiblefail "<<possiblefail<<" pathfail "<<pathfail<<endl;}}
