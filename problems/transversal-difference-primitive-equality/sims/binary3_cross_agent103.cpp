#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
#include <algorithm>
using namespace std;
constexpr int N=8;
array<int,N> f{},g{};
uint64_t total[4]{},hist[4][65]{},eqcount[4]{},eq_no_single[4]{};
int minimum[4]={1000,1000,1000,1000};
void visit(int k,int x){
 if(x==N){
  ++total[k];int sum=0;bool singleton=false;
  for(int u=0;u<N;++u){unsigned d=0;for(int y=0;y<N;++y)d|=1u<<(f[y^u]^g[y]^(y&u));sum+=popcount(d);singleton |= popcount(d)==1;}
  minimum[k]=min(minimum[k],sum);++hist[k][sum];if(sum==27){++eqcount[k];if(!singleton)++eq_no_single[k];}
  if(sum<27){cerr<<"COUNTEREXAMPLE "<<sum<<"\n";for(int a:f)cerr<<a<<",";cerr<<"\n";for(int a:g)cerr<<a<<",";cerr<<"\n";exit(1);}
  return;
 }
 for(int a=0;a<k;++a){g[x]=f[x]^a;visit(k,x+1);}
}
int main(){for(int m=0;m<4096;++m){int t=m;for(int x:{3,5,6,7}){f[x]=t&7;t>>=3;}for(int k:{2,3})visit(k,1);}for(int k:{2,3})cout<<"k="<<k<<" tests="<<total[k]<<" min="<<minimum[k]<<" eq="<<eqcount[k]<<" eq_no_single="<<eq_no_single[k]<<"\n";}
