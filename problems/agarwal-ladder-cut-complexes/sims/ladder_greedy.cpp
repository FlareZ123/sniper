#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <iostream>
#include <numeric>
#include <random>
#include <vector>
using namespace std;
using Mask=uint32_t;
int main(){
 int m,d,seed; size_t np; if(!(cin>>m>>d>>np>>seed)||m<0||m>25||d<0||d>m)return 2;
 Mask size=Mask(1)<<m,full=size-1;
 vector<uint8_t> forbid(size,0), seen(size,0);
 for(size_t j=0;j<np;++j){Mask p;cin>>p;if(p>=size||__builtin_popcount(p)!=d||forbid[p])return 2;forbid[p]=1;}
 vector<Mask> F;
 for(Mask B=0;B<size;++B)if(__builtin_popcount(B)==d&&!forbid[B])F.push_back(B);
 if(F.size()<2){cout<<"PASS "<<F.size()<<"\n";return 0;}
 if(seed){mt19937 rng(seed);shuffle(F.begin(),F.end(),rng);}
 vector<Mask> good(size,0);
 vector<int> prev(F.size()),next(F.size());
 for(size_t i=0;i<F.size();++i){prev[i]=int(i)-1;next[i]=i+1==F.size()?-1:int(i)+1;}
 int head=0;size_t done=0;uint64_t tests=0;
 // A mask is marked precisely when it contains a shelled facet.
 auto mark=[&](auto&& self,Mask U)->void{
  if(seen[U])return;seen[U]=1;
  for(Mask y=full^U;y;y&=y-1)self(self,U|(y&-y));
 };
 while(head!=-1){
  int j=head;
  while(j!=-1 && (++tests,seen[full^good[F[j]]]))j=next[j];
  if(j==-1){cout<<"FAIL "<<done<<"/"<<F.size()<<" tests "<<tests<<"\n";return 1;}
  Mask B=F[j];mark(mark,B);forbid[B]=1;
  if(prev[j]<0)head=next[j];else next[prev[j]]=next[j];
  if(next[j]>=0)prev[next[j]]=prev[j];
  for(Mask xs=B;xs;xs&=xs-1){Mask x=xs&-xs,part=B^x;
   for(Mask ys=full^B;ys;ys&=ys-1){Mask C=part|(ys&-ys);if(!forbid[C])good[C]|=x;}
  }
  ++done;
 }
 cout<<"PASS "<<done<<" tests "<<tests<<"\n";return 0;
}
