#include <algorithm>
#include <cstdint>
#include <iostream>
#include <string>
#include <vector>
using namespace std;

// Independent literal indicated-domination recurrence; no rank formula or
// projective-plane saving theorem is used. Incidence is generated below.
int main(int argc,char**argv){
  if(argc<3){cerr<<"usage: design_minimax cyclic modulus offsets... | crown order | binary_pg dimension | binary_pg_complement dimension\n";return 2;}
  string mode=argv[1]; int v=stoi(argv[2]), n=2*v;
  bool pg=(mode=="binary_pg" || mode=="binary_pg_complement");
  if(pg){v=(1<<(v+1))-1;n=2*v;}
  bool menon=(mode=="menon" || mode=="menon_complement");
  int menonM=v;
  if(menon){v=1<<(2*menonM);n=2*v;}
  if(n>62){cerr<<"vertex mask too large\n";return 2;}
  vector<uint64_t> closed(n);
  vector<vector<int>> choices(n);
  for(int i=0;i<n;i++)closed[i]=uint64_t(1)<<i;
  vector<vector<int>> A(v,vector<int>(v));
  if(mode=="crown"){
    for(int p=0;p<v;p++)for(int l=0;l<v;l++)A[p][l]=(p!=l);
  }else if(pg){
    for(int p=0;p<v;p++)for(int l=0;l<v;l++)
      A[p][l]=((__builtin_popcount((p+1)&(l+1))%2)==(mode=="binary_pg"?0:1));
  }else if(menon){
    for(int p=0;p<v;p++)for(int l=0;l<v;l++){
      int z=p^l,b=0;
      for(int a=0;a<menonM;a++)b^=((z>>(2*a))&1)*((z>>(2*a+1))&1);
      A[p][l]=(b==(mode=="menon"?1:0));
    }
  }else if(mode=="cyclic"){
    for(int z=3;z<argc;z++){int d=stoi(argv[z]);for(int l=0;l<v;l++)A[(l+d)%v][l]=1;}
  }else return 2;
  int k=0,lambda=-1;
  for(int l=0;l<v;l++)k+=A[0][l];
  for(int p=0;p<v;p++){
    int rp=0;for(int l=0;l<v;l++)rp+=A[p][l];
    if(rp!=k){cerr<<"row degree mismatch\n";return 3;}
    for(int z=0;z<p;z++){
      int common=0;for(int l=0;l<v;l++)common+=A[p][l]*A[z][l];
      if(lambda<0)lambda=common;else if(lambda!=common){cerr<<"lambda mismatch\n";return 3;}
    }
  }
  for(int l=0;l<v;l++){
    int cl=0;for(int p=0;p<v;p++)cl+=A[p][l];
    if(cl!=k){cerr<<"column degree mismatch\n";return 3;}
  }
  for(int p=0;p<v;p++)for(int l=0;l<v;l++)if(A[p][l]){
    closed[p]|=uint64_t(1)<<(v+l);closed[v+l]|=uint64_t(1)<<p;
  }
  for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(closed[i]>>j&1)choices[i].push_back(j);
  // All supported graph families are vertex-transitive. Hence every first
  // response leaves an isomorphic state, and F(V)=1+F(V\N[0]). Subsequent
  // responses remain legal even when the response vertex is outside U0.
  uint64_t U0=((uint64_t(1)<<n)-1)&~closed[0];
  vector<int> originals;
  for(int i=0;i<n;i++)if(U0>>i&1)originals.push_back(i);
  int m=originals.size();
  if(m>28){cerr<<"residual domain too large\n";return 2;}
  uint32_t pointMask=0;
  vector<uint32_t> removed(n);
  for(int z=0;z<m;z++){
    if(originals[z]<v)pointMask|=uint32_t(1)<<z;
    for(int j=0;j<n;j++)if(closed[j]>>originals[z]&1)removed[j]|=uint32_t(1)<<z;
  }
  uint32_t total=uint32_t(1)<<m;
  vector<uint8_t> F(total,0);
  uint64_t checked=0;int maxExcess=0;
  for(uint32_t U=1;U<total;U++){
    int lo=max(__builtin_popcount(U&pointMask),__builtin_popcount(U&~pointMask));
    int best=__builtin_popcount(U);
    uint32_t remaining=U;
    while(remaining && best>lo){
      int iz=__builtin_ctz(remaining);remaining&=remaining-1;int i=originals[iz];
      int worst=0;
      for(int j:choices[i]){
        worst=max(worst,int(F[U&~removed[j]])+1);checked++;
        if(worst>=best)break;
      }
      best=min(best,worst);
    }
    F[U]=best;maxExcess=max(maxExcess,best-lo);
  }
  cout<<"symmetric design v="<<v<<" k="<<k<<" lambda="<<lambda<<" states="<<total
      <<" residual_vertices="<<m<<" reply_checks="<<checked<<" indicated="<<int(F.back())+1<<" max_residual_count_excess="<<maxExcess<<"\n";
}
