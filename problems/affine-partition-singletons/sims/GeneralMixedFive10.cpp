// Exact generalized five-time quadratic list grid census over F17.
// Usage: k1 k2 minimum_classes anchor5 [lo hi] (half-open time-orbit range).
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <omp.h>
using namespace std;
using U=__uint128_t;
int mod(int x){x%=17;return x<0?x+17:x;}
int pc(U x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
int mask(const vector<int>&a){int r=0;for(int x:a)r|=1<<x;return r;}
vector<vector<int>> reps(int k,bool affine){
 vector<vector<int>>r;
 for(int m=0;m<(1<<17);m++)if(__builtin_popcount((unsigned)m)==k){
  vector<int>S;for(int i=0;i<17;i++)if(m>>i&1)S.push_back(i);int mm=m;
  for(int u=1;u<=(affine?16:1);u++)for(int v=0;v<17;v++){int z=0;for(int x:S)z|=1<<mod(u*x+v);mm=min(mm,z);}
  if(mm==m)r.push_back(S);
 }
 return r;
}
int top(const array<U,17>&f,int k,U m=~U(0)){int a[17]={};for(U x:f){int z=pc(x&m);for(int i=0;i<k;i++)if(z>a[i])swap(z,a[i]);}int r=0;for(int i=0;i<k;i++)r+=a[i];return r;}
struct R{int max=0;long long tests=0;};
void rec(const array<U,17>&f,const array<U,17>&g,const array<int,17>&c,int start,int k,int k2,int target,int n,U m,R&r){
 if(k==0){r.tests++;r.max=max(r.max,top(g,k2,m));return;}
 for(int i=start;i<=17-k;i++){int b=n;for(int j=0;j<k;j++)b+=c[i+j];if(b<target)break;rec(f,g,c,i+1,k-1,k2,target,n+c[i],m|f[i],r);}
}
R solve(array<U,17>f,array<U,17>g,int k1,int k2,int target){
 int a=top(f,k1),b=top(g,k2);if(a<target||b<target)return{};
 if(k1==k2&&a>b)swap(f,g);
 sort(f.begin(),f.end(),[](U a,U b){return pc(a)>pc(b);});array<int,17>c;for(int i=0;i<17;i++)c[i]=pc(f[i]);
 R r;rec(f,g,c,0,k1,k2,target,0,0,r);return r;
}
int main(int argc,char**argv){
 assert(argc>=5);int k1=atoi(argv[1]),k2=atoi(argv[2]),target=atoi(argv[3]),anchor5=atoi(argv[4]);assert(4<=k1&&k1<=k2&&k2<=7&&(anchor5==0||anchor5==1));
 auto A=reps(4,true),B=reps(4,false),C=reps(anchor5?5:4,false);
 assert(A.size()==11&&B.size()==140&&C.size()==(anchor5?364:140));
 vector<array<int,2>>times={{3,4},{4,9},{2,6},{3,5},{3,6},{4,7},{6,8},{3,8},{4,6},{5,6},{5,8},{5,7},{2,3},{2,9},{8,9},{2,4},{5,10},{3,10},{2,5},{4,5},{7,11}};
 if(anchor5){assert(k1==5&&k2==5);times={{3,4},{3,5},{2,6},{2,8},{4,7},{2,13},{3,12},{4,6},{3,8},{5,6},{3,7},{4,12},{2,9},{2,3},{2,7},{5,9},{2,10},{6,11},{2,5},{7,9},{4,11}};}
 else if(k1==4)times={{4,3},{3,4},{2,6},{6,4},{3,8},{4,6},{2,3},{3,2},{4,2},{5,2},{2,5}};
 else if(k1!=k2){auto t=times;for(auto a:t)times.push_back({a[1],a[0]});}
 int lo=argc>5?atoi(argv[5]):0,hi=argc>6?atoi(argv[6]):(int)times.size();assert(0<=lo&&lo<=hi&&hi<=(int)times.size());
 long long allgood=0,allgrids=0;vector<vector<int>>records;int nc=C.size();
 for(int it=lo;it<hi;it++){auto ts=times[it];long long num=0,tests=0,good=0;int best=0;
 #pragma omp parallel for reduction(+:num,tests,good) reduction(max:best) schedule(dynamic,32)
 for(int z=0;z<(int)A.size()*140*nc;z++){
  int i=z/(140*nc),j=z/nc%140,k=z%nc;array<U,17>f{},g{};int bit=0;
  for(int a:A[i])for(int b:B[j])for(int c:C[k]){U m=U(1)<<bit++;auto ev=[&](int t){return mod((1-t)*a+t*b+t*(t-1)*c);};f[ev(ts[0])]|=m;g[ev(ts[1])]|=m;}
  assert(bit==(anchor5?80:64));auto r=solve(f,g,k1,k2,target);num++;tests+=r.tests;good+=r.max>=target;best=max(best,r.max);
  if(r.max>=target){
 #pragma omp critical
   {vector<int>row={ts[0],ts[1]};for(auto&S:{A[i],B[j],C[k]})row.insert(row.end(),S.begin(),S.end());row.push_back(r.max);records.push_back(row);}
  }
 }
 cerr<<"orbit "<<it<<" "<<ts[0]<<","<<ts[1]<<" grids="<<num<<" tests="<<tests<<" good="<<good<<" max_among_tested="<<best<<"\n";
 allgood+=good;allgrids+=num;
 }
 sort(records.begin(),records.end());for(auto&r:records){for(int x:r)cout<<x<<" ";cout<<"\n";}
 cerr<<"FINAL k1="<<k1<<" k2="<<k2<<" target="<<target<<" anchor5="<<anchor5<<" orbits="<<lo<<":"<<hi<<" grids="<<allgrids<<" total_good="<<allgood<<"\n";
}
