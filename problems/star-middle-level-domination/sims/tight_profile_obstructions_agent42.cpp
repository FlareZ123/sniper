#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
using namespace std;
using Mask=__uint128_t;
Mask bit(int i){return Mask(1)<<i;}
int pop(Mask m){return __builtin_popcountll(uint64_t(m))+__builtin_popcountll(uint64_t(m>>64));}
int first(Mask m){assert(m);return uint64_t(m)?__builtin_ctzll(uint64_t(m)):64+__builtin_ctzll(uint64_t(m>>64));}
vector<int> V,T;
Mask N[126],J[126],all,forced[2],pool[2],roots[2],F[84];
int rootDegree[2][126],doubleCount[2],budget[2],target[2]={24,24},edgeCount=4;
struct Edge{int a,b;}; vector<Edge> edges;
uint64_t nodes[6]{},size_fail[6]{},coverage_fail[6]{},leaves=0,rejected=0,steps=0,rootcases=0,badroot=0;
Mask cover(Mask s){Mask r=0;while(s){int v=first(s);s&=s-1;r|=N[v];}return r;}
Mask johnson(Mask s){Mask r=0;while(s){int v=first(s);s&=s-1;r|=J[v];}return r;}
#include "profile_csp_agent42.hpp"
void solveProfile(const int *p,const int *q,int l0,int l1,vector<pair<int,int>> fixed[2],Mask forbid[2]){
 DomainState x;
 for(int i=0;i<2;i++){
  const int *c=i?q:p;assert(accumulate(c,c+K,0)==126);Dom dom=0;for(int k=0;k<K;k++){countTarget[i][k]=c[k];if(c[k])dom|=1<<k;}slackTarget[i]=i?l1:l0;
  for(int v=0;v<126;v++)x.d[i][v]=dom&((forbid[i]&bit(v))?UNSEL:Dom(2047));
  for(auto [v,k]:fixed[i])x.d[i][v]&=1<<k;
 }
 bool ok=searchCSP(x);cout<<"result="<<ok<<" nodes="<<cspnodes<<" sweeps="<<cspsweeps<<" leaves="<<cspleaves<<endl;if(ok)exit(1);
}
int main(int argc,char**argv){
 int idx[512]{};for(int x=0;x<512;x++){int n=__builtin_popcount(unsigned(x));if(n==4){idx[x]=V.size();V.push_back(x);}if(n==3)T.push_back(x);}
 assert(V.size()==126&&T.size()==84);all=bit(126)-1;
 for(int i=0;i<126;i++)for(int j=0;j<126;j++){
  if(!(V[i]&V[j]))N[i]|=bit(j);
  if(__builtin_popcount(unsigned(V[i]&V[j]))>=3)J[i]|=bit(j);
 }
 for(int t=0;t<84;t++)for(int v=0;v<126;v++)if((V[v]&T[t])==T[t])F[t]|=bit(v);
 initCSP();int mode=argc>1?atoi(argv[1]):0;assert(0<=mode&&mode<=6);
 vector<pair<int,int>> fix[2];Mask forbid[2]{};
 if(mode==0){
  int p[K]={92,8,0,2,0,20,4,0,0,0,0};
  int u=idx[15],v=idx[240];map<array<int,6>,pair<int,int>> reps;
  for(int a=0;a<126;a++)if(a!=u)for(int b=0;b<126;b++)if(b!=v&&(N[a]&bit(b))){array<int,6> sig{__builtin_popcount(unsigned(V[a]&15)),__builtin_popcount(unsigned(V[a]&240)),V[a]>>8,__builtin_popcount(unsigned(V[b]&15)),__builtin_popcount(unsigned(V[b]&240)),V[b]>>8};reps.emplace(sig,make_pair(a,b));}
  for(auto [sig,z]:reps){int a=z.first,b=z.second;fix[0].clear();fix[1].clear();fix[0]={{u,3},{a,3}};fix[1]={{v,3},{b,3}};
   forced[0]=(N[v]&~bit(u))|(N[b]&~bit(a));forced[1]=(N[u]&~bit(v))|(N[a]&~bit(b));
   for(int i=0;i<2;i++){forbid[i]=johnson(forced[i])&~forced[i];Mask q=forced[i];while(q){int w=first(q);q&=q-1;fix[i].push_back({w,5});}}
   cout<<"second roots="<<V[a]<<","<<V[b]<<endl;solveProfile(p,p,0,0,fix,forbid);
  }
 }else if(mode==1){
  int p[K]={91,10,0,0,1,20,4,0,0,0,0};
  for(int r=1;r<=4;r++){int u=idx[15],b=(1<<r)-1;for(int j=0;j<4-r;j++)b|=1<<(4+j);int v=idx[b];fix[0]={{u,4}};fix[1]={{v,4}};
   forced[0]=N[v];forced[1]=N[u];
   for(int i=0;i<2;i++){forbid[i]=johnson(forced[i])&~forced[i];Mask q=forced[i];while(q){int w=first(q);q&=q-1;fix[i].push_back({w,5});}}
   cout<<"root intersection="<<r<<endl;solveProfile(p,p,0,0,fix,forbid);
  }
 }else if(mode==2){
  int p[K]={90,11,0,1,0,20,4,0,0,0,0};
  int u=idx[15],v=idx[240];fix[0].push_back({u,3});fix[1].push_back({v,3});
  forced[0]=N[v]&~bit(u);forced[1]=N[u]&~bit(v);
  for(int i=0;i<2;i++){forbid[i]=johnson(forced[i])&~forced[i];Mask a=forced[i];while(a){int v=first(a);a&=a-1;fix[i].push_back({v,5});}}
  solveProfile(p,p,2,2,fix,forbid);
 }else if(mode==3){
  int p[K]={88,14,0,0,0,20,4,0,0,0,0};
  fix[0].push_back({idx[15],6});fix[1].push_back({idx[240],6});solveProfile(p,p,4,4,fix,forbid);
 }else if(mode==4){
  int p[K]={84,19,0,0,0,22,0,0,1,0,0},q[K]={90,11,0,0,0,22,3,0,0,0,0};
  // selected degree3 A with 3 selected B neighbors, normalize their 3 of 5 possible positions
  int u=idx[15];fix[0].push_back({u,8});Mask a=N[u];for(int i=0;i<3;i++){int v=first(a);a&=a-1;fix[1].push_back({v,6});}forbid[1]=a;
  solveProfile(p,q,10,0,fix,forbid);
 }else if(mode==5){
  int p[K]={89,12,0,1,1,20,3,0,0,0,0},q[K]={92,8,0,1,0,22,3,0,0,0,0};
  // p: 126-23-12-1-1=89, q:126-25-8-1=92
  int u=idx[15],v=idx[240];map<array<int,3>,int> reps;
  for(int z=0;z<126;z++)if(z!=u&&(V[z]&240))reps.emplace(array<int,3>{__builtin_popcount(unsigned(V[z]&15)),__builtin_popcount(unsigned(V[z]&240)),V[z]>>8},z);
  for(auto [sig,z]:reps){fix[0].clear();fix[1].clear();forbid[0]=forbid[1]=0;
   fix[0].push_back({u,3});fix[1].push_back({v,3});fix[0].push_back({z,4});
   forced[0]=N[v]&~bit(u);forced[1]=(N[u]&~bit(v))|N[z];
   for(int i=0;i<2;i++){if(i==0)forbid[i]=johnson(forced[i])&~forced[i];Mask a=forced[i];while(a){int v=first(a);a&=a-1;fix[i].push_back({v,5});}}
   cout<<"h5 root="<<V[z]<<endl;solveProfile(p,q,0,4,fix,forbid);
  }
 }else if(mode==6){
  int p[K]={86,16,0,1,0,20,3,0,0,0,0},q[K]={90,11,0,0,0,22,3,0,0,0,0};
  // p:126-23-16-1=86. Half block, B unselected neighbor U fixed.
  int u=idx[15],v=idx[240];fix[0].push_back({u,3});forbid[1]=bit(v);Mask a=N[u]&~bit(v);
  while(a){int w=first(a);a&=a-1;fix[1].push_back({w,5});}
  solveProfile(p,q,10,0,fix,forbid);
 }
}
