// Exhaustive canonical SDR counts for the only tiny exceptional systems.
// A color is represented by a nonzero row-incidence mask, with at most
// one row in each pair. A multiset of masks is precisely a system of
// disjoint paired lists modulo global color renaming.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
int r,n; vector<int> masks,rem,colors,sizes; uint64_t cases;
int best;
int sdr(int i, uint32_t used){
  if(i==n)return 1;
  int s=0;
  for(int j=0;j<(int)colors.size();j++)if(!(used>>j&1)&&(colors[j]>>i&1)){
    s+=sdr(i+1,used|(uint32_t(1)<<j));
    if(s>=best)return s;
  }
  return s;
}
void rec(int p){
  if(p==(int)masks.size()){
    if(count(rem.begin(),rem.end(),0)!=n)return;
    cases++;best=min(best,sdr(0,0));return;
  }
  int m=masks[p],maxc=100;
  for(int i=0;i<n;i++)if(m>>i&1)maxc=min(maxc,rem[i]);
  for(int x=0;x<=maxc;x++){
    rec(p+1);if(x==maxc)break;
    colors.push_back(m);for(int i=0;i<n;i++)if(m>>i&1)rem[i]--;
  }
  for(int x=0;x<maxc;x++){
    colors.pop_back();for(int i=0;i<n;i++)if(m>>i&1)rem[i]++;
  }
}
void profiles(int i,int lo,int d){
  if(i==r){rem=sizes;rec(0);return;}
  for(int a=lo;a<=(r+d)/2;a++){
    sizes.push_back(a);sizes.push_back(r+d-a);profiles(i+1,a,d);
    sizes.pop_back();sizes.pop_back();
  }
}
void check(int R,int d,uint64_t expectedCases,int expectedBest){
  r=R;n=2*r;cases=0;best=INT32_MAX;masks.clear();
  for(int mask=1;mask<(1<<n);mask++){
    bool ok=true;for(int j=0;j<r;j++)if((mask>>(2*j)&3)==3)ok=false;
    if(ok)masks.push_back(mask);
  }
  // Swapping endpoints and permuting whole pairs preserve SDR counts;
  // only nondecreasing smaller list sizes need be enumerated.
  profiles(0,r,d);
  assert(cases==expectedCases&&best==expectedBest);
  cout<<r<<' '<<d<<": "<<cases<<" canonical systems, min SDR="<<best<<" PASS\n";
}
int main(){check(2,2,26,2);check(2,3,40,10);check(2,4,184,24);check(3,3,86296,18);}
