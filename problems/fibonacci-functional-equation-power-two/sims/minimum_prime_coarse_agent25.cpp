#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <vector>
using namespace std;
using U=uint32_t; using V=vector<int>;
struct Pat{array<int,30> c; U sup=0,par=0; int a;};
vector<Pat>P;
uint64_t total[31]={},badcap[31]={},badpar[31]={},badmod[31]={},badint[31]={},passed[31]={};
int maxh=22;
int pc(U x){return __builtin_popcount(x);}
int first(U x){return __builtin_ctz(x);}
int mod(int x,int q){x%=q;return x<0?x+q:x;}
int inv(int x,int q){for(int y=1;y<q;++y)if(x*y%q==1)return y;abort();}
bool spanmod(U S,const V& ids,int q){
 array<array<int,30>,30>A{};bool has[30]={};
 for(int id:ids){auto c=P[id].c;
  for(U x=S;x;x&=x-1){int i=first(x);int a=mod(c[i],q);if(!a)continue;
   if(has[i]){for(U y=x;y;y&=y-1){int j=first(y);c[j]=mod(c[j]-a*A[i][j],q);}}
   else{int k=inv(a,q);for(U y=x;y;y&=y-1){int j=first(y);A[i][j]=mod(c[j]*k,q);}has[i]=true;break;}
  }
 }
 array<int,30> t{};for(U x=S;x;x&=x-1)t[first(x)]=25%q;
 for(U x=S;x;x&=x-1){int i=first(x),a=t[i];if(!a)continue;if(!has[i])return false;
  for(U y=x;y;y&=y-1){int j=first(y);t[j]=mod(t[j]-a*A[i][j],q);}}
 return true;
}
// integer bounded feasibility using exact interval propagation and branching on
// a variable of smallest range and most constrained row.
bool feasible(U S,const V&ids,V lo,V hi){
 bool changed=true;
 while(changed){changed=false;
  for(U x=S;x;x&=x-1){int b=first(x),minsum=0,maxsum=0;
   for(int i=0;i<(int)ids.size();++i){int c=P[ids[i]].c[b];minsum+=c*lo[i];maxsum+=c*hi[i];}
   if(minsum>25||maxsum<25)return false;
   for(int i=0;i<(int)ids.size();++i){int c=P[ids[i]].c[b];if(!c||hi[i]==lo[i])continue;
    int nlo=max(lo[i],hi[i]-(maxsum-25)/c),nhi=min(hi[i],lo[i]+(25-minsum)/c);
    if(nlo>nhi)return false;
    if(nlo>lo[i]||nhi<hi[i]){lo[i]=nlo;hi[i]=nhi;changed=true;}
   }
  }
 }
 int k=-1;for(int i=0;i<(int)ids.size();++i)if(hi[i]>lo[i]&&(k<0||hi[i]-lo[i]<hi[k]-lo[k]))k=i;
 if(k<0)return true;
 int low=lo[k],high=hi[k];for(int v=low;v<=high;++v){lo[k]=hi[k]=v;if(feasible(S,ids,lo,hi))return true;}return false;
}
void test(U S,const V&ids){
 int h=pc(S);if(h>maxh||h<14)return;++total[h];
 array<int,30> cap{};int alpha=0;for(int id:ids){alpha+=P[id].a;for(U x=P[id].sup;x;x&=x-1){int b=first(x);cap[b]+=P[id].a*P[id].c[b];}}
 if(alpha<h){++badcap[h];return;}for(U x=S;x;x&=x-1)if(cap[first(x)]<25){++badcap[h];return;}
 U A[30]={};for(int id:ids){U v=P[id].par;while(v){int i=first(v);if(A[i])v^=A[i];else{A[i]=v;break;}}}
 U t=S;while(t){int i=first(t);if(!A[i]){++badpar[h];return;}t^=A[i];}
 for(int q:{3,7,11,13,17,19})if(!spanmod(S,ids,q)){++badmod[h];return;}
 // Only exact bounded integer feasibility decides the final possible cases.
 V lo(ids.size()),hi;for(int id:ids)hi.push_back(P[id].a);
 if(!feasible(S,ids,lo,hi)){++badint[h];return;}
 ++passed[h];if(passed[h]<=3)cout<<"feasible coarse system h="<<h<<" mask="<<S<<" types="<<ids.size()<<endl;
}
void dfs(U S,const V&ids,int start){
 test(S,ids);
 for(U x=S&(~U(0)<<start);x;x&=x-1){int b=first(x);V sub;U s=0;for(int id:ids)if(!(P[id].sup&(1u<<b))){sub.push_back(id);s|=P[id].sup;}
  if(!s||((S^s)&((1u<<b)-1)))continue; // canonical first newly absent block
  dfs(s,sub,b+1);
 }
}
int main(int argc,char**argv){if(argc>1)maxh=atoi(argv[1]);ifstream in("patterns3001.txt");int n,m;in>>n>>m;assert(m==30);P.resize(n);for(auto&p:P){in>>p.a;int sum=0;for(int i=0;i<30;++i){in>>p.c[i];sum+=p.c[i];if(p.c[i])p.sup|=1u<<i;if(p.c[i]&1)p.par|=1u<<i;}assert(sum==25);}assert(in);
 // Any proper occupied-block set can be rotated so block 0 is absent.
 U s=0;V ids;for(int i=0;i<n;++i)if(!(P[i].sup&1)){ids.push_back(i);s|=P[i].sup;}
 dfs(s,ids,1);
 for(int h=14;h<=maxh;++h)cout<<"h="<<h<<" closed="<<total[h]<<" capacity="<<badcap[h]<<" parity="<<badpar[h]<<" mod="<<badmod[h]<<" integer="<<badint[h]<<" pass="<<passed[h]<<endl;
}
