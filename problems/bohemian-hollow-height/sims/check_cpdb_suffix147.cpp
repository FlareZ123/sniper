#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <cstdlib>
using namespace std;
constexpr int M=8;
using V=array<int,M+1>;
array<V,M+1> q{};
long long numcases=0;
int maxD=0,maxC=0;
long long worst=0;
int worstD=0,worstC=0;
int norm(V const &x){int v=0;for(int d=0;d<=M;d++){int t=0;for(int k=0;k+d<=M;k++)t+=x[k]*x[k+d];v+=(d?2:1)*abs(t);}return v;}
int ceilroot(int n){int a=0,b=2000;while(a<b){int r=(a+b)/2;if(r*r>=n)b=r;else a=r+1;}assert(a*a>=n);return a;}
void eval(){
 V s{},x{},y{};
 int D=0,C=0;
 for(int mask=0;mask<(1<<(M-1));mask++){
  if(mask){int i=__builtin_ctz((unsigned)mask);int sign=((mask^(mask>>1))&(1<<i))?1:-1;for(int k=0;k<M+1;k++)s[k]+=sign*q[i][k];}
  for(int k=0;k<M+1;k++){x[k]=(k?q[M-1][k-1]:0)-2*s[k];y[k]=s[k]+q[M-1][k];}
  D=max(D,norm(x));C=max(C,4*max(norm(s),norm(y)));
 }
 D=ceilroot(D);C=ceilroot(C);
 numcases++;maxD=max(maxD,D);maxC=max(maxC,C);
 // Exact bound on 121*D+100*C; see proof for R=2209/1000.
 long long val=121LL*D+100LL*C;
 if(val>worst){worst=val;worstD=D;worstC=C;}
}
void gen(int t){
 if(t==M){eval();return;}
 V s{};
 for(int mask=0;mask<(1<<(t-1));mask++){
  if(mask){int i=__builtin_ctz((unsigned)mask);int sign=((mask^(mask>>1))&(1<<i))?1:-1;for(int k=0;k<M+1;k++)s[k]+=sign*q[i][k];}
  for(int k=0;k<M+1;k++)q[t][k]=(k?q[t-1][k-1]:0)-2*s[k];
  gen(t+1);
 }
}
int main(){q[0][0]=1;gen(1);cout<<numcases<<' '<<maxD<<' '<<maxC<<' '<<worst<<' '<<worstD<<' '<<worstC<<'\n';assert(numcases==2097152 && maxD==289 && maxC==336 && worst==68448);}
