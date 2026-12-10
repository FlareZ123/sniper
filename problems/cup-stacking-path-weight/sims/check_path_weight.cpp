// Exact subset DP (arbitrary groups) versus interval-subtree recurrence.
// Compile: g++ -O3 -std=c++17 check_path_weight.cpp -o check_path_weight
// Run: ./check_path_weight 19
#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
int main(int argc,char**argv){
 int N=argc>1?atoi(argv[1]):19;
 if(N<1||N>23){cerr<<"require 1<=N<=23 (exponential memory/time)\n";return 2;}
 const int INF=30000, M=1<<N;
 vector<int> F(N);
 for(int m=1;m<N;m++){F[m]=INF;for(int j=0;2*j<=m-1;j++)
  F[m]=min(F[m],m-j+F[m-2*j-1]+2*F[j]);}
 vector<uint16_t> D(size_t(M)*N,INF);
 vector<uint8_t> pc(M);for(int m=1;m<M;m++)pc[m]=pc[m>>1]+(m&1);
 // D(S,t) uses strictly smaller masks. A is the root-child group
 // containing the least vertex of S minus t. Enumerate other bits only.
 for(int m=1;m<M;m++){
  int tt=m;
  while(tt){
   int t=__builtin_ctz((unsigned)tt);tt&=tt-1;
   int rem=m^(1<<t);
   if(!rem){D[size_t(m)*N+t]=0;continue;}
   int first=rem&-rem, optional=rem^first;
   int best=INF;
   for(int sub=optional;;sub=(sub-1)&optional){
    int a=sub|first,k=pc[a],rest=m^a;
    if(t>=k&&(a&(1<<(t-k))))
     best=min(best,k+D[size_t(a)*N+t-k]+D[size_t(rest)*N+t]);
    if(t+k<N&&(a&(1<<(t+k))))
     best=min(best,k+D[size_t(a)*N+t+k]+D[size_t(rest)*N+t]);
    if(!sub)break;
   }
   D[size_t(m)*N+t]=best;
  }
 }
 const vector<vector<int>> known={{0},{1,1},{3,2,3},{4,4,4,4},{6,5,6,5,6},{9,7,7,7,7,9},
 {11,10,9,8,9,10,11},{12,12,12,10,10,12,12,12},{14,13,14,13,12,13,14,13,14},
 {17,15,15,15,15,15,15,15,15,17},{19,18,17,16,17,18,17,16,17,18,19},
 {22,20,20,18,18,20,20,18,18,20,20,22}};
 for(int n=1;n<=N;n++){
  int m=(1<<n)-1;
  cout<<"n="<<n<<":";
  for(int t=0;t<n;t++){
   int actual=D[size_t(m)*N+t], interval=F[t]+F[n-1-t];
   if(actual!=interval||(n<=12&&actual!=known[n-1][t])){
    cerr<<"MISMATCH n="<<n<<" t="<<t<<" exact="<<actual<<" interval="<<interval<<"\n";return 1;
   }
   cout<<" "<<actual;
  }
  cout<<"\n";
 }
 cout<<"PASS all path targets through "<<N<<"\n";
}
