#include "golden_joint_mark_recovery_agent93.hpp"
#include <iostream>
#include <random>
#include <numeric>
using namespace std;using namespace joint93;
int main(){mt19937 rng(593);int count=0,checked=0,strict=0,improved=0;for(int trial=0;trial<10000&&count<100;trial++){
 int r=10+trial%2,t=15-r;array<unsigned,7>M{},A{};for(int i=0;i<7;i++){M[i]=1<<i;for(int j=0;j<r;j++)if(rng()%100<((trial%3==0)?25:50))M[i]|=1<<j;}
 array<unsigned,11>reach{};for(int i=0;i<r;i++)reach[i]=i<7?M[i]:1<<i;for(int k=0;k<r;k++)for(int i=0;i<r;i++)if(reach[i]>>k&1)reach[i]|=reach[k];unsigned W=((1u<<r)-1)^127u;
 vector<int> order;for(int i=0;i<7;i++)if(!(reach[i]&W))order.push_back(i);int active=order.size();for(int i=0;i<7;i++)if(reach[i]&W)order.push_back(i);for(int i=7;i<r;i++)order.push_back(i);array<unsigned,7>N{},expect{};for(int i=0;i<7;i++)for(int j=0;j<r;j++)if(M[order[i]]>>order[j]&1)N[i]|=1<<j;M=N;
 for(int i=0;i<active;i++)for(int j=0;j<r;j++)if(reach[order[i]]>>order[j]&1)expect[i]|=1<<j;
 vector<unsigned> sw;vector<DemandSwitch> dem;int maxd=0;for(unsigned S=0;S<128;S++){bool good=true;for(int i=0;i<7;i++)if((S>>i&1)&&(M[i]&~S))good=false;if(!good)continue;sw.push_back(S);
  int d=4;for(unsigned C=0;C<128;C++){bool good=true;for(int i=0;i<7;i++)if(!((S|C)>>i&1)&&(M[i]&S&~C))good=false;if(good)d=min(d,pc(C));}maxd=max(maxd,d);dem.push_back({S,d});}
 int m=0,h=0,nc=0;array<unsigned,11>At{};for(int i=0;i<7;i++){m+=pc(M[i]);h+=pc(M[i])<=r-6;for(int j=0;j<r;j++)if(M[i]>>j&1)At[j]|=1<<i;}for(int j=0;j<r;j++)nc+=pc(At[j])<=3;if(h==0||nc==0||maxd==0)continue;h=min(h,1+trial%2);
 array<unsigned,11>und{};for(int i=0;i<r;i++)und[i]=1<<i;for(int i=0;i<7;i++)for(int j=0;j<r;j++)if(M[i]>>j&1){und[i]|=1<<j;und[j]|=1<<i;}for(int k=0;k<r;k++)for(int i=0;i<r;i++)if(und[i]>>k&1)und[i]|=und[k];unsigned Ck=und[0],Cq=Ck&127;
 for(int i=0;i<7;i++){A[i]=M[i];for(int j=0;j<r;j++)if(bool(Cq>>i&1)==bool(Ck>>j&1)&&(i>=active||(expect[i]>>j&1))&&rng()%100<50)A[i]|=1<<j;}
 int mc=0;for(int i=0;i<7;i++)if(Cq>>i&1)mc+=pc(M[i]);int floor=m-rng()%4;
 Solver solver(r,maxd,h,active,Cq,Ck,max(0,mc-3),max(0,m-mc-3),floor,m+2,A,expect,sw,{});
 B witness=0;for(int i=0;i<7;i++)for(int j=0;j<r;j++)if(M[i]>>j&1)witness|=solver.bit(i,j);assert(solver.valid(witness));auto old=mark_caps(solver,floor,t,dem);auto x=joint_mark_caps(solver,floor,t,dem);assert(old.demand==x.demand);for(int i=0;i<STATECOUNT;i++)for(int j=0;j<3;j++){assert(x.caps[i][j]<=old.caps[i][j]);assert((x.caps[i][j]<0)==(old.caps[i][j]<0));improved+=x.caps[i][j]<old.caps[i][j];}
 for(int rep=0;rep<1000;rep++){
  unsigned K=rng()%(1<<r),Q=rng()%128;int a=1+rng()%t,u=pc(K),v=pc(Q),p=pc(K&Q);if(v>7-a)continue;bool good=true;for(unsigned S:sw)if(pc(K&~S)+pc(Q&S)>r-a)good=false;if(!good)continue;
  array<int,3> cap{};for(auto [S,d]:dem){if(!d||a<d)continue;unsigned bad=(S&~K)|((127^S)&~Q);bool can=false;for(unsigned C=0;C<128;C++)if(pc(C)==a&&(C&bad)==bad){bool good=true;for(int i=0;i<7;i++)if(!((S|C)>>i&1)&&(M[i]&S&~C))good=false;if(good)can=true;}if(can)for(int j=0;j<d;j++)cap[j]++;}
  auto upper=x.caps[state_index(a,u,v,p)];for(int j=0;j<3;j++){assert(upper[j]>=cap[j]);strict+=upper[j]>cap[j];checked++;}
 }count++;
 }cout<<"known cross matrices "<<count<<", mark state and capacity comparisons "<<checked<<", strict "<<strict<<", improved state thresholds "<<improved<<"\n";assert(count==100);}
