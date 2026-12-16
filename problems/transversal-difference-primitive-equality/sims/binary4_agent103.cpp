#include <array>
#include <algorithm>
#include <cassert>
#include <bit>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using Mask=uint32_t;
constexpr int N=16;
array<vector<Mask>,3> planes;
array<int,16> a{},f{};
vector<int> mons;
array<vector<int>,16> vals;
uint64_t total=0,no_line=0,strict=0;
int minimum=1000, minimum_no_line=1000;
array<uint64_t,257> histogram{};
int pop(Mask m){return popcount(m);}
void eval(){
  ++total;
  f=a;
  for(int i=1;i<N;i<<=1) for(int x=0;x<N;++x) if(x&i) f[x]^=f[x^i];
  int sum=1;
  bool line=false;
  for(int u=1;u<N;++u){
    Mask d=0;
    for(int x=0;x<N;++x) d|=1u<<(f[x^u]^f[x]^(x&u));
    int n=pop(d);
    assert(n>=2 && n%2==0);
    if(n==2) line=true;
    sum+=n;
  }
  ++histogram[sum];
  minimum=min(minimum,sum);
  if(!line){++no_line;minimum_no_line=min(minimum_no_line,sum);}
  if(sum<81){
    ++strict;
    cerr<<"COUNTEREXAMPLE sum="<<sum<<" f=";
    for(int x:f) cerr<<x<<",";
    cerr<<"\n";
  }
}
void recurse(int j){
  if(j==(int)mons.size()){eval();return;}
  int m=mons[j];
  for(int x:vals[m]){a[m]=x; recurse(j+1);}
}
int main(){
 for(int i=0;i<3;++i){
  int u=1<<i;
  for(int v=1;v<N;++v) if(v!=u){Mask w=1u|1u<<u|1u<<v|1u<<(u^v);planes[i].push_back(w);}
  sort(planes[i].begin(),planes[i].end());planes[i].erase(unique(planes[i].begin(),planes[i].end()),planes[i].end());
  assert(planes[i].size()==7);
 }
 for(int m=0;m<N;++m)if(pop(m)>=2)mons.push_back(m);
 for(Mask w0:planes[0])for(Mask w1:planes[1])for(Mask w2:planes[2]){
  array<Mask,3> w{w0,w1,w2};
  for(int m:mons){Mask k=(1u<<N)-1;for(int i=0;i<3;++i)if(m&(1<<i))k&=w[i];vals[m].clear();for(int x=0;x<N;++x)if(k>>x&1)vals[m].push_back(x);}
  recurse(0);
 }
 cout<<"tuples=343 functions_with_multiplicity="<<total<<" no_collinear="<<no_line<<" minimum="<<minimum<<" no_line_minimum="<<minimum_no_line<<" strict="<<strict<<"\n";
 for(int i=0;i<=256;++i)if(histogram[i])cout<<i<<" "<<histogram[i]<<"\n";
 return strict?1:0;
}
