// Exact row catalog over F17, mass 17. Usage: profiles signed|unsigned.
// Output: degree pair-cost negative-flag c1 ... c12.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>
#include <vector>
using namespace std;
using Arr=array<int,17>;
using Mom=array<int,4>;
int pows[17][17],top,mom;
int mod(int x){x%=17;return x<0?x+17:x;}
struct P{uint64_t key,packed;bool operator<(const P&b)const{return key<b.key;}};
vector<P> lefts;
int target,startL,endL,startR,endR;bool signcase;
long long hist[17][300],leftN,rightN,joinN,emitN;
uint64_t key(int mass,const Mom&m){uint64_t a=mass;for(int i=0;i<mom;++i)a=17*a+m[i];return a;}
Arr a{};
void emit(){
 int cost=0,degree=0;for(int x=0;x<17;++x)cost+=a[x]*(a[x]-1)/2;
 int coeff[17]={};for(int d=1;d<=16;++d){int c=0;for(int x=0;x<17;++x)c+=a[x]*pows[x][16-d];coeff[d]=mod(-c);if(coeff[d])degree=d;}
 assert(degree<=top);++joinN;hist[degree][cost]++;
 if(degree<=8){assert(!signcase);assert(degree==0||degree==8);
  if(degree==0)assert(cost==0);
  else{bool ok=false;for(int k:{1,16,9,8})for(int b=0;b<17;++b){
   bool good=true;for(int x=0;x<17;++x)if(a[x]!=mod((k==1||k==16?1:9)+k*pows[mod(x-b)][8]))good=false;
   if(good){assert(cost==(k==1||k==16?8:36));ok=true;}}
   assert(ok);}
 }
 if(degree==9){assert(signcase&&cost>=15);}
 int shifts=signcase?17:1;
 for(int s=0;s<shifts;++s){
  cout<<degree<<' '<<cost<<' '<<int(signcase);
  for(int d=1;d<=12;++d){int c=0;for(int x=0;x<17;++x)c+=a[x]*pows[mod(x+s)][16-d];cout<<' '<<mod(-c);}
  cout<<'\n';++emitN;
 }
}
void rec(int i,int end,int mass,Mom m,uint64_t pack,bool left){
 if(i==end){
  if(left){lefts.push_back({key(mass,m),pack});++leftN;}
  else{++rightN;for(int&x:m)x=mod(-x);uint64_t kk=key(target-mass,m);
    auto lo=lower_bound(lefts.begin(),lefts.end(),P{kk,0});auto hi=upper_bound(lo,lefts.end(),P{kk,0});
    for(auto it=lo;it!=hi;++it){for(int j=startL;j<endL;++j)a[j]=(it->packed>>(5*(j-startL)))&31;emit();}
  }return;
 }
 for(int x=0;x<=16 && mass+x<=target;++x){a[i]=x;rec(i+1,end,mass+x,m,pack|(left?(uint64_t(x)<<(5*(i-startL))):0),left);for(int k=0;k<mom;++k)m[k]=(m[k]+pows[i][k+1])%17;}
}
void run(bool sg){signcase=sg;target=sg?18:17;startL=sg?1:0;endL=startL+8;startR=endL;endR=17;
 lefts.clear();a.fill(0);if(sg)a[0]=-1;leftN=rightN=joinN=emitN=0;for(auto&h:hist)for(auto&v:h)v=0;
 rec(startL,endL,0,{},0,true);sort(lefts.begin(),lefts.end());rec(startR,endR,0,{},0,false);
 assert(joinN==(sg?12280:top==11?14213:237797));
 assert(hist[0][0]==(sg?0:1)&&hist[8][8]==(sg?0:34)&&hist[8][36]==(sg?0:34));
 cerr<<"signed "<<sg<<" half "<<leftN<<' '<<rightN<<" joins "<<joinN<<" emit "<<emitN<<'\n';for(int d=0;d<=top;++d){cerr<<d<<":";for(int c=0;c<300;++c)if(hist[d][c])cerr<<' '<<c<<'='<<hist[d][c];cerr<<'\n';}
}
int main(int argc,char**argv){assert(argc==2);string mode=argv[1];assert(mode=="signed"||mode=="unsigned");top=mode=="signed"?11:12;mom=15-top;
 for(int x=0;x<17;++x){pows[x][0]=1;for(int d=1;d<17;++d)pows[x][d]=pows[x][d-1]*x%17;}
 run(false);if(mode=="signed")run(true);}
