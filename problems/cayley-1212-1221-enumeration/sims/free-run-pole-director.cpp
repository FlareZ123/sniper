#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using U=uint64_t;
int k,best; U countall,leading; vector<int>w;array<int,12>firstp,lastp;
// A future a is illegal exactly when two equal larger b have appeared
// after the first a. blocked records those a permanently.
void dfs(int seen,int blocked,array<int,12>mask){
 if(seen==(1<<k)-1){
  ++countall;int f=0;for(int i=0;i<(int)w.size();i++){bool free=true;for(int a=0;a<w[i];a++)if(firstp[a]<i&&i<lastp[a]){free=false;break;}f+=free;}
  if(f>best)best=f,leading=0;if(f==best)++leading;
  assert(f<=3*k-2);
 }
 for(int b=0;b<k;b++)if(!(blocked>>b&1)&&(w.empty()||b!=w.back())){
  auto m=mask;int d=blocked;for(int a=0;a<b;a++)if(seen>>a&1){if(m[a]>>b&1)d|=1<<a;m[a]|=1<<b;}
  int x=firstp[b],y=lastp[b];if(!(seen>>b&1))firstp[b]=w.size();lastp[b]=w.size();w.push_back(b);dfs(seen|1<<b,d,m);w.pop_back();firstp[b]=x;lastp[b]=y;
 }
}
int main(int argc,char**argv){int maxk=argc>1?atoi(argv[1]):5;if(maxk<1||maxk>6)return 2;for(k=1;k<=maxk;k++){best=0;countall=leading=0;firstp.fill(-1);lastp.fill(-1);dfs(0,0,{});assert(best==3*k-2);cout<<k<<" "<<countall<<" "<<best<<" "<<leading<<endl;}}
