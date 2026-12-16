#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
int main(){constexpr int A=35405657,H=548,N=A+H,INF=65535;const int p[]={511,19682,262143,1953124,10077695};vector<uint16_t>d(N+1,INF);d[0]=0;int maxlen=0,count=0,arg=-1,F=-1,G=0,diag=0;for(int s=1;s<=N;++s){int v=INF;for(int c:p)if(c<=s&&d[s-c]<INF-1)v=min(v,1+d[s-c]);d[s]=v;if(v==INF){F=s;++G;}else if(v>maxlen){maxlen=v;count=1;arg=s;}else if(v==maxlen){++count;}}
for(int h=0;h<=H;++h){assert(d[A+h]<INF);diag=max(diag,h+d[A+h]);}assert(F==6464397&&G==3438463&&maxlen==717&&count==1&&arg==8175818&&diag==716);cout<<"PASS F="<<F<<" G="<<G<<" max="<<maxlen<<" count="<<count<<" arg="<<arg<<" diagonal="<<diag<<"\n";}
