// Independent bounded weighted-union-closed obstruction with partial-node capacity propagation.
// Derived from the maximal missing-set argument in Agent5's proof.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
struct Check {
 int k,R,N,full;
 array<int, 16> ms{};
 array<uint64_t,17> nodes{};
 uint64_t leaves=0,survivors=0,pruned_capacity=0;
 int pop(int x) const {return __builtin_popcount((unsigned)x);}
 void dfs(int d,const vector<int>& C) {
  ++nodes[d]; array<int,16> f{}, rem{}; int excess=0;
  for(int a:C) {if(a)excess+=pop(a)-3; for(int t=0;t<k;++t) if(a>>t&1) ++f[t];}
  for(int t=0;t<k;++t) {rem[t]=R-f[t]-max(0,t-d);if(rem[t]<0)return;}
  for(int i=d;i<k-1;++i) excess+=max(0,k-1-i-3);
  if(excess>k*R-3*(N-1)||int(C.size())+k-d>N)return;
  // For each selected maximal missing set M_i, at least N-R-1 nonempty
  // copies omit i. Their incidences must be confined to M_i, and the
  // mandatory copies containing i and j consume part of j's capacity.
  const int omit=N-R-1;
  for(int i=0;i<d;++i) {
   int cap=0;
   for(int j=0;j<k;++j) if(ms[i]>>j&1) {
    int used=max(0,min(i,j)-d);
    for(int a:C) if((a>>i&1)&&(a>>j&1))++used;
    cap+=min(omit,R-used);
   }
   if(cap<3*omit) {++pruned_capacity;return;}
  }
  int empty=(!C.empty()&&C.front()==0);
  int need=N-int(C.size())-(k-d)-(1-empty);
  int allowed=full;
  for(int t=0;t<k;++t) if(rem[t]==0) allowed&=~(1<<t);
  // If i is absent, any allowed residual mask must be contained in M_i.
  // Propagate these mandatory absence implications to their fixed point.
  for(int old=-1;old!=allowed;) {old=allowed;for(int i=0;i<d;++i)if(!(allowed>>i&1))allowed&=ms[i];}
  // Each additional nonempty member uses each allowed coordinate at most once.
  if(need>0) {
   int cap=0;for(int t=0;t<k;++t)if(allowed>>t&1)cap+=min(rem[t],need);
   if(pop(allowed)<3||cap<3*need){++pruned_capacity;return;}
  }
  // Every valid family would produce a complete branch. We deliberately
  // report any such branch as unresolved instead of relying on a leaf solver.
  if(d==k) {++leaves;++survivors;return;}
  int later=full^((1<<(d+1))-1);
  for(int prior=0;prior<(1<<d);++prior) {
   int a=later|prior;if(pop(a)<4)continue;bool ok=true;
   for(int j=0;j<d;++j)if(!(a>>j&1)&&(a&~ms[j])){ok=false;break;}
   if(!ok)continue;
   vector<int>D=C;D.push_back(a);for(int b:C)D.push_back(a|b);
   sort(D.begin(),D.end());D.erase(unique(D.begin(),D.end()),D.end());ms[d]=a;dfs(d+1,D);
  }
 }
 Check(int kk,int rr,int nn):k(kk),R(rr),N(nn),full((1<<kk)-1){}
 bool run(){dfs(0,{full});cout<<"k="<<k<<" R="<<R<<" N="<<N<<" leaves="<<leaves<<" survivors="<<survivors<<" capacity="<<pruned_capacity<<" nodes:";for(int i=0;i<=k;++i)cout<<' '<<nodes[i];cout<<endl;return survivors==0;}
};
int main(int argc,char**argv){
 if(argc==4){
  int k=atoi(argv[1]),r=atoi(argv[2]),n=atoi(argv[3]);
  assert(k>=7&&k<=r&&k<=15&&n>=2*r+1&&n<=2*r+2);
  return Check(k,r,n).run()?0:1;
 }
 if(argc!=1)return 2;
 bool ok=true;int cases=0;
 for(int r=7;r<=12;++r)for(int k=7;k<=r;++k)for(int n=2*r+1;n<=2*r+2;++n){
  ok=Check(k,r,n).run()&&ok;++cases;
 }
 cout<<(ok?"PASS":"FAIL")<<" cases="<<cases<<endl;
 return ok?0:1;
}
