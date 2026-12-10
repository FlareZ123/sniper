#include <array>
#include <algorithm>
#include <cassert>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
using A=array<int,3>;
struct State{A w;int s,t;};
constexpr int d=4224,L=384,M=352,E=846;
constexpr A u{33,1430,2761},v{2340,1560,324};
constexpr array<A,3> slack{{{-1,845,1},{842,-1,4},{845,1,-1}}};
int main(){
 map<A,array<vector<State>,3>> tab;
 for(int s=0;s<L;s++)for(int t=0;t<M;t++)for(int i=0;i<3;i++){
  A w,r;
  for(int j=0;j<3;j++){w[j]=s*u[j]+t*v[j]+slack[i][j];r[j]=(w[j]%d+d)%d;}
  tab[r][i].push_back({w,s,t});
 }
 assert(tab.size()==d);
 long long examined=0;int best=1000000000,min_max_mixed=1000000000; A bestw{},bestr{};array<State,3> bests;
 for(auto&[r,a]:tab){
  for(auto&z:a) assert(z.size()==32);
  for(auto&x:a[0])for(auto&y:a[1])for(auto&z:a[2]){
   ++examined;A w{max({x.w[0],y.w[0],z.w[0]}),max({x.w[1],y.w[1],z.w[1]}),max({x.w[2],y.w[2],z.w[2]})};
   int k=(w[0]+w[1]+w[2]-E+1)/d;
   assert(w[0]+w[1]+w[2]==d*k+E-1);
   min_max_mixed=min(min_max_mixed,max({x.s+x.t,y.s+y.t,z.s+z.t}));
   if(k<best){best=k;bestw=w;bestr=r;bests={x,y,z};}
  }
 }
 cout<<"examined="<<examined<<" best="<<best<<" minmax="<<min_max_mixed<<" a="<<bestw[0]<<","<<bestw[1]<<","<<bestw[2]<<" r="<<bestr[0]<<","<<bestr[1]<<","<<bestr[2]<<"\n";
 for(auto&h:bests){cout<<h.s<<","<<h.t<<" pure=";for(int i=0;i<3;i++){assert((bestw[i]-h.w[i])%d==0);cout<<(bestw[i]-h.w[i])/d<<",";}cout<<"\n";}
}
