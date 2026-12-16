#include <algorithm>
#include <array>
#include <cmath>
#include <iostream>
#include <vector>
using namespace std;
int m,r,N,s,K; vector<int>L,mul,ids; vector<double>x; vector<vector<int>>A;
struct Top { double v; int a,b; };
vector<Top> best;
vector<int> cap,tail;
void dfs(int j,int need,int code,int total){
 if(need<0||need>tail[j])return;
 if(j==m){
  int u=ids[1+code],v=ids[mul[1]+total-code];
  if(u<0||v<0||u>=s||v>=s)abort();
  double z=x[u]+x[v];
  if(best.size()<(size_t)K || z>best.back().v+1e-12){
   best.push_back({z,u,v});sort(best.begin(),best.end(),[](auto p,auto q){return p.v>q.v;});if(best.size()>(size_t)K)best.pop_back();
  }
  return;
 }
 for(int a=max(0,need-tail[j+1]);a<=min(cap[j],need);a++)dfs(j+1,need-a,code+a*mul[j],total);
}
int main(){cin>>r>>m>>N>>s>>K;L.resize(m);mul.resize(m);int M=1;for(int j=0;j<m;j++){cin>>L[j];mul[j]=M;M*=L[j]+1;}ids.assign(M,-1);x.resize(N);A.resize(N,vector<int>(m));
 for(int i=0;i<N;i++){int code=0;for(int j=0;j<m;j++){cin>>A[i][j];code+=A[i][j]*mul[j];}cin>>x[i];ids[code]=i;}
 cap.resize(m);tail.resize(m+1);long long rows=0;double maxv=0;for(int i=s;i<N;i++){int total=0;for(int j=2;j<m;j++)cap[j]=L[j]-A[i][j];for(int j=m-1;j>=2;j--)if(cap[j]){cap[j]--;break;}
 tail[m]=0;for(int j=m-1;j>=2;j--){tail[j]=tail[j+1]+cap[j];total+=cap[j]*mul[j];}if(tail[2]!=2*r-2)abort();best.clear();dfs(2,r-1,0,total);
 for(auto b:best){double v=b.v+x[i]-2;maxv=max(maxv,v);if(v>1e-7){cout<<i<<' '<<b.a<<' '<<b.b<<'\n';rows++;}}
 }cerr<<"separation rows "<<rows<<" max violation "<<maxv<<'\n';}
