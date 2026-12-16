// Independent target-driven exhaustive K4 residue decision, Agent 28.
#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <cstdlib>
#include <cstdint>
using namespace std;
using A=array<int,3>;
int main(int argc,char**argv){
 if(argc!=3){cerr<<"usage: k4 min_r max_r\n";return 2;}
 int lo=atoi(argv[1]),hi=atoi(argv[2]);if(lo<2||hi<lo||hi>100)return 2;
 bool disagreement=false;
 for(int r=lo;r<=hi;r++){
  auto mod=[r](int x){return (x%r+r)%r;};
  auto legal=[r](int x,int y,int z){int s=x+y+z;return s==r-1||(s==2*r-1&&max({x,y,z})==r-1);};
  vector<A> a;vector<vector<array<int,2>>> qrows(r);
  for(int x=0;x<r;x++)for(int y=0;y<r;y++){int z=mod(-1-x-y);if(legal(x,y,z)){a.push_back({x,y,z});qrows[x].push_back({y,z});}}
  uint64_t covered=0,missing=0,bad=0;int best=99999;array<int,6> witness{};
  // Edge order 01,02,03,12,13,23. Last residue is forced by divisibility.
  for(int x=0;x<r;x++)for(int y=0;y<r;y++)for(int z=0;z<r;z++)for(int u=0;u<r;u++)for(int v=0;v<r;v++){
   int w=mod(-4-x-y-z-u-v);bool found=false;
   bool predicted=max({x,y,z,u,v,w})<=r-3 && x+y+z+u+v+w==5*r-4;
   // No pruning using the predicted answer.
   for(auto p:a){
    int q0=mod(x-p[0]),s0=mod(y-p[1]),t0=mod(z-p[2]);
    for(auto q:qrows[q0]){
     int s1=mod(u-q[0]),s2=mod(-1-s0-s1);
     if(!legal(s0,s1,s2))continue;
     int t1=mod(v-q[1]),t2=mod(w-s2);
     if(legal(t0,t1,t2)){found=true;break;}
    }
    if(found)break;
   }
   if(found){covered++;}else{missing++;int sum=x+y+z+u+v+w;if(sum<best){best=sum;witness={x,y,z,u,v,w};}}
   if(found==predicted)bad++;
  }
  cout<<"r="<<r<<" states="<<a.size()<<" covered="<<covered<<" missing="<<missing<<" disagreements="<<bad;
  if(missing){cout<<" minimum_sum="<<best<<" order="<<4+6*r+best<<" t=";for(auto x:witness)cout<<x<<",";}
  cout<<endl; disagreement|=bad!=0;
 }
 return disagreement?1:0;
}
