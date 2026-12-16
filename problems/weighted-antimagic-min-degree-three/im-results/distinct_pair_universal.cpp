// Exact universal fixed-order paired-sum verifier.
// C++20, standard library only. Binary stdout: for each compatible reduced offset
// vector, t unsigned bytes of offsets followed by 2t bytes of its witness pairs.
#include <algorithm>
#include <bit>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <numeric>
#include <sstream>
#include <vector>
using namespace std;
struct Solver {
 int t,N; vector<int>a; vector<pair<int,int>>sol; uint64_t nodes=0;
 explicit Solver(vector<int>aa):t(aa.size()),N(2*t),a(move(aa)),sol(t){}
 bool dfs(int i,uint32_t used,uint64_t sums,int previous){
  nodes++;
  if(i==t)return true;
  for(int x=1;x<=N;x++)if(!(used>>(x-1)&1))
   for(int y=x+1;y<=N;y++)if(!(used>>(y-1)&1)){
    const int z=a[i]+x+y;
    if(z%3)continue;
    const int q=z/3;
    if(q<0||q>=64){cerr<<"INTERNAL final-sum bit range\n";exit(4);}
    if(sums>>q&1)continue;
    // Equal-offset leaves are interchangeable; order their distinct final sums.
    if(i>0&&a[i]==a[i-1]&&z<=previous)continue;
    sol[i]={x,y};
    if(dfs(i+1,used|(1u<<(x-1))|(1u<<(y-1)),sums|(1ull<<q),z))return true;
   }
  return false;
 }
 bool solve(){return dfs(0,0,0,-1);}
 bool check()const{
  vector<int>labels,finals;
  for(int i=0;i<t;i++){auto[x,y]=sol[i];labels.push_back(x);labels.push_back(y);int v=a[i]+x+y;if(v%3)return false;finals.push_back(v);}
  sort(labels.begin(),labels.end());for(int j=0;j<N;j++)if(labels[j]!=j+1)return false;
  sort(finals.begin(),finals.end());return adjacent_find(finals.begin(),finals.end())==finals.end();
 }
};
int main(int argc,char**argv){
 ios::sync_with_stdio(false);cin.tie(nullptr);
 if(argc!=2){cerr<<"usage: distinct_pair_universal t (5 or 6)\n";return 2;}
 const int t=atoi(argv[1]);if(t!=5&&t!=6){cerr<<"only t=5,6 is supported\n";return 2;}
 const int W=4*t-4, maxGap=W+3;
 vector<int>a(t),worst;uint64_t cases=0,nodes=0,maxnodes=0,raw=0;
 vector<char>buffer;buffer.reserve(1u<<16);
 auto flush=[&](){if(!buffer.empty()){cout.write(buffer.data(),buffer.size());buffer.clear();}};
 auto started=chrono::steady_clock::now();
 for(int base=0;base<3;base++){
  a[0]=base;
  function<void(int)>rec=[&](int i){
   if(i==t){
    raw++;
    if((accumulate(a.begin(),a.end(),0)+t*(2*t+1))%3)return;
    Solver s(a);bool ok=s.solve();cases++;nodes+=s.nodes;
    if(s.nodes>maxnodes){maxnodes=s.nodes;worst=a;}
    if(!ok||!s.check()){
     flush();cerr<<"{\"status\":\"FAIL\",\"t\":"<<t<<",\"offsets\":[";
     for(int j=0;j<t;j++){if(j)cerr<<",";cerr<<a[j];}
     cerr<<"],\"cases\":"<<cases<<",\"nodes\":"<<s.nodes<<"}\n";exit(1);
    }
    for(int z:a)buffer.push_back(static_cast<unsigned char>(z));
    for(auto[x,y]:s.sol){buffer.push_back(static_cast<unsigned char>(x));buffer.push_back(static_cast<unsigned char>(y));}
    if(buffer.size()>=(1u<<16))flush();return;
   }
   for(int gap=0;gap<=maxGap;gap++){a[i]=a[i-1]+gap;rec(i+1);}
  };rec(1);
 }
 flush();
 cerr<<"{\"status\":\"PASS\",\"t\":"<<t<<",\"pair_sum_span\":"<<W<<",\"max_gap\":"<<maxGap<<",\"raw_vectors\":"<<raw<<",\"compatible_vectors\":"<<cases<<",\"nodes\":"<<nodes<<",\"max_nodes\":"<<maxnodes<<",\"worst\":[";
 for(int j=0;j<t;j++){if(j)cerr<<",";cerr<<worst[j];}
 cerr<<"],\"record_bytes\":"<<3*t<<",\"elapsed_seconds\":"<<chrono::duration<double>(chrono::steady_clock::now()-started).count()<<"}\n";
 return 0;
}
