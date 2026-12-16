#include "golden_joint_profile_agent93.hpp"
#include <iostream>
#include <random>
#include <numeric>
#include <functional>
using namespace std;using namespace joint93;
void check_boxes(){mt19937 g(103);long long tests=0;for(int z=0;z<1500;z++){
 int n=1+g()%6,m=1+g()%7;vector<int>l(n),u(n),d(n);DegreeBox b;int hi=0;
 for(int i=0;i<n;i++){l[i]=g()%(m+1);u[i]=l[i]+g()%(m-l[i]+1);hi+=u[i];b.add(l[i],u[i]);}
 vector<array<int,12>> F(hi+1),T(hi+1);for(auto& x:F)x.fill(INT_MAX);for(auto& x:T)x.fill(INT_MAX);
 function<void(int,int)> rec=[&](int i,int s){if(i<n){for(int k=l[i];k<=u[i];k++){d[i]=k;rec(i+1,s+k);}return;}for(int k=1;k<=m;k++){int f=0,t=0;for(int x:d){f+=C(x,k);t+=x>=k;}F[s][k]=min(F[s][k],f);T[s][k]=min(T[s][k],t);}};rec(0,0);
 for(int s=hi-1;s>=0;s--)for(int k=1;k<=m;k++){F[s][k]=min(F[s][k],F[s+1][k]);T[s][k]=min(T[s][k],T[s+1][k]);}
 for(int s=0;s<=hi;s++){array<int,12>f,t;assert(b.bounds(s,f,t));for(int k=1;k<=m;k++){assert(f[k]==F[s][k]&&t[k]==T[s][k]);tests++;}}array<int,12>f,t;assert(!b.bounds(hi+1,f,t));
 }cout<<"exact degree-box moment comparisons "<<tests<<"\n";}
int main(){check_boxes();mt19937 rng(456);int count=0,strict=0;for(int test=0;test<10000&&count<1000;test++){
 int r=10+test%2;array<unsigned,7>M{},A{};for(int i=0;i<7;i++){M[i]=1<<i;for(int j=0;j<r;j++)if((rng()%100)<(test%3==0?25:50))M[i]|=1<<j;}
 // Reorder active vertices of an actual matrix before choosing a superset.
 array<unsigned,11>reach{};for(int i=0;i<r;i++)reach[i]=i<7?M[i]:1<<i;for(int k=0;k<r;k++)for(int i=0;i<r;i++)if(reach[i]>>k&1)reach[i]|=reach[k];
 vector<int> order;for(int i=0;i<7;i++)if(!(reach[i]&(((1u<<r)-1)^127u)))order.push_back(i);int a=order.size();for(int i=0;i<7;i++)if(reach[i]&(((1u<<r)-1)^127u))order.push_back(i);for(int i=7;i<r;i++)order.push_back(i);array<unsigned,7>N{},expect{};for(int i=0;i<7;i++)for(int j=0;j<r;j++)if(M[order[i]]>>order[j]&1)N[i]|=1<<j;M=N;
 for(int i=0;i<7;i++)for(int j=0;j<r;j++)if(reach[order[i]]>>order[j]&1){if(i<a)expect[i]|=1<<j;}
 vector<unsigned> sw;for(unsigned S=0;S<128;S++){bool good=true;for(int i=0;i<7;i++)if((S>>i&1)&&(M[i]&~S))good=false;if(good)sw.push_back(S);}
 int m=0,h=0,nc=0;array<unsigned,11>At{};for(int i=0;i<7;i++){m+=pc(M[i]);h+=pc(M[i])<=r-6;for(int j=0;j<r;j++)if(M[i]>>j&1)At[j]|=1<<i;}for(int j=0;j<r;j++)nc+=pc(At[j])<=3;if(h==0||nc==0)continue;h=min(h,1+test%2);
 // Choose the actual component containing row zero. A cannot add across it.
 array<unsigned,11>und{};for(int i=0;i<r;i++)und[i]=1<<i;for(int i=0;i<7;i++)for(int j=0;j<r;j++)if(M[i]>>j&1){und[i]|=1<<j;und[j]|=1<<i;}for(int k=0;k<r;k++)for(int i=0;i<r;i++)if(und[i]>>k&1)und[i]|=und[k];unsigned Ck=und[0],Cq=Ck&127;if(!Cq)continue;
 for(int i=0;i<7;i++){A[i]=M[i];for(int j=0;j<r;j++)if(bool(Cq>>i&1)==bool(Ck>>j&1)&&(i>=a||(expect[i]>>j&1))&&rng()%100<55)A[i]|=1<<j;}
 int mc=0;for(int i=0;i<7;i++)if(Cq>>i&1)mc+=pc(M[i]);int floor=m-rng()%5,ceil=m+rng()%5;
 int w=1+test%3;Solver solver(r,w,h,a,Cq,Ck,max(0,mc-3),max(0,m-mc-3),floor,ceil,A,expect,sw,{});
 B witness=0;for(int i=0;i<7;i++)for(int j=0;j<r;j++)if(M[i]>>j&1)witness|=solver.bit(i,j);if(!solver.valid(witness))continue;
 auto p=conditioned_profiles(solver,floor,ceil);assert(p.feasible);vector<int>actual;for(int s=1;s<=7;s++)for(int k=1;k<=r-s;k++){int t=0,f=0;for(unsigned S=1;S<128;S++)if(pc(S)==s){unsigned U=0;for(unsigned z=S;z;z&=z-1)U|=M[__builtin_ctz(z)];int d=r-pc(U);t+=d>=k;f+=C(d,k);}actual.push_back(t);actual.push_back(f);}assert(actual.size()==p.lo.size());for(int i=0;i<(int)actual.size();i++){if(p.lo[i]>actual[i]||actual[i]>p.hi[i]){cerr<<"BAD "<<test<<" "<<i<<" "<<p.lo[i]<<" "<<actual[i]<<" "<<p.hi[i]<<"\n";return 1;}strict+=p.lo[i]==actual[i];}count++;
 }cout<<"validated "<<count<<" exact known matrices, tight lower fields "<<strict<<"\n";assert(count==1000);}
