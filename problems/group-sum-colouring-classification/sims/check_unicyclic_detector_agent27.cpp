// Independent exact enumeration of cyclic intersection determinants.
// Build: c++ -O3 -std=c++17 check_unicyclic_detector.cpp -o check && ./check
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using I=int64_t;
struct Cell {int s=0; vector<int> centers;};
void audit(vector<int> b){
 int m=b.size(), L=4*m,n=0; I P=1;
 for(int x:b){P*=x;n+=x+3;} --P;
 I hits=0, checks=0, patterns=0;
 // Enumerate all non-B boundary edges, then all even transition subsets.
 // Each even transition subset determines exactly two R/S taggings.
 for(unsigned mask=0;mask<(1u<<L);++mask){
  int t=__builtin_popcount(mask); if(t<4)continue;
  vector<int> cuts; for(int j=0;j<L;++j)if(mask>>j&1)cuts.push_back(j);
  vector<Cell> seg(t);
  for(int j=0;j<t;++j){int end=j+1<t?cuts[j+1]:cuts[0]+L;
   for(int v=cuts[j]+1;v<=end;++v){int u=v%L; seg[j].s+=(u%2?1:-1);if(u%4==0)seg[j].centers.push_back(u/4);}
  }
  for(unsigned tr=0;tr<(1u<<t);++tr){
   int z=__builtin_popcount(tr);if(z<4||z%2)continue;
   ++patterns;vector<Cell> cells;for(int j=0;j<t;++j)if(tr>>j&1)cells.push_back(seg[j]);
   vector<int> included(m,-1);
   function<void(int,I,I)> visit_cell;
   visit_cell=[&](int j,I X,I Y){
    if(j==z){++checks; I det=X+((z/2)%2?Y:-Y);
      if(det && det%P==0){++hits;assert(det==P||det==-P);assert(t==2*m&&z==t);
       for(int i=0;i<m;++i)assert(included[i]==b[i]-1);
       for(auto &c:cells){assert(c.centers.size()<=1);if(c.centers.size())assert(c.s==1);else assert(c.s==-1);}
      }return;}
    auto &c=cells[j];
    function<void(int,int)> pick=[&](int k,int s){
      if(k==(int)c.centers.size()){if(j%2)visit_cell(j+1,X,Y*s);else visit_cell(j+1,X*s,Y);return;}
      int i=c.centers[k];for(int u=0;u<b[i];++u){included[i]=u;pick(k+1,s+u);}included[i]=-1;
    };pick(0,c.s);
   };visit_cell(0,1,1);
  }
 }
 assert(hits==1);cout<<"PASS n="<<n<<" P="<<P<<" : "<<patterns<<" transition patterns, "<<checks<<" determinant checks, unique pattern x2\n";
}
int main(){audit({2,2,6});audit({2,3,4});audit({2,3,5});audit({2,2,8});}
