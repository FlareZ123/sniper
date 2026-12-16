// Exact ordered-final-sum checker for a boundary-modified interval.
// Minimal gap representatives modulo three suffice by monotone lifting.
// C++20, standard library only. Binary records use t offset bytes and 2t label bytes.
#include <algorithm>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
struct Pair {int x,y,sum; uint32_t mask;};
struct Solver {
 int t; const vector<int>&pool; const vector<Pair>&pairs;vector<int>a;vector<int>choice;uint64_t nodes=0;
 Solver(vector<int>aa,const vector<int>&p,const vector<Pair>&pp):t(aa.size()),pool(p),pairs(pp),a(move(aa)),choice(t){}
 bool dfs(int i,uint32_t used,uint64_t sums,int previous){
  nodes++;if(i==t)return true;
  for(int j=0;j<(int)pairs.size();j++){
   const auto &p=pairs[j];if(used&p.mask)continue;
   const int z=a[i]+p.sum;if(z%3)continue;const int q=z/3;
   if(sums>>q&1)continue;
   if(i>0&&z<=previous)continue;
   choice[i]=j;
   if(dfs(i+1,used|p.mask,sums|(1ull<<q),z))return true;
  }return false;
 }
 bool solve(){return dfs(0,0,0,-1);}
 bool check()const{
  vector<int>labels,finals;for(int i=0;i<t;i++){const auto&p=pairs[choice[i]];labels.push_back(p.x);labels.push_back(p.y);int z=a[i]+p.x+p.y;if(z%3)return false;finals.push_back(z);}
  sort(labels.begin(),labels.end());if(labels!=pool)return false;
  for(int i=1;i<t;i++)if(finals[i-1]>=finals[i])return false; return true;
 }
};
int main(int argc,char**argv){
 ios::sync_with_stdio(false);cin.tie(nullptr);
 if(argc!=5){cerr<<"usage: distinct_pair_ordered_near t r s forbidden_mode(0:none 1:max 2:min 3:both)\n";return 2;}
 const int t=atoi(argv[1]),r=atoi(argv[2]),s=atoi(argv[3]),mode=atoi(argv[4]);
 if((t<2||t>12)||r<0||r>2||s<0||s>2||mode<0||mode>3){cerr<<"unsupported parameters\n";return 2;}
 const int N=2*t;
 vector<int>pool;for(int v=1;v<=N;v++)if(!(r&&v==r)&&!(s&&v==N))pool.push_back(v);
 if(r)pool.push_back(0);if(s)pool.push_back(N+s);sort(pool.begin(),pool.end());
 if((int)pool.size()!=N||adjacent_find(pool.begin(),pool.end())!=pool.end())return 3;
 const bool forbidMax=(mode&1)&&s==2,forbidMin=(mode&2)&&r==2;
 vector<Pair>pairs;int lo=1000,hi=-1;
 for(int i=0;i<N;i++)for(int j=i+1;j<N;j++){
  int x=pool[i],y=pool[j];
  if(forbidMax&&x==N-1&&y==N+2)continue;
  if(forbidMin&&x==0&&y==1)continue;
  pairs.push_back({x,y,x+y,(1u<<i)|(1u<<j)});lo=min(lo,x+y);hi=max(hi,x+y);
 }
 const int W=hi-lo,maxGap=2,maxA=2+(t-1)*maxGap;
 if(maxA>=256||(maxA+hi)/3>=64){cerr<<"encoding bound exceeded\n";return 3;}
 const int poolSum=accumulate(pool.begin(),pool.end(),0);
 vector<int>a(t),worst;uint64_t raw=0,cases=0,nodes=0,maxnodes=0;
 vector<char>buffer;buffer.reserve(1u<<16);auto flush=[&](){if(!buffer.empty()){cout.write(buffer.data(),buffer.size());buffer.clear();}};
 auto started=chrono::steady_clock::now();
 for(int base=0;base<3;base++){
  a[0]=base;function<void(int)>rec=[&](int i){
   if(i==t){
    raw++;if((accumulate(a.begin(),a.end(),0)+poolSum)%3)return;
    Solver solver(a,pool,pairs);bool ok=solver.solve();cases++;nodes+=solver.nodes;
    if(solver.nodes>maxnodes){maxnodes=solver.nodes;worst=a;}
    if(!ok||!solver.check()){
     flush();cerr<<"{\"status\":\"FAIL\",\"t\":"<<t<<",\"r\":"<<r<<",\"s\":"<<s<<",\"forbidden_mode\":"<<mode<<",\"offsets\":[";
     for(int j=0;j<t;j++){if(j)cerr<<",";cerr<<a[j];}
     cerr<<"],\"cases\":"<<cases<<",\"nodes\":"<<solver.nodes<<"}\n";exit(1);
    }
    for(int z:a)buffer.push_back(static_cast<unsigned char>(z));
    for(int j:solver.choice){buffer.push_back(static_cast<unsigned char>(pairs[j].x));buffer.push_back(static_cast<unsigned char>(pairs[j].y));}
    if(buffer.size()>=(1u<<16))flush();return;
   }
   for(int g=0;g<=maxGap;g++){a[i]=a[i-1]+g;rec(i+1);}
  };rec(1);
 }
 flush();cerr<<"{\"status\":\"PASS\",\"t\":"<<t<<",\"r\":"<<r<<",\"s\":"<<s<<",\"forbidden_mode\":"<<mode<<",\"pool\":[";
 for(int j=0;j<N;j++){if(j)cerr<<",";cerr<<pool[j];}
 cerr<<"],\"min_allowed_pair_sum\":"<<lo<<",\"max_allowed_pair_sum\":"<<hi<<",\"pair_sum_span\":"<<W<<",\"max_gap\":"<<maxGap<<",\"raw_vectors\":"<<raw<<",\"compatible_vectors\":"<<cases<<",\"nodes\":"<<nodes<<",\"max_nodes\":"<<maxnodes<<",\"worst\":[";
 for(int j=0;j<t;j++){if(j)cerr<<",";cerr<<worst[j];}
 cerr<<"],\"record_bytes\":"<<3*t<<",\"elapsed_seconds\":"<<chrono::duration<double>(chrono::steady_clock::now()-started).count()<<"}\n";
 return 0;
}
