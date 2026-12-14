// Two-slot conditional averaging separator. Every selected pair/triple
// is checked by exact prefix inequalities; double scores select rows only.
#include <algorithm>
#include <cassert>
#include <cmath>
#include <iostream>
#include <limits>
#include <numeric>
#include <vector>
using namespace std;
int m,r,N,s,n,M;vector<int>L,mul,ids,endsv,cap,tail;vector<double>x;vector<vector<int>>A;
struct Choice{double score;int u,v,rhs;};
Choice best;
void splitdfs(int j,int need,int code,int total){
 if(need<0||need>tail[j])return;
 if(j==m){int u=ids[1+code],v=ids[mul[1]+total-code];assert(u>=0&&u<s&&v>=0&&v<s);double score=2-x[u]-x[v];if(score<best.score)best={score,u,v,2};return;}
 for(int a=max(0,need-tail[j+1]);a<=min(cap[j],need);a++)splitdfs(j+1,need-a,code+a*mul[j],total);
}
Choice bestsplit(const vector<int>&a,int omit){
 int total=0;for(int j=2;j<m;j++)cap[j]=L[j]-a[j]-(j==omit);tail[m]=0;
 for(int j=m-1;j>=2;j--){assert(cap[j]>=0);tail[j]=tail[j+1]+cap[j];total+=cap[j]*mul[j];}assert(tail[2]==2*r-2);
 best={1e100,-1,-1,2};splitdfs(2,r-1,0,total);assert(best.u>=0);return best;
}
int robustpartner(const vector<int>&p,bool repeatA){
 vector<int>c(n+1);for(int t=0;t<=n;t++)c[t]=repeatA?t-2*p[t]:(t-p[t])/2;
 for(int t=n-1;t>=0;t--)c[t]=min(c[t],c[t+1]);if(c[0]<0||c[n]<r)return -1;
 int count=0,code=0;for(int j=0;j<m;j++){int b=0;while(b<L[j]&&count<r&&count+1<=c[endsv[j]+b+1]){b++;count++;}code+=b*mul[j];}
 if(count!=r)return -1;return ids[code];
}
bool validpair(const vector<int>&p,int u,bool repeatA){int count=0;for(int j=0;j<m;j++)for(int k=1;k<=L[j];k++){count+=k<=A[u][j];int t=endsv[j]+k;if((repeatA?2*p[t]+count:p[t]+2*count)>t)return false;}return count==r;}
bool validtriple(const vector<int>&p,int u,int v){int slack=0;for(int j=0;j<m;j++){int b=A[u][j],c=A[v][j],a=p[endsv[j+1]]-p[endsv[j]];if(b+c>L[j])return false;for(int k=1;k<=L[j];k++)if(p[endsv[j]+k]-p[endsv[j]]+min(k,b+c)>slack+k)return false;slack+=L[j]-a-b-c;if(slack<0)return false;}return true;}
int main(){cin>>r>>m>>N>>s;L.resize(m);mul.resize(m);endsv.resize(m+1);M=1;for(int j=0;j<m;j++){cin>>L[j];assert(L[j]==1||L[j]==2);mul[j]=M;M*=L[j]+1;endsv[j+1]=endsv[j]+L[j];}n=endsv[m];assert(n==3*r+1&&L[0]==1&&L[1]==1);ids.assign(M,-1);x.resize(N);A.resize(N,vector<int>(m));
 for(int i=0;i<N;i++){int code=0;for(int j=0;j<m;j++){cin>>A[i][j];code+=A[i][j]*mul[j];}cin>>x[i];ids[code]=i;}
 cap.resize(m);tail.resize(m+1);vector<int>coeff(N),touched,p(n+1),orient(m);long long rows=0,original=0,pairs=0,triples=0,forbidden=0,nnz=0;double maxv=0;for(int i=0;i<N;i++){
  const auto&a=A[i];vector<int>single;for(int j=0;j<m;j++)if(L[j]==2&&a[j]==1)single.push_back(j);int W=1<<single.size();original+=W;
  vector<Choice>prefixBest(m,{1e100,-1,-1,2});if(i>=s){Choice z={1e100,-1,-1,2};for(int j=2;j<m;j++){if(L[j]>a[j]){Choice q=bestsplit(a,j);if(q.score<z.score)z=q;}prefixBest[j]=z;}}
  touched.clear();auto add=[&](int j,int v){if(j<0)return;if(!coeff[j])touched.push_back(j);coeff[j]+=v;};add(i,W);int rhs=0;
  for(int mask=0;mask<W;mask++){
   fill(orient.begin(),orient.end(),0);for(int k=0;k<(int)single.size();k++)orient[single[k]]=(mask>>k)&1;
   p[0]=0;bool allowed=false;int critical=m-1;bool seen=false;
   for(int j=0;j<m;j++){if(i>=s&&!seen&&L[j]==2&&a[j]==1&&orient[j]==0){critical=j;seen=true;}for(int k=1;k<=L[j];k++){int bit=a[j]==L[j]||(a[j]==1&&L[j]==2&&k==1+orient[j]);int t=endsv[j]+k;p[t]=p[t-1]+bit;allowed|=3*p[t]>t;}}
   assert(p[n]==r);if(!allowed){forbidden++;continue;}
   Choice q=i<s?Choice{1,-1,-1,1}:prefixBest[critical];assert(q.rhs==1||validtriple(p,q.u,q.v));
   for(bool repeatA:{false,true}){int u=robustpartner(p,repeatA);if(u>=0&&(u<s)!=(i<s)){assert(validpair(p,u,repeatA));double score=1-x[u];if(score<q.score){q={score,u,-1,1};}}}
   if(q.u>=0){if(q.v<0)pairs++;else triples++;}add(q.u,1);add(q.v,1);rhs+=q.rhs;
  }
  double lhs=0;int g=rhs;for(int j:touched){lhs+=coeff[j]*x[j];g=gcd(g,coeff[j]);}double vio=(lhs-rhs)/W;maxv=max(maxv,vio);
  if(vio>1e-8){sort(touched.begin(),touched.end());cout<<rhs/g<<' '<<touched.size();for(int j:touched)cout<<' '<<j<<' '<<coeff[j]/g;cout<<'\n';rows++;nnz+=touched.size();}
  for(int j:touched)coeff[j]=0;
 }cerr<<"mixed rows "<<rows<<" nnz "<<nnz<<" max violation "<<maxv<<" original "<<original<<" pair choices "<<pairs<<" triple choices "<<triples<<" forbidden "<<forbidden<<'\n';}
