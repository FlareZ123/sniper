#include <cassert>
#include <array>
#include <vector>
#include <iostream>
#include <set>
#include <cstdint>
#include <algorithm>
using namespace std;
struct Ring {
 int N,J,M;
 vector<pair<int,int>> bas,F,G,T;
 Ring(int n,int j,int f,int g,int t):N(n),J(j),M(1<<(n+j)) {
   for(int i=0;i<N;i++)bas.push_back({i,0});
   for(int i=0;i<J;i++)bas.push_back({i,1});
   vector<pair<int,int>> opts;
   for(int i=1;i<N;i++)opts.push_back({i,0});
   for(int i=1;i<J;i++)opts.push_back({i,1});
   for(int k=0;k<(int)opts.size();k++)if(f>>k&1)F.push_back(opts[k]);
   opts.clear();
   for(int i=0;i<N;i++)opts.push_back({i,0});
   for(int i=0;i<J;i++)opts.push_back({i,1});
   for(int k=0;k<(int)opts.size();k++)if(g>>k&1)G.push_back(opts[k]);
   for(int i=J;i<N;i++)if(t>>(i-J)&1)T.push_back({i-J,0});
 }
 int normal(int c[8][3]) const {
   int ans=0;
   for(int i=0;i<N;i++)for(int j=2;j>=0;j--){
     int a=c[i][j];if(!a)continue;
     if(j==2){for(auto [k,l]:G)if(i+k<N)c[i+k][l]+=a;continue;}
     if(j==1 && i>=J){for(auto [k,l]:T)if(i+k<N)c[i+k][0]+=a;continue;}
     if(a&1)ans|=1<<(j?N+i:i);
     for(auto [k,l]:F)if(i+k<N)c[i+k][j+l]+=a/2;
   }
   return ans;
 }
 int add(int a,int b) const {
   int c[8][3]={};
   for(int i=0;i<N+J;i++){auto [k,l]=bas[i];c[k][l]=((a>>i)&1)+((b>>i)&1);}
   return normal(c);
 }
 int mul(int a,int b) const {
   int c[8][3]={};
   for(int i=0;i<N+J;i++)if(a>>i&1)for(int j=0;j<N+J;j++)if(b>>j&1){auto [k,l]=bas[i];auto [k2,l2]=bas[j];if(k+k2<N)c[k+k2][l+l2]++;}
   return normal(c);
 }
};
// A graph on at most 128 square labels. Check triangle-free and odd by direct lists.
bool bad(const vector<vector<int>>& adj){
 int n=adj.size(); bool a[128][128]={};
 for(int i=0;i<n;i++)for(int j:adj[i])a[i][j]=true;
 for(int i=0;i<n;i++)for(int j:adj[i])for(int k:adj[j])if(a[i][k])return false;
 int col[128];fill(col,col+n,-1);bool odd=false;
 for(int i=0;i<n;i++)if(col[i]<0){col[i]=0;vector<int>s={i};while(!s.empty()){int u=s.back();s.pop_back();for(int v:adj[u])if(col[v]<0){col[v]=col[u]^1;s.push_back(v);}else if(col[v]==col[u])odd=true;}}
 return odd;
}
int main(){uint64_t total=0,cosets=0,fail=0;for(int N=1;N<=5;N++)for(int J=1;J<=N && N+J<=6;J++){
 uint64_t nt=0,nc=0,nf=0;
 int nfpar=1<<(N+J-2),ngpar=1<<(N+J),ntpar=1<<(N-J);
 for(int f=0;f<nfpar;f++)for(int g=0;g<ngpar;g++)for(int t=0;t<ntpar;t++){
  if(J<N && (g&1) && ((g>>N)&1))continue;
  Ring R(N,J,f,g,t); nt++;
  vector<pair<int,int>> sq; for(int a=0;a<R.M;a++)sq.push_back({R.mul(a,a),(a>>N)&1}); sort(sq.begin(),sq.end());sq.erase(unique(sq.begin(),sq.end()),sq.end());
  int s=sq.size();vector<vector<int>> prod(s,vector<int>(s));for(int i=0;i<s;i++)for(int j=0;j<s;j++)prod[i][j]=R.mul(sq[i].first,sq[j].first);
  vector<int> ks={0},qs={0};for(int k=1;k<R.M;k++)if(R.mul(N==1?0:2,k)==0){qs.push_back(k);if(R.mul(1<<N,k)!=0 && R.add(k,k)==0)ks.push_back(k);}
  for(int q:qs){vector<vector<int>> P=prod;for(int i=0;i<s;i++)for(int j=0;j<s;j++)if(sq[i].second&&sq[j].second)P[i][j]=R.add(P[i][j],q);
  for(int k:ks){bool seen[128]={}; for(int c=1;c<R.M;c++)if(!seen[c]){
   int d=R.add(c,k); seen[c]=seen[d]=true;if(d==0|| (k!=0&&R.add(d,k)!=c))continue;
   bool loop=false;for(int i=0;i<s;i++)if(P[i][i]==c||P[i][i]==d){loop=true;break;}if(loop)continue;
   vector<vector<int>> adj(s);bool edge=false;
   for(int i=0;i<s;i++)for(int j=i+1;j<s;j++)if(P[i][j]==c||P[i][j]==d){adj[i].push_back(j);adj[j].push_back(i);edge=true;}
   if(!edge)continue;nc++;
   if(bad(adj)){nf++; if(nf<=100)cout<<"candidate "<<N<<' '<<J<<' '<<f<<' '<<g<<' '<<t<<' '<<k<<' '<<q<<' '<<c<<" sq="<<s<<endl;}
  }}}
 }
 cout<<N<<','<<J<<" rings="<<nt<<" cosets="<<nc<<" bad="<<nf<<endl; total+=nt;cosets+=nc;fail+=nf;
 }cout<<"total "<<total<<" cosets "<<cosets<<" bad "<<fail<<endl;
 assert(total==18588 && cosets==2659332 && fail==0);
}
