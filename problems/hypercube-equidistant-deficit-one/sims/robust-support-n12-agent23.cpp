// Exact n=12 residual minimum, compile: g++ -O3 -std=c++17 FILE.cpp
#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <cstdint>
#include <numeric>
#include <map>
#include <cassert>
using namespace std;
constexpr int N=12,R=4,P=1<<R,V=1<<(N-2),W=V/64;
array<int,P> hist{};
array<int,1<<(N-1)> idx{};
vector<int> words;
array<array<uint64_t,W>,V> cover{};
vector<array<int,P>> transforms;
uint64_t total=0,parity=0,distinct=0,originmax=0,canonical=0;
int best=V;array<int,R+1> witness{};map<int,uint64_t> distribution;
int fold(int w){if(w&(1<<(N-1)))w^=(1<<N)-1;return w;}
void eval(){
 ++total;
 if(hist[0]<*max_element(hist.begin(),hist.end()))return;
 ++originmax;
 int xo=0;for(int a=0;a<P;a++)if(hist[a]&1)xo^=a;
 if(xo)return;
 ++parity;
 array<int,R+1> rows{};int col=0;
 for(int a=0;a<P;a++)for(int k=0;k<hist[a];k++,col++)
  for(int r=0;r<R;r++)if(a>>r&1)rows[r+1]|=1<<col;
 for(int r=1;r<=R;r++)rows[r]=fold(rows[r]);
 for(int r=0;r<=R;r++)for(int s=0;s<r;s++)if(rows[r]==rows[s])return;
 ++distinct;
 for(const auto &g:transforms){
  if(hist[g[0]]<hist[0])continue;
  for(int a=1;a<P;a++){
   if(hist[g[a]]>hist[a])return;
   if(hist[g[a]]<hist[a])break;
  }
 }
 ++canonical;
 int rem=0;
 for(int j=0;j<W;j++){
  uint64_t c=0;
  for(int r=0;r<=R;r++){
   assert(idx[rows[r]]>=0);
   c|=cover[idx[rows[r]]][j];
  }
  rem+=__builtin_popcountll(~c);
 }
 distribution[rem]++;
 if(rem<best){best=rem;witness=rows;}
}
void recurse(int a,int rem){
 if(a==P-1){hist[a]=rem;eval();return;}
 for(int k=0;k<=rem;k++){hist[a]=k;recurse(a+1,rem-k);}
}
int main(){
 idx.fill(-1);
 for(int x=0;x<(1<<(N-1));x++)if(!__builtin_parity((unsigned)x)){
  idx[x]=words.size();words.push_back(x);
 }
 assert(words.size()==V);
 for(int i=0;i<V;i++)for(int j=0;j<V;j++)
  if(i==j||__builtin_popcount((unsigned)(words[i]^words[j]))==N/2)
   cover[i][j/64]|=1ULL<<(j%64);
 array<int,R> p{};iota(p.begin(),p.end(),0);
 do{
  for(int flip=0;flip<P;flip++){
   array<int,P> g{};
   for(int a=0;a<P;a++){
    g[a]=flip;
    for(int r=0;r<R;r++)if(a>>r&1)g[a]^=1<<p[r];
   }
   transforms.push_back(g);
  }
 }while(next_permutation(p.begin(),p.end()));
 assert(transforms.size()==384);
 recurse(0,N);
 cout<<"compositions="<<total<<" originmax="<<originmax<<" even="<<parity
     <<" distinct="<<distinct<<" canonical="<<canonical<<" minimum="<<best<<" witness=";
 for(int x:witness)cout<<x<<",";
 cout<<"\n";
 for(auto [u,c]:distribution)cout<<u<<":"<<c<<" ";
 cout<<"\n";
 assert(total==17383860 && originmax==1657130 && parity==104405 &&
        distinct==95144 && canonical==3483 && best==20 && distribution[20]==3);
}
