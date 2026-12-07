#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <algorithm>
#include <vector>
using namespace std;
using Mask=unsigned;
int n, target, all, a[16], minD[16];
uint64_t nodes[16], leaves, bad;
int pc(unsigned x){return __builtin_popcount(x);}
int lowbit(unsigned x){return __builtin_ctz(x);}
// All unprocessed vertices remain sorted by their adjacency signatures to the prefix.
int sig(int v,int i){return a[v]&((1u<<i)-1);}
int known_score(int i, int m){
 int sum=0, req=0;
 for(int v=0;v<n;v++){
   unsigned near=a[v];
   for(unsigned z=a[v];z;z&=z-1)near|=a[lowbit(z)];
   near&=~(1u<<v);
   int dv=pc(a[v]), q=pc(near);
   int dmin=(v<i?dv:max(dv,minD[v]));
   if(v>=i)req+=dmin-dv;
   // A proper closed neighborhood in a connected graph has a second neighbor.
   int qmin=(dmin<n-1?dmin+1:dmin);
   sum+=max(q,qmin);
 }
 int mmin=max(n-1,m+(req+1)/2);
 return mmin+max(2*n-3,(sum+1)/2);
}
bool possible(int i){
 unsigned future=all&~((1u<<i)-1);
 for(int v=0;v<i;v++){
  unsigned reach=a[v]|(1u<<v);
  for(int step=0;step<2;step++){
   unsigned more=reach;
   for(unsigned z=reach;z;z&=z-1){int u=lowbit(z);more|=a[u];if(u>=i)more|=future;}
   reach=more;
  }
  if(reach!=(unsigned)all)return false;
 }
 return true;
}
void dfs(int i,int m);
void choose(int i,int m,const vector<pair<int,int>>& cells,int j,unsigned mask){
 if(j<(int)cells.size()){
  auto [l,r]=cells[j];
  for(int k=0;k<=r-l;k++) choose(i,m,cells,j+1,mask|(((1u<<k)-1)<<l));
  return;
 }
 int d=pc(a[i])+pc(mask);
 if(d<minD[i])return;
 if(2*(m+pc(mask))>=target)return;
 int old[16];
 for(int v=i+1;v<n;v++){old[v]=minD[v];if(sig(v,i)==sig(i,i))minD[v]=max(minD[v],d);}
 a[i]|=mask;
 for(unsigned z=mask;z;z&=z-1)a[lowbit(z)]|=1u<<i;
 dfs(i+1,m+pc(mask));
 for(unsigned z=mask;z;z&=z-1)a[lowbit(z)]&=~(1u<<i);
 a[i]&=~mask;
 for(int v=i+1;v<n;v++)minD[v]=old[v];
}
void dfs(int i,int m){
 nodes[i]++;
 if(known_score(i,m)>=target||!possible(i))return;
 if(i==n){
  leaves++;
  // Score lower bound is exact for connected diameter<=3 full graph, but must check actual.
  int near=0;
  for(int v=0;v<n;v++){unsigned s=a[v];for(unsigned z=a[v];z;z&=z-1)s|=a[lowbit(z)];near+=pc(s&~(1u<<v));}
  if(m+near/2<target){bad++;cerr<<"BAD n="<<n<<" score="<<m+near/2<<" adj:";for(int v=0;v<n;v++)cerr<<" "<<a[v];cerr<<"\n";}
  return;
 }
 vector<pair<int,int>> cells;
 for(int l=i+1;l<n;){int r=l+1;while(r<n&&sig(r,i)==sig(l,i))r++;cells.emplace_back(l,r);l=r;}
 choose(i,m,cells,0,0);
}
int main(int argc,char**argv){if(argc<2)return 2;n=atoi(argv[1]);if(n<4||n>15)return 2;all=(1<<n)-1;target=1000000;for(int c=2;c<=n/2;c++){int q=n/c,r=n%c;target=min(target,c*(n-1)+c*q*(q-1)/2+r*q);}if(argc>2)target=atoi(argv[2]);for(int i=0;i<n;i++)minD[i]=1;dfs(0,0);cout<<"n="<<n<<" target="<<target<<" bad="<<bad<<" nodes:";for(int i=0;i<=n;i++)cout<<" "<<nodes[i];cout<<"\n";return bad>0;}
