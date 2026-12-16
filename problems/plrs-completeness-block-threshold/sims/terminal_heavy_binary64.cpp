// Exact binary-startup, k=2, terminal-heavy census for m<=40.
// g++ -O3 -std=c++17 terminal_heavy_binary64.cpp -o probe && ./probe 40
#include <iostream>
#include <vector>
#include <array>
#include <cstdint>
#include <cstdlib>
using namespace std;
constexpr int M=40;
int mmax; long long v[M+1],b[2*M+1],sum;
long long counts[M+1],passes[M+1],heavy[M+1],bestT[M+1],bestE[M+1],preT[M+1],preE[M+1];
vector<long long> bestV[M+1], preV[M+1];
void test(int m){
  long long t=v[m],e=sum-2*t;if(t<=0||e<=0)return;
  heavy[m]++;
  if((__int128)preT[m]*e < (__int128)t*preE[m]){preT[m]=t;preE[m]=e;preV[m]=vector<long long>(v,v+m+1);}
  // Nonnegative passed gaps are at most sum; 128-bit convolution avoids overflow.
  for(int n=m+1;n<=2*m;n++){
    __int128 val=sum;
    for(int i=1;i<=m;i++)val-=(__int128)(1+v[i])*b[n-i];
    if(val<0)return;
    b[n]=(long long)val;
  }
  passes[m]++;
  if((__int128)bestT[m]*e < (__int128)t*bestE[m]){bestT[m]=t;bestE[m]=e;bestV[m]=vector<long long>(v,v+m+1);}
}
void dfs(int n){
  if(n>mmax)return;
  long long base=0;
  for(int j=2;j<=n-2;j++)base+=(b[j]-b[j-1])*v[n-j];
  for(int x=0;x<=1;x++){
    long long vv=base+x;
    if(vv<0||vv>1+2*v[n-1])continue;
    b[n]=x;v[n]=vv;sum+=vv;counts[n]++;
    test(n);dfs(n+1);sum-=vv;
  }
}
int main(int argc,char**argv){mmax=argc>1?atoi(argv[1]):40;if(mmax<3||mmax>M)return 2;for(int i=0;i<=M;i++){bestE[i]=preE[i]=1;}
 v[2]=b[2]=1;sum=1;dfs(3);
 for(int i=3;i<=mmax;i++){
 cout<<i<<" "<<counts[i]<<" "<<heavy[i]<<" "<<passes[i]<<" prefix="<<preT[i]<<"/"<<preE[i]<<" full="<<bestT[i]<<"/"<<bestE[i]<<" v="; for(auto x:preV[i])cout<<x<<",";cout<<" fullV=";for(auto x:bestV[i])cout<<x<<",";cout<<"\n";
 }
}
