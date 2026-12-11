#include <array>
#include <cassert>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
int main(){
 constexpr int p=17; array<array<int,p>,6> pow{}; for(int x=0;x<p;x++){pow[0][x]=1;for(int e=1;e<6;e++)pow[e][x]=pow[e-1][x]*x%p;}
 map<pair<int,int>,long long> stats; map<pair<int,int>,array<int,6>> ex; long long tried=0;
 for(int a5=0;a5<p;a5++)for(int a4=0;a4<p;a4++)for(int a3=0;a3<p;a3++)for(int a2=0;a2<p;a2++)for(int a1=0;a1<p;a1++){
  array<int,p> hist{};for(int x=0;x<p;x++)++hist[(a5*pow[5][x]+a4*pow[4][x]+a3*pow[3][x]+a2*pow[2][x]+a1*x)%p];
  int sum=0;for(int j=0;j<p;j++)sum+=j*hist[j];
  for(int a0=0;a0<p;a0++){
   int n16=hist[(16-a0+p)%p];++tried;
   if(sum==34||sum==51){stats[{sum,n16}]++;ex[{sum,n16}]={a0,a1,a2,a3,a4,a5};}
   sum+=17-17*n16;
  }
 }
 assert(tried==24137569); assert(stats.size()==2); assert((stats[make_pair(34,0)]==1)); assert((stats[make_pair(51,0)]==613));
 cout<<"tried "<<tried<<'\n';for(auto [k,v]:stats){cout<<k.first<<" "<<k.second<<" count "<<v<<" example ";for(int a:ex[k])cout<<a<<",";cout<<"\n";}
 for(int b:{6,7}){int m2nz=0,m3nz=0;for(int mask=0;mask<(1<<17);mask++)if(__builtin_popcount((unsigned)mask)==b){int m1=0,m2=0,m3=0;for(int x=0;x<17;x++)if(mask>>x&1){m1+=x;m2+=x*x;m3+=x*x*x;}if(m1%17)continue;if(m2%17)++m2nz;else{assert(m3%17);++m3nz;}} cout<<"centered "<<b<<" second nonzero "<<m2nz<<" third first "<<m3nz<<"\n";if(b==6)assert(m2nz==680&&m3nz==48);else assert(m2nz==1080&&m3nz==64);}
}
