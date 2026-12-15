// Exact max-plus path DP. All weights signed 64-bit integers in units 1/10^12.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using I=int64_t;
int main(int argc,char**argv){
  assert(argc==3);int mode=atoi(argv[1]),threshold=atoi(argv[2]),N;cin>>N;
  assert(N>0&&N<=1000&&(mode==1||mode==2));int S=8*N;
  const I neg=-INT64_C(1000000000000000000);
  vector<I> node(N),A(N*N),D(N*N);for(auto& x:node)cin>>x;for(auto& x:A)cin>>x;for(auto& x:D)cin>>x;
  assert(cin);for(I x:node)assert(llabs(x)<INT64_C(1000000000000000));
  for(I x:A)assert(0<=x&&x<INT64_C(1000000000000000));for(I x:D)assert(0<=x&&x<INT64_C(1000000000000000));
  vector<I>out(S+1,neg),f(N*(S+1)),g(f.size());auto idx=[&](int a,int s){return a*(S+1)+s;};
  for(int m=0;m<N;m++){
    if(mode==1&&m>threshold)continue;if(mode==2&&m<threshold)continue;
    int lo=mode==2?0:m,hi=mode==2?m:N-1;
    fill(f.begin(),f.end(),neg);f[idx(m,m)]=node[m];
    for(int p=1;p<8;p++){
      fill(g.begin(),g.end(),neg);const vector<I>&edge=(p%2?A:D);
      for(int a=lo;a<=hi;a++){
        int slo=m+(p-2)*lo+a,shi=m+(p-2)*hi+a;
        if(p==1){slo=shi=m;if(a!=m)continue;}
        for(int b=lo;b<=hi;b++){
          I val=node[b]-edge[a*N+b];I *dest=&g[idx(b,b)];const I*src=&f[idx(a,0)];
          for(int s=slo;s<=shi;s++)if(src[s]!=neg)dest[s]=max(dest[s],src[s]+val);
        }
      }f.swap(g);
    }
    for(int a=lo;a<=hi;a++)for(int s=m+6*lo+a;s<=m+6*hi+a;s++)if(f[idx(a,s)]!=neg)out[s]=max(out[s],f[idx(a,s)]-D[a*N+m]);
  }
  for(int s=0;s<=8*(N-1);s++)cout<<out[s]<<"\n";
}
