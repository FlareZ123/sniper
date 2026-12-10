#include <algorithm>
#include <array>
#include <cassert>
#include <functional>
#include <iostream>
#include <vector>
using namespace std;
constexpr int N=297, INF=1000000;
int f2[N+1],f3[N+1],f4[N+1];
using Profile=vector<int>;
vector<Profile> profiles[N+1];
int maxSlack[N+1];

int p[16],r[4],colorMask[16];
long long supportCases[20]{}, initialCases[20][N+1]{}, survivors[20][N+1]{};
void lower(const int* prev,int* out){
 fill(out,out+N+1,INF);out[0]=0;
 for(int m=1;m<=N;m++){
  int dp[N+1];fill(dp,dp+N+1,INF);dp[0]=0;
  for(int i=1;i<=m;i++)for(int n=i;n<=N-m;n++)dp[n]=min(dp[n],dp[n-i]+prev[i]);
  for(int n=m;n<=N;n++)out[n]=min(out[n],m+prev[m]+dp[n-m]);
 }
}
void profileRec(int e,int a,int left,int maxPart,int budget,Profile& P){
 if(a==0){if(left==0&&budget>=0){profiles[e].push_back(P);maxSlack[e]=max(maxSlack[e],budget);}return;}
 if(left<33*a||left>maxPart*a||budget<0)return;
 for(int i=(left+a-1)/a;i<=min(maxPart,left-33*(a-1));i++){
  int cost=f3[i]+(P.empty()?i:0);
  P.push_back(i);profileRec(e,a-1,left-i,i,budget-cost,P);P.pop_back();
 }
}
// Greedy lower bound on number of distinct projection slots for n tuples,
// given counts of all possible slots with each possible capacity.
int need(const int* caps,int n){int b=0;for(int c=5;c>=1;c--){int take=min(caps[c],(n+c-1)/c);b+=take;n-=take*c;if(n<=0)return b;}return INF;}
// Bound sum of 3 pair projections of a slice, using its literal legal palette.
int projectionBound(const vector<int> V[4],int skip,int z,int n){
 int b=0;
 for(int k=0;k<4;k++)if(k!=skip){
  int ix[2],u=0;for(int j=0;j<4;j++)if(j!=k&&j!=skip)ix[u++]=j;
  int caps[6]{};
  for(int x:V[ix[0]])if(x!=z)for(int y:V[ix[1]])if(y!=z&&x!=y){
   int c=r[k]-(colorMask[x]>>k&1)-(colorMask[y]>>k&1)-(colorMask[z]>>k&1);
   assert(c>=0&&c<=5);caps[c]++;
  }
  b+=need(caps,n);
 }
 return max(b,f3[n]);
}
// A necessary condition for some literal assignment of feasible sizes to colors.
bool sliceTest(const vector<int> V[4],int i,int e,int lo,int hi){
 for(auto P:profiles[e]){
  assert(P.size()==5);
  int pi=max(lo,P[0]);if(pi>hi)continue;
  sort(P.begin(),P.end());
  do{int s=0;for(int j=0;j<5;j++)s+=projectionBound(V,i,V[i][j],P[j]);if(s+pi<=e-1)return true;}while(next_permutation(P.begin(),P.end()));
 }
 return false;
}
void evaluate(int s){
 if(r[0]<2||r[0]>r[1]||r[1]>r[2]||r[2]>r[3]||r[3]!=5)return;
 int vol=1;for(int x:r)vol*=x;if(vol<294)return;
 supportCases[s]++;
 vector<int> V[4];int t=0;for(int m=1;m<16;m++)for(int j=0;j<p[m];j++,t++){colorMask[t]=m;for(int i=0;i<4;i++)if(m>>i&1)V[i].push_back(t);}
 assert(t==s);
 int caps[4][6]{};int total=0;
 for(int i=0;i<4;i++){
  int ix[3],u=0;for(int j=0;j<4;j++)if(i!=j)ix[u++]=j;
  for(int x:V[ix[0]])for(int y:V[ix[1]])if(x!=y)for(int z:V[ix[2]])if(z!=x&&z!=y){
   int c=r[i]-(colorMask[x]>>i&1)-(colorMask[y]>>i&1)-(colorMask[z]>>i&1);
   assert(c>=0&&c<=5);caps[i][c]++;if(i==0)total+=c;
  }
 }
 if(total<294)return;
 for(int e=294;e<=N&&e+s<=305;e++){
  if(total<e)continue;
  int sum=0,q[4];for(int i=0;i<4;i++){q[i]=need(caps[i],e);sum+=q[i];}
  if(sum>=e)continue;
  initialCases[s][e]++;
  bool ok=true;for(int i=0;i<4;i++)if(r[i]==5&&!sliceTest(V,i,e,q[i],e-1-(sum-q[i]))){ok=false;break;}
  if(ok){survivors[s][e]++;if(survivors[s][e]<=2){cout<<"survivor "<<s<<" "<<e<<" "<<sum<<" r=";for(int x:r)cout<<x<<",";cout<<" p=";for(int m=1;m<16;m++)cout<<p[m]<<",";cout<<"\n";}}
 }
}
void rec(int m,int s,int left){if(m==16){if(left==0)evaluate(s);return;}int lim=left;for(int i=0;i<4;i++)if(m>>i&1)lim=min(lim,5-r[i]);for(int i=0;i<=lim;i++){p[m]=i;for(int k=0;k<4;k++)if(m>>k&1)r[k]+=i;rec(m+1,s,left-i);for(int k=0;k<4;k++)if(m>>k&1)r[k]-=i;}}
int main(){
 for(int i=1;i<=N;i++){f2[i]=INF;for(int a=1;a<=i;a++)f2[i]=min(f2[i],a+(i+a-1)/a);}lower(f2,f3);lower(f3,f4);
 for(int i=1;i<=32;i++)assert(f3[i]>=i);for(int i=1;i<=288;i++)assert(f4[i]>=i);
 assert(f3[33]==32&&f4[289]==288&&f3[64]==48);
 for(int e=289;e<=N;e++){
  for(int a=5;a<=e/33;a++){Profile P;profileRec(e,a,e,e,e-1,P);}
  for(auto P:profiles[e])assert(P.size()==5);
  cout<<e<<": "<<profiles[e].size()<<" profiles, maximum slack "<<maxSlack[e]<<"\n";
  if(e<=293)for(auto P:profiles[e]){
   int slack=e-1-P[0];for(int x:P)slack-=f3[x];assert(count(P.begin(),P.end(),64)>slack&&P[3]>=62&&P[0]+slack<=66);
   if(e==289)assert((P==Profile{64,64,64,64,33}));
  }
 }
 for(int s=8;s<=11;s++){rec(1,s,s);cout<<"support "<<s<<" candidates "<<supportCases[s]<<"\n";for(int e=294;e<=N&&e+s<=305;e++)cout<<"  e="<<e<<" initial="<<initialCases[s][e]<<" final="<<survivors[s][e]<<"\n";}
 for(int s=8;s<=11;s++)for(int e=294;e<=N&&e+s<=305;e++)assert(survivors[s][e]==0);
}
