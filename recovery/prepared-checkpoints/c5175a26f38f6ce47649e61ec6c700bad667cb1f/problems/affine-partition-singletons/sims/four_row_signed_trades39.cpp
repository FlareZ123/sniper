// Complete four-row signed Radon-trade classification over F17.
// Fourier inversion is performed exactly in F137; every retained trade is
// rechecked over the integers. No floating-point or solver certificate.
#include <array>
#include <cstdint>
#include <iostream>
#include <vector>
#include <set>
#include <algorithm>
#include <cassert>
constexpr int P=17,Q=137,FULL=(1<<17)-1;
int m17(int x){x%=17;return x<0?x+17:x;}
int mq(int x){x%=Q;return x<0?x+Q:x;}
int inv(int x,int q){for(int y=1;y<q;++y)if(x*y%q==1)return y;assert(false);return 0;}
int rotate(int x,int a){return int(((std::uint64_t(x)<<a)|(std::uint64_t(x)>>(17-a)))&FULL);}
struct Candidate{int neg,pos;};
int main(){
 std::array<int,17> root{};root[0]=1;for(int i=1;i<17;++i)root[i]=root[i-1]*122%Q;
 assert(root[16]*122%Q==1&&std::set<int>(root.begin(),root.end()).size()==17);
 // All 16 primitive powers are needed when normalizing arbitrary 3-by-3
 // minors, since the two row/column scaling factors multiply the frequency.
 for(int w=1;w<17;++w)for(int a=2;a<17;++a)for(int b=2;b<17;++b)
  assert(mq(root[m17(w*(1+a*b))]+root[m17(w*a)]+root[m17(w*b)]-root[m17(w*(a+b))]-root[m17(w*a*b)]-root[w])!=0);
 std::set<std::array<int,4>> betaSet;
 for(int a=0;a<17;++a)for(int b=a+1;b<17;++b)for(int c=b+1;c<17;++c)for(int d=c+1;d<17;++d){
  std::array<int,4>B{a,b,c,d},best{17,17,17,17};
  for(int u=1;u<17;++u)for(int v=0;v<17;++v){auto x=B;for(int&i:x)i=(u*i+v)%17;std::sort(x.begin(),x.end());best=std::min(best,x);}betaSet.insert(best);
 }
 std::set<std::array<int,3>> timeSet;
 for(int a=1;a<17;++a)for(int b=a+1;b<17;++b)for(int c=b+1;c<17;++c){
  std::array<int,3>T{a,b,c},best{17,17,17};
  for(int u=1;u<17;++u){auto x=T;for(int&i:x)i=u*i%17;std::sort(x.begin(),x.end());best=std::min(best,x);}timeSet.insert(best);
 }
 assert(betaSet.size()==11&&timeSet.size()==35);
 std::vector<Candidate> candidates;
 for(int neg=1;neg<=FULL;++neg){int h=__builtin_popcount(unsigned(neg));if(h>8)continue;bool canon=true;
  for(int u=1;u<17;++u)if(rotate(neg,u)<neg){canon=false;break;}if(!canon)continue;assert(neg&1);
  std::vector<int>free;for(int k=0;k<17;++k)if(!(neg>>k&1))free.push_back(k);
  unsigned s=(1u<<h)-1,lim=1u<<free.size();while(s<lim){int pos=0;for(int j=0;j<int(free.size());++j)if(s>>j&1)pos|=1<<free[j];candidates.push_back({neg,pos});unsigned a=s&-s,b=s+a;s=b+(((s^b)/a)>>2);}
 }
 assert(candidates.size()==890290);
 std::array<std::vector<unsigned char>,3> subset;
 for(auto&s:subset)s.resize(1<<17);
 std::uint64_t tested=0,passedFirst=0,passedThree=0,signTrades=0,radonTrades=0;
 std::cout<<"{\"betaOrbits\":11,\"timeOrbits\":35,\"candidatesPerCase\":890290,\"cases\":[\n";bool first=true;
 for(auto B:betaSet)for(auto T:timeSet){
  assert(B[0]==0);int ratio[3][17]={},kernel[3][17]={};
  for(int w=1;w<17;++w){int mat[3][4];
   for(int j=0;j<3;++j){int ti=inv(T[j],17);for(int i=0;i<3;++i)mat[j][i]=root[w*B[i+1]*ti%17];mat[j][3]=Q-1;}
   for(int i=0;i<3;++i){int piv=i;while(piv<3&&!mat[piv][i])++piv;assert(piv<3);for(int k=0;k<4;++k)std::swap(mat[piv][k],mat[i][k]);int z=inv(mat[i][i],Q);for(int k=i;k<4;++k)mat[i][k]=mat[i][k]*z%Q;for(int j=0;j<3;++j)if(j!=i){int z=mat[j][i];for(int k=i;k<4;++k)mat[j][k]=mq(mat[j][k]-z*mat[i][k]);}}
   for(int i=0;i<3;++i)ratio[i][w]=mat[i][3];
   for(int j=0;j<3;++j){int value=1;for(int i=0;i<3;++i)value+=root[w*B[i+1]*inv(T[j],17)%17]*ratio[i][w];assert(value%Q==0);}
  }
  for(int i=0;i<3;++i)for(int d=0;d<17;++d){int x=0;for(int w=1;w<17;++w)x+=ratio[i][w]*root[m17(-w*d)];kernel[i][d]=x%Q*inv(17,Q)%Q;}
  for(int i=0;i<3;++i){subset[i][0]=0;for(int mask=1;mask<=FULL;++mask){int bit=__builtin_ctz(unsigned(mask));subset[i][mask]=(subset[i][mask&(mask-1)]+kernel[i][m17(-bit)])%Q;}}
  std::uint64_t localSign=0,localRadon=0;std::array<std::uint64_t,9>hSign{},hRadon{};
  for(auto C:candidates){++tested;
   if(mq(int(subset[0][C.pos])-int(subset[0][C.neg]))!=Q-1)continue;++passedFirst;
   if(mq(int(subset[1][C.pos])-int(subset[1][C.neg]))!=Q-1||mq(int(subset[2][C.pos])-int(subset[2][C.neg]))!=Q-1)continue;++passedThree;
   int f[4][17];for(int k=0;k<17;++k)f[0][k]=(C.pos>>k&1)-(C.neg>>k&1);bool okay=true;
   for(int i=1;i<4&&okay;++i)for(int k=0;k<17;++k){int x=0;for(int l=0;l<17;++l)x+=kernel[i-1][m17(k-l)]*f[0][l];x=mq(x);if(C.neg>>k&1){if(x!=Q-1){okay=false;break;}f[i][k]=-1;}else{if(x>1){okay=false;break;}f[i][k]=x;}}
   if(!okay)continue;
   for(int i=0;i<4;++i){int sum=0;for(int k=0;k<17;++k)sum+=f[i][k];assert(sum==0);}
   for(int t:T)for(int x=0;x<17;++x){int sum=0;for(int i=0;i<4;++i)sum+=f[i][m17(x-B[i])*inv(t,17)%17];assert(sum==0);}
   ++localSign;++signTrades;int h=__builtin_popcount(unsigned(C.neg));++hSign[h];
   bool nonnegative=true;for(int t=0;t<17;++t){if(t==0||std::find(T.begin(),T.end(),t)!=T.end())continue;int sums[17]={};for(int i=0;i<4;++i)for(int k=0;k<17;++k)sums[(B[i]+t*k)%17]+=f[i][k];if(*std::min_element(sums,sums+17)<-1){nonnegative=false;break;}}
   if(!nonnegative)continue;++localRadon;++radonTrades;++hRadon[h];
   const std::array<int,4> expectedB{0,1,4,5};
   const std::array<int,3> expectedT{1,4,5};
   assert(B==expectedB&&T==expectedT&&C.neg==1&&C.pos==2);
   for(int i=0;i<4;++i)for(int k=0;k<17;++k)
    assert(f[i][k]==(k==m17(3*B[i]+1))-(k==0));
   if(radonTrades<=100){std::cerr<<"{\"beta\":[";for(int i=0;i<4;++i){if(i)std::cerr<<',';std::cerr<<B[i];}std::cerr<<"],\"times\":[";for(int i=0;i<3;++i){if(i)std::cerr<<',';std::cerr<<T[i];}std::cerr<<"],\"neg\":"<<C.neg<<",\"pos0\":"<<C.pos<<",\"rows\":[";for(int i=0;i<4;++i){if(i)std::cerr<<',';std::cerr<<'[';for(int k=0;k<17;++k){if(k)std::cerr<<',';std::cerr<<f[i][k];}std::cerr<<']';}std::cerr<<"]}\n";}
  }
  if(!first)std::cout<<",\n";first=false;std::cout<<"{\"beta\":[";for(int i=0;i<4;++i){if(i)std::cout<<',';std::cout<<B[i];}std::cout<<"],\"times\":[";for(int i=0;i<3;++i){if(i)std::cout<<',';std::cout<<T[i];}std::cout<<"],\"signTrades\":"<<localSign<<",\"nonnegativeTrades\":"<<localRadon<<"}"<<std::flush;
 }
 assert(tested==342761650&&passedFirst==22323281&&passedThree==1381542);
 assert(signTrades==61&&radonTrades==1);
 std::cout<<"\n],\"tested\":"<<tested<<",\"passedFirst\":"<<passedFirst<<",\"passedThree\":"<<passedThree<<",\"signTrades\":"<<signTrades<<",\"nonnegativeTrades\":"<<radonTrades<<"}\n";
}
