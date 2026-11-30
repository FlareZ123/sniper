#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <numeric>
#include <vector>
using namespace std;
using Mask=uint64_t;
struct Instance {
 int u,h,K,nc,m; vector<int> sets,cnt,rem; vector<Mask> omission,adj;
 long long checked=0; int best=1000;
 Instance(int u_, vector<int> s, int k):u(u_),h(s.size()),K(k),nc(2*u+1),sets(s) {
  cnt.assign(nc,K+1); omission.assign(nc,0);
  auto group=[&](int size,Mask om){int t=cnt.size();cnt.push_back(size); for(int c=0;c<nc;c++) if(om>>c&1)omission[c]|=Mask(1)<<t; return t;};
  Mask low=(Mask(1)<<(u+1))-1; group(K+2,low);
  for(int j=0;j<h;j++){Mask z=1;for(int a=0;a<u;a++)if(!(sets[j]>>a&1))z|=Mask(1)<<(a+1);group(1,z);}
  for(int a=0;a<u;a++)group(K+1,(low&~(Mask(1)<<(a+1)))|(Mask(1)<<(u+1+a)));
  for(int a=0;a<u;a++){int d=K+1;for(int s:sets)d+=(s>>a)&1;group(d,Mask(1)<<(a+1));}
  m=K+2+h+u*(K+1);
  for(int a=0;a<u;a++)group(m,Mask(1)<<(u+1+a));
  int t=cnt.size(); assert(t<64); adj.assign(t,0);
  for(int c=0;c<nc;c++){adj[c]=(Mask(1)<<nc)-1;for(int j=nc;j<t;j++)if(!(omission[c]>>j&1)){adj[c]|=Mask(1)<<j;adj[j]|=Mask(1)<<c;}}
  rem=cnt;
 }
 int sum(Mask b){int z=0;while(b){int j=__builtin_ctzll(b);z+=rem[j];b&=b-1;}return z;}
 bool strong_at_most(int g){
  int t=rem.size();vector<int> deg(t);vector<Mask> cover(t);Mask present=0;
  for(int j=0;j<t;j++)if(rem[j]){present|=Mask(1)<<j;deg[j]=sum(adj[j])-(j<nc);}
  for(int j=0;j<t;j++)if(rem[j]){Mask b=adj[j]&present;while(b){int i=__builtin_ctzll(b);if(deg[j]>=deg[i])cover[j]|=Mask(1)<<i;b&=b-1;}}
  if(!present)return true;
  for(int j=0;j<t;j++)if(rem[j]){Mask a=cover[j];if(rem[j]==1)a|=Mask(1)<<j;if((a&present)==present)return true;}
  if(g==1)return false;
  for(int j=0;j<t;j++)if(rem[j])for(int i=j;i<t;i++)if(rem[i]&&(i!=j||rem[j]>=2)){
    Mask a=cover[j]|cover[i];if(i==j){if(rem[j]==2)a|=Mask(1)<<j;}else{if(rem[j]==1)a|=Mask(1)<<j;if(rem[i]==1)a|=Mask(1)<<i;}if((a&present)==present)return true;
  }
  return false;
 }
 void test(int cost){
  ++checked;assert(!strong_at_most(1));bool actual=strong_at_most(2);int b=sum(omission[0]);bool predicted=false;for(int a=1;a<=u;a++)if(sum(omission[a])<=b)predicted=true;
  assert(actual==predicted);if(!actual)best=min(best,cost);
 }
 void enumerate(int j,int left,int cost){if(j==(int)cnt.size()){test(cost);return;}int lim=min(cnt[j],left);for(int x=0;x<=lim;x++){rem[j]=cnt[j]-x;enumerate(j+1,left-x,cost+x);}rem[j]=cnt[j];}
 int tau(){int r=1000;for(int x=0;x<(1<<h);x++){int union_=0;for(int i=0;i<h;i++)if(x>>i&1)union_|=sets[i];if(union_==(1<<u)-1)r=min(r,__builtin_popcount((unsigned)x));}return r;}
};
int main(){long long inputs=0,patterns=0;for(int u=1;u<=3;u++){int maxs=(1<<u)-1;for(int f=1;f<(1<<maxs);f++){vector<int>s;int union_=0;for(int j=1;j<=maxs;j++)if(f>>(j-1)&1){s.push_back(j);union_|=j;}if(union_!=maxs)continue;for(int k=1;k<=min(3,(int)s.size());k++){Instance I(u,s,k);I.enumerate(0,k,0);int expected=I.tau();assert(I.best==(expected<=k?expected:1000));inputs++;patterns+=I.checked;}}}cout<<"PASS "<<inputs<<" instances, "<<patterns<<" exact deletion-count vectors\n";}
