#include "golden_exterior_pattern_agent93.hpp"
#include <iostream>
#include <random>
#include <numeric>
using namespace std;using namespace joint93;
int main(){mt19937 rng(593);int count=0,checked=0,strict=0,statesChecked=0,lost=0;long long calls=0,nodes=0,fallback=0;for(int trial=0;trial<10000&&count<100;trial++){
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
 B witness=0;for(int i=0;i<7;i++)for(int j=0;j<r;j++)if(M[i]>>j&1)witness|=solver.bit(i,j);assert(solver.valid(witness));auto x=mark_caps(solver,floor,t,dem);auto independent=pattern_caps(solver,floor,t,dem,false);auto pat=exterior_pattern_caps(solver,floor,t,dem,true);
 assert(independent.switches.size()==pat.switches.size());array<B,3> fam{};
 for(int j=0;j<(int)pat.switches.size();j++){assert(pat.switches[j].S==independent.switches[j].S&&pat.switches[j].d==independent.switches[j].d);for(int k=0;k<pat.switches[j].d;k++)fam[k]|=B(1)<<j;}
 for(int z=0;z<STATECOUNT;z++){for(int k=0;k<3;k++){int ic=-1,jc=-1;for(B m:independent.masks[z])ic=max(ic,bc(m&fam[k]));for(B m:pat.masks[z])jc=max(jc,bc(m&fam[k]));assert(ic==x.caps[z][k]&&jc<=ic);strict+=jc<ic;statesChecked++;if(k==0&&ic>=0&&jc<0)lost++;}}
 for(int z=0;z<STATECOUNT;z++)for(B m:pat.masks[z]){bool represented=false;for(B n:independent.masks[z])if((m&n)==m)represented=true;assert(represented);}
 auto match=[&](unsigned Q,unsigned K){array<int,11> mate;mate.fill(-1);int n=0;for(int i=0;i<7;i++)if(Q>>i&1){unsigned seen=0;auto aug=[&](auto&&self,int x)->bool{for(int j=0;j<r;j++)if((M[x]&K)>>j&1&&!(seen>>j&1)){seen|=1u<<j;if(mate[j]<0||self(self,mate[j])){mate[j]=x;return true;}}return false;};n+=aug(aug,i);}return n;};
 calls+=pat.extraCalls;nodes+=pat.jointNodes;fallback+=pat.fallback;
 for(int rep=0;rep<1000;rep++){
  unsigned K=rng()%(1<<r),Q=rng()%128;int a=1+rng()%t,u=pc(K),v=pc(Q),p=pc(K&Q);if(v>7-a||u+v-match(Q,K)>r-a)continue;bool good=true;for(unsigned S:sw){unsigned X=Q&~S,Y=K&S;if(pc(K&~S)+pc(Q&S)>r-a||pc(X)+pc(Y)-match(X,Y)>7-a)good=false;}if(!good)continue;
  B actual=0;for(int j=0;j<(int)pat.switches.size();j++){auto [S,d]=pat.switches[j];if(a<d)continue;unsigned bad=(S&~K)|((127^S)&~Q);bool can=false;for(unsigned C=0;C<128;C++)if(pc(C)==a&&(C&bad)==bad){bool ok=true;for(int i=0;i<7;i++)if(!((S|C)>>i&1)&&(M[i]&S&~C))ok=false;if(ok)can=true;}if(can)actual|=B(1)<<j;}
  bool represented=false;for(B m:pat.masks[state_index(a,u,v,p)])if((m&actual)==actual)represented=true;assert(represented);checked++;
 }count++;
 }cout<<"known cross matrices "<<count<<", pattern containment comparisons "<<checked<<", state-threshold comparisons "<<statesChecked<<", strict "<<strict<<", lost states "<<lost<<", extra oracle calls "<<calls<<", union nodes "<<nodes<<", fallback "<<fallback<<"\n";assert(count==100);}
