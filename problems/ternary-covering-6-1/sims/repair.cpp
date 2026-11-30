#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <random>
#include <vector>
using namespace std;
constexpr int N=729, MAXK=73;
int p[6]={1,3,9,27,81,243};
array<array<int,13>,N> nb;
array<int,N> cnt{},cxor{},weight{},pos{},tabu{};
array<int,MAXK> sel{},loss{},comp{};
int main(int argc,char**argv){int K=argc>1?atoi(argv[1]):72;unsigned seed=argc>2?stoul(argv[2]):49;int steps=argc>3?stoi(argv[3]):100000;mt19937 rng(seed);assert(K==72||K==73);
 for(int x=0;x<N;x++){int t=0;nb[x][t++]=x;for(int j=0;j<6;j++){int d=x/p[j]%3;for(int e=0;e<3;e++)if(e!=d)nb[x][t++]=x+(e-d)*p[j];}assert(t==13);}
 int reps[24]={212,182,78,99,79,204,65,27,140,49,211,118,3,94,217,159,50,160,101,169,116,180,17,228};
 vector<int> init;for(int r:reps)for(int a=0;a<3;a++){int x=a;for(int j=1;j<6;j++)x+=((r/p[j-1]%3+(j<5?a:0))%3)*p[j];init.push_back(x);}assert(init.size()==72);
 auto setcode=[&](const vector<int>&code){cnt.fill(0);cxor.fill(0);pos.fill(-1);tabu.fill(0);weight.fill(1);for(int i=0;i<K;i++){int a=code[i];assert(pos[a]==-1);sel[i]=a;pos[a]=i;for(int y:nb[a]){cnt[y]++;cxor[y]^=a;}}};
 if(K==73){int a;do{a=rng()%N;}while(find(init.begin(),init.end(),a)!=init.end());init.push_back(a);}setcode(init);
 int best=N,lastbest=0;vector<int> bestcode;int unc[N];
 for(int it=0;it<steps;it++){
 int u=0;loss.fill(0);for(int x=0;x<N;x++){if(cnt[x]==0)unc[u++]=x;else if(cnt[x]==1)loss[pos[cxor[x]]]+=weight[x];}
 if(u<best){best=u;lastbest=it;bestcode.assign(sel.begin(),sel.begin()+K);cout<<"iter="<<it<<" uncovered="<<u<<" code=";for(int a:bestcode)cout<<a<<",";cout<<endl;if(!u)return 0;}
 if(it-lastbest>=30000 && it%30000==0){auto perturb=bestcode;int n=3+rng()%7;for(int i=0;i<n;i++){int a;do{a=rng()%N;}while(find(perturb.begin(),perturb.end(),a)!=perturb.end());perturb[rng()%K]=a;}setcode(perturb);lastbest=it;continue;}
 int target=unc[rng()%u],ba=-1,br=-1,bs=-1000000,ties=0;
 for(int a:nb[target])if(pos[a]<0){int gain=0;comp.fill(0);for(int y:nb[a]){if(cnt[y]==0)gain+=weight[y];else if(cnt[y]==1)comp[pos[cxor[y]]]+=weight[y];}for(int j=0;j<K;j++){int score=gain-loss[j]+comp[j];if(tabu[a]>it&&score<=0)continue;if(score>bs){bs=score;ba=a;br=j;ties=1;}else if(score==bs&&rng()%++ties==0){ba=a;br=j;}}}
 if(ba<0){for(int i=0;i<u;i++)weight[unc[i]]++;continue;}
 if(bs<=0){for(int i=0;i<u;i++)weight[unc[i]]++;if(it%1000==0)for(int &w:weight)w=1+(w-1)*9/10;}
 int r=sel[br];pos[r]=-1;pos[ba]=br;sel[br]=ba;for(int y:nb[r]){cnt[y]--;cxor[y]^=r;}for(int y:nb[ba]){cnt[y]++;cxor[y]^=ba;}tabu[r]=it+3+rng()%10;
 }cout<<"FINAL K="<<K<<" seed="<<seed<<" steps="<<steps<<" best="<<best<<endl;
}
