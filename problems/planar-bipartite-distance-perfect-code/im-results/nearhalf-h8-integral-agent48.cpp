// g++ -O3 -std=c++17 nearhalf-h8-integral-agent48.cpp -o check && ./check
// Exact quadratic separation certificate for integral folded layers, h=8.
#include <array>
#include <vector>
#include <iostream>
#include <cassert>
#include <algorithm>
#include <cstdint>
using namespace std;
constexpr int H=8,K=18,D=16;
using Aff=array<long long,H+1>;using V=array<int,H>;
array<Aff,K+1>B,F;vector<Aff>ineq;V cur{};
long long nlabels=0,nodes=0,good=0,bad=0,maxbad=-1000000000;
const array<int,H> c={-14,-8,1,2,-3,-4,-1,2};
// Ordered lexicographically by (i,j) with 0<=i<j<=8.
const array<int,36> weight={100,-97,-100,-100,32,-96,-37,-80,100,-42,100,0,76,0,31,100,-3,82,-6,59,7,100,31,83,39,71,59,-11,50,14,11,-9,17,29,0,0};
array<array<int,H+1>,H+1>Q{};
long long cap(int j){return j==0?1:3LL<<(j-1);}
// Action of A on affine forms in t0,...,t7,1. t8=D-sum c_j t_j.
Aff apply(Aff a){Aff b{};b[H]=3*a[H];for(int j=0;j<H;++j){if(j==0)b[1]+=a[j];else{b[j-1]+=(j==1?3:2)*a[j];if(j+1<H)b[j+1]+=a[j];else{b[H]+=D*a[j];for(int k=0;k<H;++k)b[k]-=c[k]*a[j];}}}return b;}
void prep(){
 B[0][0]=1;B[1][1]=1;for(int j=2;j<=K;++j){B[j]=apply(B[j-1]);for(int i=0;i<=H;++i)B[j][i]-=(j==2?3:2)*B[j-2][i];}
 // F[j] here is the scaled folded polynomial 2^floor(j/2) F_j.
 F[0][0]=1;F[1][1]=1;for(int j=2;j<=H;++j){F[j]=apply(F[j-1]);int b=j==2?3:(j%2?2:1),mul=j%2?2:1;for(int i=0;i<=H;++i)F[j][i]-=b*mul*F[j-2][i];}
 for(int j=H;j<=K;++j){auto a=B[j],b=a;for(auto& x:b)x=-x;b[H]+=cap(j);ineq.push_back(a);ineq.push_back(b);}
 Q[0][1]=3;for(int i=1;i<=H;++i){int d=i%2?1:2;Q[i][i-1]=d;Q[i][min(i+1,H)]=3-d;}
 for(int j=0;j<H;++j){assert(F[j][j]==1);for(int i=j+1;i<H;++i)assert(F[j][i]==0);}
}
long long eval(Aff a){long long v=a[H];for(int i=0;i<H;++i)v+=a[i]*cur[i];return v;}
// Exact interval upper bound for each nonnegative affine count inequality.
bool allowed(int j){for(auto a:ineq){long long v=a[H];for(int i=0;i<j;++i)v+=a[i]*cur[i];for(int i=j;i<H;++i)if(a[i]>0)v+=a[i]*cap(i);if(v<0)return false;}return true;}
void verify(){
 array<long long,H+1>y{},t{};long long sum=0;
 for(int i=0;i<H;++i){long long v=eval(F[i]),den=1LL<<(i/2);if(v%den)return;y[i]=v/den;sum+=y[i];}
 y[H]=1-sum;assert(eval(F[H])==y[H]*16LL);
 bool pure=true;for(int i=0;i<=H;++i){if(y[i]!=0&&y[i]!=1)pure=false;for(int j=0;j<=H;++j)t[j]+=y[i]*Q[i][j];}
 int k=0;long long p=0;for(int i=0;i<=H;++i)for(int j=i+1;j<=H;++j)p+=weight[k++]*(y[i]*t[j]-y[j]*t[i]-y[i]*Q[i][j]+y[j]*Q[j][i]);
 if(pure){assert(p==0);++good;}else{assert(p<0);maxbad=max(maxbad,p);++bad;}++nlabels;
}
void gen(int j){
 ++nodes;if(j==H){verify();return;}
 int a=0,step=1;if(j%2==0&&j>=2){auto z=eval(F[j])-F[j][j]*cur[j];step=1<<(j/2);a=((-z)%step+step)%step;}
 for(int k=a;k<=cap(j);k+=step){cur[j]=k;if(j>=5&&!allowed(j+1))continue;gen(j+1);}
}
int main(){prep();gen(0);assert(good==9&&nlabels==1083752&&bad==1083743&&maxbad==-3);cout<<"PASS nodes="<<nodes<<" labels="<<nlabels<<" pure="<<good<<" other="<<bad<<" max-other-score="<<maxbad<<'\n';}
