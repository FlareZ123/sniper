// Nonexhaustive local search; exact witness counting is separate.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <random>
#include <vector>
using namespace std;
constexpr int N=1<<14,W=N/64,K=7;
using Mask=array<uint64_t,W>;
vector<Mask> open(N);
int wt(int x){return __builtin_popcount((unsigned)x)+(__builtin_parity((unsigned)x));}
int evaluate(const array<int,K>& b){int count=0;for(int j=0;j<W;j++){uint64_t x=~0ULL;for(int c:b)x&=open[c][j];count+=__builtin_popcountll(x);}return count;}
int main(int argc,char**argv){
 int restarts=argc>1?atoi(argv[1]):100;
 uint64_t seed=argc>2?strtoull(argv[2],nullptr,10):20261201;
 mt19937_64 rng(seed);
 for(int c=0;c<N;c++)for(int x=0;x<N;x++){int d=wt(c^x);if(d!=8&&c!=x)open[c][x/64]|=1ULL<<(x%64);}
 int best=N;array<int,K> champion{};
 for(int r=0;r<restarts;r++){
  array<int,K>b{};
  if(r&&r%4){b=champion;int changes=1+r%3;for(int k=0;k<changes;k++){int i=1+rng()%(K-1);do{b[i]=rng()%N;}while(count(b.begin(),b.end(),b[i])>1);}}
  else{for(int i=1;i<K;i++){do{b[i]=rng()%N;}while(find(b.begin(),b.begin()+i,b[i])!=b.begin()+i);}}
  int score=evaluate(b);
  for(int pass=0;pass<15;pass++){
   bool improved=false;array<int,K-1> order={1,2,3,4,5,6};shuffle(order.begin(),order.end(),rng);
   for(int i:order){
    Mask base{};for(int j=0;j<W;j++){uint64_t x=~0ULL;for(int k=0;k<K;k++)if(k!=i)x&=open[b[k]][j];base[j]=x;}
    vector<pair<int,uint64_t>> nonzero;for(int j=0;j<W;j++)if(base[j])nonzero.emplace_back(j,base[j]);
    int local=score,arg=b[i],ties=1;
    for(int c=0;c<N;c++){if(find(b.begin(),b.end(),c)!=b.end())continue;int z=0;for(auto [j,x]:nonzero){z+=__builtin_popcountll(x&open[c][j]);if(z>local)break;}if(z<local){local=z;arg=c;ties=1;}else if(z==local&&rng()%++ties==0)arg=c;}
    if(local<score)improved=true;b[i]=arg;score=local;
   }
   if(score<best){best=score;champion=b;cout<<"best "<<best<<" restart "<<r<<" pass "<<pass<<" centers";for(int x:b)cout<<" "<<(x|(__builtin_parity((unsigned)x)<<14));cout<<endl;}
   if(!improved)break;
  }
  assert(evaluate(b)==score);
 }
 cerr<<"final best "<<best<<" seed "<<seed<<" restarts "<<restarts<<endl;
}
