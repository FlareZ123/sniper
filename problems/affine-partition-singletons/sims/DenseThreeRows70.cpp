// Exact F17 quadratic evaluation grid census; C++17, no external libraries.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using Mask=uint32_t;
using Triple=array<int,3>;
using Partition=array<Mask,17>;
int mod(int x){return (x%17+17)%17;}
int inv(int x){for(int y=1;y<17;y++)if(mod(x*y)==1)return y;abort();}
int pc(Mask x){return __builtin_popcount(x);}
int top3(const Partition&p,Mask active){
 int a=0,b=0,c=0;for(Mask v:p){int z=pc(v&active);if(z>=a){c=b;b=a;a=z;}else if(z>=b){c=b;b=z;}else if(z>c)c=z;}return a+b+c;
}
int main(){
 vector<Triple> sets;for(int a=1;a<17;a++)for(int b=a+1;b<17;b++)sets.push_back({0,a,b});
 const Mask all=(Mask(1)<<27)-1;
 long long grids=0,masks=0,tests=0;int max4=0,max5=0;
 for(int r=2;r<17;r++)for(auto B:sets)for(auto C:sets){
  ++grids;array<Triple,27> xyz;Partition sum={};int z=0;
  for(int x:{0,1,r})for(int y:B)for(int w:C){xyz[z]={x,y,w};sum[mod(x+y+w)]|=Mask(1)<<z;++z;}
  int k4=top3(sum,all);max4=max(max4,k4);if(k4<11)continue;
  vector<Mask> valid;
  for(int i=0;i<17;i++)for(int j=i+1;j<17;j++)for(int k=j+1;k<17;k++){
   Mask m=sum[i]|sum[j]|sum[k];if(pc(m)>=11)valid.push_back(m);
  }
  masks+=valid.size();
  for(int u=2;u<17;u++)for(int v=2;v<17;v++)if(u!=v){
   // Q(0), Q(1), Q(infinity) scaled by their nonzero coefficients at u.
   int a=mod((1-v)*inv(mod(1-u))),b=mod(v*inv(u)),c=mod(v*(v-1)*inv(mod(u*(u-1))));
   Partition p={};for(int i=0;i<27;i++)p[mod(a*xyz[i][0]+b*xyz[i][1]+c*xyz[i][2])]|=Mask(1)<<i;
   for(Mask m:valid){++tests;max5=max(max5,top3(p,m));}
  }
 }
 cout<<"grids="<<grids<<" max4="<<max4<<" masks>=11="<<masks<<" fifth_tests="<<tests<<" max5_on_large_four_masks="<<max5<<"\n";
 assert(grids==216000 && max4==19 && masks==153819 && tests==32301990 && max5==10);
}
