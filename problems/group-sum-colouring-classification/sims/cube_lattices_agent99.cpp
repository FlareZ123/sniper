// Exhaustive exact inclusion-exclusion for cube minus one edge.
// Usage: cube_lattices_agent99 full|A > table.txt
// No field division: preserve equations over every finite Abelian group.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <string>
#include <tuple>
#include <vector>
using namespace std;
using ll=long long;
constexpr int C=13;
using Row=array<ll,C>;
using BRow=vector<ll>;
array<Row,22> eq;
int nint,width;
Row make(initializer_list<pair<int,int>> list){Row x{};for(auto [i,z]:list)x[i]=z;return x;}
struct Key{int r,div;vector<BRow> rows;bool operator<(const Key& k)const{return tie(r,div,rows)<tie(k.r,k.div,k.rows);}};
map<Key,ll> hist;
ll good=0,bad=0,raw[12][2]{};
int min_bad_units=13;
// Every stored entry has absolute value <= 10000; products/subtractions
// fit easily in signed 64 bits. Check the bound at every row update.
ll checked(ll x){assert(-10000<=x&&x<=10000);return x;}
void init(){
 int j=0;
 // x, b-x, y, d-y, p, q, r, s, t, w, z nonzero
 eq[j++]=make({{0,1}});eq[j++]=make({{0,1},{10,-1}});
 eq[j++]=make({{1,1}});eq[j++]=make({{1,1},{12,-1}});
 for(int i=2;i<9;i++)eq[j++]=make({{i,1}});
 // Four comparisons incident with the two exposed terminals.
 eq[j++]=make({{0,1},{2,1},{4,1},{9,-1},{10,-1}});
 eq[j++]=make({{0,-1},{3,1},{5,1},{9,-1}});
 eq[j++]=make({{1,1},{2,1},{6,1},{11,-1},{12,-1}});
 eq[j++]=make({{1,-1},{3,1},{7,1},{11,-1}});
 // The seven other comparisons.
 eq[j++]=make({{0,1},{4,1},{1,-1},{6,-1}});
 eq[j++]=make({{10,1},{0,-1},{5,1},{12,-1},{1,1},{7,-1}});
 eq[j++]=make({{0,1},{2,1},{5,-1},{8,-1}});
 eq[j++]=make({{10,1},{0,-1},{3,1},{4,-1},{8,-1}});
 eq[j++]=make({{1,1},{2,1},{7,-1},{8,-1}});
 eq[j++]=make({{12,1},{1,-1},{3,1},{6,-1},{8,-1}});
 eq[j++]=make({{4,1},{5,1},{6,-1},{7,-1}});
 assert(j==22);
 if(nint==11)for(auto& r:eq){auto old=r;r[9]=old[10];r[10]=old[12];r[11]=old[9];r[12]=old[11];}
}
// Integer row Hermite form: only unimodular operations. In particular,
// never divide a residual equation by its nonunit common factor.
vector<BRow> hnf(vector<BRow> R){
 int k=0,n=R.size();
 for(int j=0;j<width&&k<n;j++){
  int i=k;while(i<n&&!R[i][j])i++;if(i==n)continue;swap(R[k],R[i]);
  for(i=k+1;i<n;i++)while(R[i][j]){
   ll q=R[k][j]/R[i][j];
   for(int c=j;c<width;c++)R[k][c]=checked(R[k][c]-q*R[i][c]);
   swap(R[k],R[i]);
  }
  if(R[k][j]<0)for(int c=j;c<width;c++)R[k][c]=-R[k][c];
  for(i=0;i<k;i++){
   ll q=R[i][j]/R[k][j];if(R[i][j]%R[k][j]<0)q--;
   for(int c=j;c<width;c++)R[i][c]=checked(R[i][c]-q*R[k][c]);
   assert(0<=R[i][j]&&R[i][j]<R[k][j]);
  }
  k++;
 }
 R.resize(k);return R;
}
void reject(int units){bad++;min_bad_units=min(min_bad_units,units);}
void handle(int bits){
 array<Row,22> R;int n=0;
 for(int z=bits;z;z&=z-1)R[n++]=eq[__builtin_ctz(z)];
 int rank=0,div=-1;
 // Each unit pivot uniquely determines one internal variable.
 while(true){
  int i=-1,j=-1;
  for(int k=0;k<n&&i<0;k++)for(int l=0;l<nint;l++)if(llabs(R[k][l])==1){i=k;j=l;break;}
  if(i<0)break;
  Row a=R[i];R[i]=R[--n];rank++;
  for(int k=0;k<n;k++){ll c=R[k][j]*a[j];if(c)for(int l=0;l<C;l++)R[k][l]=checked(R[k][l]-c*a[l]);}
 }
 const int units=rank;
 int i=-1,j=-1;bool nonzero=false;
 for(int k=0;k<n;k++)for(int l=0;l<nint;l++)if(R[k][l]){nonzero=true;if(llabs(R[k][l])==2){i=k;j=l;}}
 if(nonzero){
  if(i<0){reject(units);return;}
  Row a=R[i];R[i]=R[--n];rank++;div=0;
  for(int l=0;l<nint;l++)if(a[l]%2){reject(units);return;}
  for(int l=0;l<width;l++)if(a[nint+l]%2)div|=1<<l;
  for(int k=0;k<n;k++){
   if(R[k][j]%2){reject(units);return;}
   ll c=R[k][j]/a[j];if(c)for(int l=0;l<C;l++)R[k][l]=checked(R[k][l]-c*a[l]);
  }
 }
 vector<BRow> v;
 for(int k=0;k<n;k++){
  for(int l=0;l<nint;l++)if(R[k][l]){reject(units);return;}
  BRow b(width);bool nz=false;
  for(int l=0;l<width;l++){b[l]=R[k][nint+l];nz|=b[l]!=0;}
  if(nz)v.push_back(b);
 }
 v=hnf(v);
 // A condition L in 2H is unchanged by adding a residual zero equation.
 // Reduce L modulo the binary span of the residual rows.
 if(div>=0){
  unsigned span=1;
  for(auto b:v){int m=0;for(int l=0;l<width;l++)if(b[l]%2)m|=1<<l;unsigned old=span;for(int x=0;x<(1<<width);x++)if(old>>x&1)span|=1u<<(x^m);}
  int best=div;for(int x=0;x<(1<<width);x++)if(span>>x&1)best=min(best,div^x);div=best;
 }
 hist[{rank,div,v}]+=__builtin_popcount((unsigned)bits)%2?-1:1;
 raw[rank][div>=0]++;good++;
}
int main(int argc,char**argv){
 assert(argc==2);string mode=argv[1];assert(mode=="full"||mode=="A");
 nint=mode=="full"?9:11;width=C-nint;init();
 for(int b=0;b<(1<<22);b++)handle(b);
 assert(good+bad==(1<<22));
 if(nint==9)assert(bad==0&&hist.size()==1327);
 else assert(bad==52&&min_bad_units>=8&&hist.size()==119);
 cerr<<mode<<": exact "<<good<<", bounded exceptions "<<bad<<", patterns "<<hist.size();if(bad)cerr<<", minimum exception unit pivots "<<min_bad_units;cerr<<"\n";
 for(int r=0;r<=nint;r++)cerr<<r<<" "<<raw[r][0]<<" "<<raw[r][1]<<"\n";
 ll nonzero=0;
 for(auto&[k,v]:hist)if(v){nonzero++;cout<<k.r<<" "<<k.div<<" "<<k.rows.size()<<" "<<v;for(auto b:k.rows)for(ll x:b)cout<<" "<<x;cout<<"\n";}
 assert(nonzero==(ll)hist.size());
}
