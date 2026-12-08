#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
using A=array<int,6>;
struct Census {
 int p;vector<int> H,iv,sq,cu;vector<vector<int>> roots;vector<bool> inH;
 uint64_t profiles=0,subset=0,checked=0,chartTrials=0;vector<A> bad;
 int mod(int x) const {x%=p;return x<0?x+p:x;}
 Census(int prime):p(prime),iv(p),sq(p),cu(p),roots(p),inH(p){
  for(int x=0;x<p;x++){sq[x]=x*x%p;cu[x]=sq[x]*x%p;roots[sq[x]].push_back(x);if(x)inH[cu[x]]=true;}
  for(int x=1;x<p;x++){if(inH[x])H.push_back(x);for(int y=1;y<p;y++)if(x*y%p==1){iv[x]=y;break;}}
 }
 bool canonical(const A&w) const {for(int x:w){if(x==1)continue;A v;for(int i=0;i<6;i++)v[i]=w[i]*iv[x]%p;sort(v.begin(),v.end());if(v<w)return false;}return true;}
 bool zeroSubset(const A&w) const {for(int i=0;i<6;i++)for(int j=i+1;j<6;j++){if((w[i]+w[j])%p==0)return true;for(int k=j+1;k<6;k++)if((w[i]+w[j]+w[k])%p==0)return true;}return false;}
 bool pair(const A&w,int T,int U,int F,bool nonbinary){
  chartTrials++;
  int u=w[4],v=w[5],aa=mod(u*(u+v)),bb=mod(-2*u*T),cc=mod(T*T-v*U);
  auto good=[&](int z){int y=mod((T-u*z)*iv[v]);assert(mod(u*z+v*y-T)==0 && mod(u*sq[z]+v*sq[y]-U)==0);return mod(F+u*cu[z]+v*cu[y])==0 && (z!=0&&z!=1 || y!=0&&y!=1 || nonbinary);};
  if(!aa){if(bb)return good(mod(-cc*iv[bb]));if(cc)return false;for(int z=0;z<p;z++)if(good(z))return true;return false;}
  int d=mod(bb*bb-4*aa*cc);for(int r:roots[d])if(good(mod((r-bb)*iv[mod(2*aa)])))return true;return false;
 }
 bool hasZero(const A&w){
  // x_0=0 by translation. The first nonzero among x_1..x_4 can be 1.
  for(int i=1;i<=3;i++){
   int a0=i==1?1:0; // x1
   for(int b0=(i==2?1:0);b0<(i==1?p:(i==2?2:1));b0++)
    for(int c0=(i==3?1:0);c0<(i==3?2:p);c0++){
     int T=mod(-w[1]*a0-w[2]*b0-w[3]*c0),U=mod(-w[1]*sq[a0]-w[2]*sq[b0]-w[3]*sq[c0]),F=mod(w[1]*cu[a0]+w[2]*cu[b0]+w[3]*cu[c0]);
     if(pair(w,T,U,F,(b0!=0&&b0!=1)||(c0!=0&&c0!=1)))return true;
    }
  }
  int y=mod(-w[4]*iv[w[5]]);return mod(w[4]+w[5]*sq[y])==0 && mod(w[4]+w[5]*cu[y])==0 && y!=0 && y!=1;
 }
 void run(){
  int h=H.size();
  for(int a=0;a<h;a++)for(int b=a;b<h;b++)for(int c=b;c<h;c++)for(int d=c;d<h;d++){
   int e=mod(-1-H[a]-H[b]-H[c]-H[d]);if(!inH[e]||e<H[d])continue;
   A w={1,H[a],H[b],H[c],H[d],e};if(!canonical(w))continue;profiles++;
   if(zeroSubset(w))subset++;checked++;if(!hasZero(w))bad.push_back(w);
  }
  cout<<p<<" profiles "<<profiles<<" subset "<<subset<<" tested "<<checked<<" chart trials "<<chartTrials<<" bad "<<bad.size()<<'\n';
  vector<A> expected;
  if(p==5)expected={{1,1,1,2,2,3}};
  if(p==11)expected={{1,1,1,1,3,4}};
  if(p==23)expected={{1,1,1,1,1,18},{1,1,1,1,2,17}};
  if(p==47)expected={{1,1,1,1,1,42}};
  assert(bad==expected);
  for(auto&w:bad){int nodes=0;for(int mask=1;mask<63;mask++)if(mask&1){int sum=0;for(int j=0;j<6;j++)if(mask>>j&1)sum+=w[j];if(sum%p==0)nodes++;}int det=1;for(int x:w)det=mod(det*x);for(int x:w)cout<<x<<' ';cout<<"nodes="<<nodes<<" split="<<!roots[mod(-det)].empty()<<'\n';}cout<<flush;
 }
};
int main(){for(int p:{5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61})Census(p).run();}
