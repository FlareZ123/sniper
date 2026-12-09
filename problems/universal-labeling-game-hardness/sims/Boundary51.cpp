#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
// Exact game-tree decision; tested palettes 4..9. Old leaf sums <= 2*k.
struct Type { int s,f; uint64_t E; };
int k; vector<Type> ts,L,H,full;
uint64_t nodes=0, profiles=0, losses=0;
bool has(uint64_t P,int w){return 0<=w && w<=2*k && ((P>>w)&1u);}
bool win(int B,uint64_t P,unsigned U){
  ++nodes;
  if(!U)return true;
  int prior=-1;
  for(unsigned u=U;u;u&=u-1){
    int i=__builtin_ctz(u);
    if(prior>=0 && ts[i].s==ts[prior].s && ts[i].f==ts[prior].f)continue;
    prior=i;
    auto [s,f,E]=ts[i];
    unsigned V=U^(1u<<i);
    for(int b=k;b>=1;--b){
      int w=B+b,z=s+b;
      if(b==f || z==B || w==s || has(P,w))continue;
      if(win(w,P|(1ull<<s),V)&&win(B,P|(1ull<<z),V))return true;
    }
  }
  return false;
}
void check(){
  assert(int(ts.size())==k);
  ++profiles;
  bool expected_loss=ts[0].s==0&&ts[0].f!=0;
  for(auto t:ts)expected_loss &= t.s==0&&t.f==ts[0].f;
  bool result=win(0,0,(1u<<k)-1);
  if(!result)++losses;
  if(result==expected_loss){
    cerr<<"Mismatch k="<<k;for(auto t:ts)cerr<<" ("<<t.s<<","<<t.f<<")";cerr<<"\n";exit(1);
  }
}
void all(int low){
  if(int(ts.size())==k){check();return;}
  for(int j=low;j<int(full.size());++j){ts.push_back(full[j]);all(j);ts.pop_back();}
}
void addH(int low,int h){
  if(!h){check();return;}
  for(int j=low;j<int(H.size());++j){ts.push_back(H[j]);addH(j,h-1);ts.pop_back();}
}
// All distinct favorable-output sets must be pairwise disjoint;
// otherwise the analytic two-positive seed lemma applies.
void addL(int low,uint64_t M){
  int h=k-int(ts.size());
  if(k==6 || h<=3)addH(0,h);
  if(!h)return;
  for(int j=low;j<int(L.size());++j){if(M&L[j].E)continue;
    ts.push_back(L[j]);addL(j+1,M|L[j].E);ts.pop_back();}
}
int main(int argc,char**argv){
  if(argc!=2)return 2;
  k=atoi(argv[1]);assert(4<=k&&k<=9);
  for(int s=0;s<=k;++s)for(int f=0;f<=k;++f){
    uint64_t E=0;for(int b=s+1;b<=k;++b)if(b!=f)E|=1ull<<(s+b);
    Type t{s,f,E};full.push_back(t);if(s)(E?L:H).push_back(t);
  }
  if(k<=5)all(0);else addL(0,0);
  cout<<"k="<<k<<" profiles="<<profiles<<" losses="<<losses<<" game nodes="<<nodes<<"\n";
}
