// Independent diagnostic for the saturation equality and matching-band lemmas.
// Build: g++ -O3 -std=c++17 complexity_saturation_agent1.cpp -o /tmp/sat
// Run: for n in 4 5 6 7 8 9 10; do /tmp/sat "$n" | head -1; done
// Exact enumeration; not used in the analytic proof.
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <algorithm>
#include <map>
#include <array>
using namespace std;
int a[14][14],n,m[14][14];uint64_t assoc=0,nodes=0,sat=0;vector<pair<int,int>> cells;
map<array<int,4>,uint64_t> hist;
uint64_t top_nontriv=0; int max_firstrow=0;
bool rowok(int r){for(int i=1;i<=r;i++)for(int j=max(i,r);j<n;j++)for(int k=j;k<n;k++){
 int x=a[a[i][j]][k];if(x!=a[a[i][k]][j])return false;
 if(j==r&&x!=a[a[j][k]][i])return false;
 }return true;}
void check(){
 for(int i=0;i<=n;i++)for(int j=0;j<=n;j++)m[i][j]=n-a[n-i][n-j];
 int k=1;
 for(int t=1;t<=n;t++){
  int dp[14];fill(dp,dp+14,-1);dp[0]=0;
  for(int s=0;s<=n;s++)if(dp[s]>=0)for(int x=t;x<=n;x++){
    int z=m[s][x];if(m[z][t]>z){assert(z>s);dp[z]=max(dp[z],dp[s]+1);k=max(k,dp[z]+1);}
  }
 }
 if(k<4)return;
 int e=1;while(m[e][1]>e)e=m[e][1];
 vector<int>B,P,Q,R,F;bool fixed[14]={},gen[14]={},pairout[14]={};
 for(int r=1;r<=n;r++)if(m[e][r]==r){fixed[r]=1;F.push_back(r);}
 for(int r=1;r<=n;r++)if(!fixed[r]){
  bool indecomp=true;for(int x=1;x<r;x++)for(int y=x;y<r;y++)if(m[x][y]==r)indecomp=false;
  if(indecomp){gen[r]=1;B.push_back(r);}
 }
 for(int x:B)for(int y:B)pairout[m[x][y]]=1;
 for(int r=1;r<=n;r++)if(fixed[r])R.push_back(r);else if(!gen[r]){if(pairout[r]){P.push_back(r);R.push_back(r);}else Q.push_back(r);}
 int v=0;for(size_t i=0;i+1<R.size();i++)if(!fixed[R[i]]){for(int x:B)if(m[R[i]][x]!=m[R[i+1]][x]){v++;break;}}
 assert(k<=v+(int)F.size()+(int)Q.size()+2);
 if(k!=v+(int)F.size()+(int)Q.size()+2)return;
 sat++;assert(F.size()==1&&F[0]==n);int pw[14]={};pw[1]=1;for(int j=2;j<=k;j++){pw[j]=m[pw[j-1]][1];assert(pw[j]>pw[j-1]);}assert(pw[k]==n);
 bool inQ[14]={};for(int r:Q){bool found=false;for(int j=3;j<k;j++)if(pw[j]==r){found=true;inQ[j]=true;}assert(found);}
 int cl[14]={};for(int r:R){int found=0;for(int j=2;j<k;j++){bool same=true;for(int t=1;t<=n;t++)if(m[r][t]!=m[pw[j]][t])same=false;if(same){assert(!found);found=j;}}assert(found&&!inQ[found]);cl[r]=found;}
 for(int r:Q){for(int j=3;j<k;j++)if(pw[j]==r)cl[r]=j;}
 assert(cl[n]==k-1&&pairout[pw[k-1]]);
 int w[14]={};for(int x:B){w[x]=cl[m[1][x]];assert(w[x]>=2);}
 for(int x:B)for(int y:B){int j=min(k-1,w[x]+w[y]-2);assert(cl[m[x][y]]==j);}
 for(int x:B)for(int r=1;r<=n;r++)if(cl[r])assert(m[x][r]==pw[min(k,cl[r]+w[x]-1)]);
 for(int r=1;r<=n;r++)if(cl[r])for(int s=1;s<=n;s++)if(cl[s])assert(m[r][s]==pw[min(k,cl[r]+cl[s])]);
 for(int x:B)for(int y:B)if(x<pw[2]&&y<pw[2]&&k>=5)assert(m[x][y]<n);
 if(k>=5){
  // Assign each potentially variable pair its permitted band; verify the
  // matching property at type level, including the terminal upper band.
  int ty[14]={},wt[14]={},sg[14]={};
  for(int x:B){wt[x]=w[x]-1;if(wt[x]>=2){assert(x>pw[wt[x]-1]&&x!=pw[wt[x]]);sg[x]=x<pw[wt[x]]?-1:1;}ty[x]=wt[x]==1?0:2*(wt[x]-2)+1+(sg[x]>0);}
  map<pair<int,int>,int> partner;
  for(int x:B)for(int y:B){int j=wt[x]+wt[y],o=m[x][y],band=-1;
   if(j<=k-1){assert(cl[o]==j);if(sg[x]*sg[y]==-1)assert(o==pw[j]);else {bool lower=sg[x]<0||sg[y]<0;if(lower)assert(o<=pw[j]);else assert(o>=pw[j]);band=2*j+!lower;}}
   else if(sg[x]>0||sg[y]>0||j>=k+1){assert(o==n);}
   else {assert(j==k&&sg[x]<0&&sg[y]<0&&o>=pw[k-1]);band=2*(k-1)+1;}
   if(band>=0){auto key=make_pair(band,ty[x]);auto [it,newkey]=partner.emplace(key,ty[y]);assert(newkey||it->second==ty[y]);}
  }
 }
 int vals=0,last=-1;for(int x:B)if(m[1][x]!=last){last=m[1][x];vals++;}
 bool top=pairout[n];hist[{k,(int)Q.size(),v,top}]++;if(k>=5&&top){top_nontriv++;max_firstrow=max(max_firstrow,vals);}
}
void go(size_t p){if(p==cells.size()){assoc++;check();return;}auto [i,j]=cells[p];int lo=max(a[i-1][j],a[i][j-1]);for(int x=lo;x<=i;x++){a[i][j]=a[j][i]=x;nodes++;if(j!=n-1||rowok(i))go(p+1);}}
int main(int argc,char**argv){n=argc>1?stoi(argv[1]):9;assert(n>=1&&n<=12);for(int i=0;i<=n;i++)a[i][n]=a[n][i]=i;for(int i=1;i<n;i++)for(int j=i;j<n;j++)cells.emplace_back(i,j);go(0);cout<<"n="<<n<<" monoids="<<assoc<<" nodes="<<nodes<<" equality="<<sat<<" top_k5="<<top_nontriv<<" max_firstrow_values="<<max_firstrow<<'\n';for(auto [t,c]:hist)cout<<"k="<<t[0]<<" q="<<t[1]<<" v="<<t[2]<<" top="<<t[3]<<" count="<<c<<'\n';}

/*
Exact run 2026-12-02:
n=4 monoids=22 nodes=68 equality=0 top_k5=0 max_firstrow_values=0
n=5 monoids=94 nodes=431 equality=3 top_k5=0 max_firstrow_values=0
n=6 monoids=451 nodes=3088 equality=23 top_k5=2 max_firstrow_values=2
n=7 monoids=2386 nodes=24644 equality=142 top_k5=26 max_firstrow_values=3
n=8 monoids=13775 nodes=216972 equality=865 top_k5=183 max_firstrow_values=4
n=9 monoids=86417 nodes=2104605 equality=5555 top_k5=1208 max_firstrow_values=4
n=10 monoids=590489 nodes=22624622 equality=39596 top_k5=7856 max_firstrow_values=5
Total 693634 monoids; 46184 equality cases (stronger saturation arch=v+f+q+2,
k>=4; no duplicate-removal hypothesis), all assertions pass. In particular
top output can occur in equality k>=5; a blanket absent-top assertion would
be false. The analytic entropy/matching argument handles these cases.
*/
