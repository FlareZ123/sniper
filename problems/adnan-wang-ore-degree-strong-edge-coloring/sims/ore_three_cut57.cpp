// Exact orbit census for the three-stub palette lemma (Agent 57).
// g++ -std=c++17 -O3 ore_three_cut57.cpp && ./a.out
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
using W=uint64_t;
constexpr int FULL=4095;
W down[64]; int bit[3][3];
int pc(int x){return __builtin_popcount((unsigned)x);}
struct P{array<int,3> u{},a{};};
W signature(const P&p){
 W out=0;
 for(int x=p.a[0];x;x&=x-1){int X=x&-x;
 for(int y=p.a[1]&~X;y;y&=y-1){int Y=y&-y;
 for(int z=p.a[2]&~(X|Y);z;z&=z-1){int Z=z&-z, v[]={X,Y,Z}, m=0;
 for(int i=0;i<3;i++)for(int j=0;j<3;j++)if(i!=j&&!(v[i]&p.u[j]))m|=bit[i][j];
 out|=down[m];}}}return out;
}
struct Census{
 int high; P p; set<W> sig; uint64_t count=0;
 explicit Census(int h):high(h){}
 void rows(int i,const vector<int>& groups){
  if(i==3){++count;sig.insert(signature(p));return;}
  int h=(high>>i)&1;vector<int> next;
  function<void(int,int,int,int,int)> fill=[&](int j,int ru,int ra,int um,int am){
   if(j==(int)groups.size()){if(!ru&&!ra){p.u[i]=um;p.a[i]=am;rows(i+1,next);}return;}
   int g=groups[j],n=pc(g),rem=0;
   for(int k=j+1;k<(int)groups.size();k++)rem+=pc(groups[k]);
   for(int cu=max(0,ru-rem);cu<=min(n,ru);cu++)
   for(int ca=max(0,ra-rem);ca<=min(n-cu,ra);ca++){
    if(ru+ra-cu-ca>rem)continue;
    int rest=g,U=0,A=0;
    for(int k=0;k<cu;k++){int b=rest&-rest;U|=b;rest^=b;}
    for(int k=0;k<ca;k++){int b=rest&-rest;A|=b;rest^=b;}
    size_t old=next.size();if(U)next.push_back(U);if(A)next.push_back(A);if(rest)next.push_back(rest);
    fill(j+1,ru-cu,ra-ca,um|U,am|A);next.resize(old);
   }
  };fill(0,2+h,4-h,0,0);
 }
 void run(){int u=2+(high&1);p.u[0]=(1<<u)-1;p.a[0]=63^p.u[0];rows(1,{p.u[0],p.a[0],FULL^63});}
};
W complement_positions(W x){W r=0;for(int i=0;i<64;i++)if((x>>i)&1)r|=W(1)<<(63-i);return r;}
int main(){
 int t=0;for(int i=0;i<3;i++)for(int j=0;j<3;j++)if(i!=j)bit[i][j]=1<<t++;
 for(int m=0;m<64;m++){int s=m;do{down[m]|=W(1)<<s;if(!s)break;s=(s-1)&m;}while(true);}
 Census C[3]={Census(0),Census(1),Census(2)};
 for(auto& c:C){c.run();cout<<"high mask "<<c.high<<": "<<c.count<<" orbits, "<<c.sig.size()<<" signatures\n";}
 assert(C[0].count==41609&&C[1].count==51175&&C[2].count==51175);
 assert(C[0].sig.size()==51&&C[1].sig.size()==125&&C[2].sig.size()==125);
 for(auto pair: {array<int,2>{0,0},array<int,2>{0,1},array<int,2>{1,2}}){
  int k=0;for(W a:C[pair[0]].sig)for(W b:C[pair[1]].sig){assert(a&complement_positions(b));++k;}
  cout<<"compatible masks "<<pair[0]<<","<<pair[1]<<": "<<k<<" signature pairs PASS\n";
 }
 // An abstract obstruction when two high boundary vertices are on one side.
 P a{{3,12,48},{60,51,15}},b{{7,11,12},{56,52,51}};
 assert(!(signature(a)&complement_positions(signature(b))));
 cout<<"two-high-one-side abstract obstruction PASS\n";
}
