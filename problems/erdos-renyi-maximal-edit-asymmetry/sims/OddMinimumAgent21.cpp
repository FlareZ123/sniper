// Agent 21: exact 25-vertex witness for maximal edit asymmetry.
// Spence's complete SRG(25,12,5,6) catalogue, second matrix (0-based row bits).
// g++ -std=c++17 -O3 -Wall -Wextra -Werror OddMinimumAgent21.cpp -o odd; ./odd
#include <algorithm>
#include <array>
#include <cassert>
#include <climits>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <utility>
#include <vector>
using namespace std;
using Mask=uint32_t;
using Count=uint64_t;
constexpr int n=25,t=12,Qmax=22;
constexpr Mask all=(1u<<n)-1;
using Graph=array<Mask,n>;
const Graph R={8190,516221,33030267,3728263,13315207,22369543,27695623,29665049,23284393,10424777,11827377,7001425,18460257,20157594,11373866,21788874,25850674,7678802,13813474,13752860,7222828,26373452,18778548,19744468,14791140};
int pc(Mask x){return __builtin_popcount(x);}
bool bit(Mask x,int i){return (x>>i)&1;}
int first(Mask x){assert(x);return __builtin_ctz(x);}
using Perm=array<int,n>;
void validate(){
 for(int i=0;i<n;++i){
  assert((R[i]&~all)==0 && !bit(R[i],i) && pc(R[i])==t);
  for(int j=0;j<n;++j)assert(bit(R[i],j)==bit(R[j],i));
 }
 for(int i=0;i<n;++i)for(int j=i+1;j<n;++j)
  assert(pc((R[i]^R[j])&~((1u<<i)|(1u<<j)))==t);
}
struct Anchors{
 array<int,3> a;
 array<Mask,8> cells{};
 array<array<uint8_t,8>,n> degree{};
 array<uint8_t,n> which{};
 uint64_t key=0;
 Anchors(int x,int y,int z):a{x,y,z}{
  Mask A=(1u<<x)|(1u<<y)|(1u<<z);
  key=bit(R[x],y)+2*bit(R[x],z)+4*bit(R[y],z);
  for(int i=0;i<n;++i)if(!bit(A,i)){
   int c=bit(R[i],x)+2*bit(R[i],y)+4*bit(R[i],z);
   cells[c]|=1u<<i;which[i]=c;
  }
  for(int c=0;c<8;++c){
   key|=uint64_t(pc(cells[c]))<<(3+6*c);
   for(int i=0;i<n;++i)degree[i][c]=pc(R[i]&cells[c]);
  }
 }
};
struct Search{
 Count nodes=0,pairs=0,passed=0,leaves=0;
 Perm p{};
 const Anchors *s=nullptr,*d=nullptr;
 int lb[n][n],cost[n][n];
 bool dfs(Mask todo,Mask unused,int q,int moved){
  ++nodes;
  if(q>Qmax)return false;
  if(!todo){++leaves;return moved!=0;}
  // Every nonidentity permutation of support 2..12 has Q >= m(14-m) >= 24.
  if(moved+pc(todo)<=t)return false;
  int minCross=0,minRows=0,minCols=0,choose=-1,score=INT_MAX;
  array<int,n> cols;cols.fill(1000);
  array<Mask,n> poss{};
  for(Mask I=todo;I;I&=I-1){int i=first(I);int mi=1000,mc=1000;
   for(Mask J=unused&d->cells[s->which[i]];J;J&=J-1){int j=first(J),c=cost[i][j];
    if(q+c>Qmax)continue;
    mi=min(mi,lb[i][j]);mc=min(mc,c);cols[j]=min(cols[j],lb[i][j]);poss[i]|=1u<<j;
   }
   if(!poss[i])return false;
   minRows+=mi;minCross+=mc;
   int sc=pc(poss[i])*128-mc;if(sc<score){score=sc;choose=i;}
  }
  for(Mask J=unused;J;J&=J-1){int j=first(J);if(cols[j]>=1000)return false;minCols+=cols[j];}
  if(q+minCross>Qmax)return false;
  // Assigned vertices contribute >=2q in total discrepancy degree.
  // Remaining vertices contribute at least the row/column profile bounds.
  if(2*q+max(minRows,minCols)>2*Qmax)return false;
  int i=choose;vector<pair<int,int>> opts;
  for(Mask J=poss[i];J;J&=J-1){int j=first(J);opts.push_back({cost[i][j],j});}
  sort(opts.begin(),opts.end());Mask T=todo^(1u<<i);
  for(auto [c,j]:opts){
   p[i]=j;Mask U=unused^(1u<<j);
   for(Mask I=T;I;I&=I-1){int v=first(I);bool a=bit(R[i],v);
    for(Mask J=U&d->cells[s->which[v]];J;J&=J-1){int w=first(J);cost[v][w]+=a!=bit(R[j],w);}}
   bool bad=dfs(T,U,q+c,moved+(i!=j));
   for(Mask I=T;I;I&=I-1){int v=first(I);bool a=bit(R[i],v);
    for(Mask J=U&d->cells[s->which[v]];J;J&=J-1){int w=first(J);cost[v][w]-=a!=bit(R[j],w);}}
   if(bad)return true;
   p[i]=-1;
  }
  return false;
 }
 bool anchorPair(const Anchors&ss,const Anchors&dd){
  ++pairs;s=&ss;d=&dd;
  Mask todo=all,unused=all;p.fill(-1);int moved=0;
  for(int k=0;k<3;++k){p[s->a[k]]=d->a[k];todo^=1u<<s->a[k];unused^=1u<<d->a[k];moved+=s->a[k]!=d->a[k];}
  // Every discrepancy degree is at least the sum of absolute differences
  // between the eight cell-neighbor counts (triangle inequality per cell).
  int rows=0;array<int,n> cols;cols.fill(1000);
  for(Mask I=todo;I;I&=I-1){int i=first(I),mi=1000;
   for(Mask J=d->cells[s->which[i]];J;J&=J-1){int j=first(J),l=0;
    for(int k=0;k<8;++k)l+=abs(int(s->degree[i][k])-int(d->degree[j][k]));
    lb[i][j]=l;cost[i][j]=0;mi=min(mi,l);cols[j]=min(cols[j],l);
   }
   rows+=mi;if(rows>2*Qmax)return false;
  }
  int col=0;for(Mask J=unused;J;J&=J-1)col+=cols[first(J)];if(col>2*Qmax)return false;
  ++passed;return dfs(todo,unused,0,moved);
 }
 void run(){
  map<uint64_t,vector<Anchors>> groups;
  for(int i=0;i<n;++i)for(int j=0;j<n;++j)if(j!=i)for(int k=0;k<n;++k)if(k!=i&&k!=j){
   Anchors a(i,j,k);groups[a.key].push_back(move(a));}
  for(int i=0;i<n;++i)for(int j=i+1;j<n;++j)for(int k=j+1;k<n;++k){
   Anchors a(i,j,k);for(auto&b:groups.at(a.key))assert(!anchorPair(a,b));}
 }
};
int main(){
 validate();Search s;s.run();
 cout<<"25-vertex witness PASS: matching anchors="<<s.pairs<<", profile survivors="<<s.passed
     <<", DFS nodes="<<s.nodes<<", complete permutations="<<s.leaves<<'\n';
 assert(s.pairs==1846584 && s.passed==31656 && s.nodes==1228233 && s.leaves==0);
}
