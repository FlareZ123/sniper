// Exact maximum NN tour for graphs of order n with T>=2n-4.
// Skeleton consists of cyclic blocks, paths joining them, and start spine;
// off-skeleton rooted trees collapse to leaf tasks, adding fixed round-trip cost.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using Edge=pair<int,int>;
struct Solver {
 int n,k,start,save,b[24],par[24],dist[24][24],eff[24][24],grp[24],full;
 vector<int> val; vector<uint32_t> seen; uint32_t stamp=0;
 long long configs=0,states=0; int best=-1; vector<int> witness; vector<Edge> bestE; int bestRoot=-1;
 Solver(int n):n(n),val((size_t)(1<<n)*n),seen((size_t)(1<<n)*n) {assert(n<=20);}
 int dp(int mask,int v) {
   if(!mask)return dist[v][start]; size_t ix=(size_t)mask*n+v;
   if(seen[ix]==stamp)return val[ix];seen[ix]=stamp;states++;
   int q=n+1,r=-1;
   for(int a=mask;a;a&=a-1){int w=__builtin_ctz((unsigned)a);q=min(q,eff[v][w]);}
   for(int a=mask;a;a&=a-1){int w=__builtin_ctz((unsigned)a);
      if(eff[v][w]!=q)continue;
      if(w>=k && (mask&grp[w])!=(1<<w) && ((mask&grp[w])&-(mask&grp[w]))!=(1<<w))continue;
      r=max(r,dist[v][par[w]]+dp(mask^(1<<w),par[w]));
   }
   assert(r>=0);return val[ix]=r;
 }
 void test(const vector<Edge>&E){
   configs++;++stamp;assert(stamp);int z=k;
   for(int u=0;u<k;u++){par[u]=u;grp[u]=0;int mask=0;for(int j=0;j<b[u];j++){par[z]=u;mask|=1<<z++;}for(int a=mask;a;a&=a-1)grp[__builtin_ctz((unsigned)a)]=mask;}
   assert(z==n);for(int u=0;u<k;u++)for(int w=0;w<n;w++)eff[u][w]=dist[u][par[w]]+(w>=k);
   int W=2*(n-k)+dp(((1<<n)-1)^(1<<start),start);
   if(W>best){best=W;bestE=E;bestRoot=start;witness.assign(b,b+k);}
 }
 void distribute(int i,int rem,const vector<Edge>&E){if(i==k-1){b[i]=rem;test(E);return;}for(int j=0;j<=rem;j++){b[i]=j;distribute(i+1,rem-j,E);}}
 void skeleton(int K,int root,const vector<Edge>&E){k=K;start=root;for(int u=0;u<k;u++)for(int v=0;v<k;v++)dist[u][v]=(u==v?0:n+1);for(auto [u,v]:E)dist[u][v]=dist[v][u]=1;for(int w=0;w<k;w++)for(int u=0;u<k;u++)for(int v=0;v<k;v++)dist[u][v]=min(dist[u][v],dist[u][w]+dist[w][v]);distribute(0,n-k,E);}
 void core(int K,vector<Edge> E,vector<int> reps){for(int s=0;K+s<=n;s++){for(int x:reps){auto F=E;int v=x;for(int j=0;j<s;j++){F.emplace_back(v,K+j);v=K+j;}skeleton(K+s,v,F);}}}
 void summary(const char* type){cout<<type<<" max "<<best<<" configurations "<<configs<<" states "<<states<<" root "<<bestRoot<<" skeleton";for(auto [u,v]:bestE)cout<<" "<<u<<","<<v;cout<<" leaves";for(int b:witness)cout<<" "<<b;cout<<endl;}
 void reset(){configs=states=0;best=-1;witness.clear();bestE.clear();}
};
int main(int argc,char**argv){assert(argc==2);int n=stoi(argv[1]);assert(n>=4&&n<=20);Solver s(n);
 s.core(3,{{0,1},{1,2},{2,0}},{0});s.summary("saving1");s.reset();
 // Single circumference-four block: K2,m, optional center edge, and K4.
 for(int m=2;m+2<=n;m++){vector<Edge>E;for(int u=2;u<m+2;u++){E.emplace_back(0,u);E.emplace_back(1,u);}s.core(m+2,E,m==2?vector<int>{0}:vector<int>{0,2});E.emplace_back(0,1);s.core(m+2,E,{0,2});}
 s.core(4,{{0,1},{0,2},{0,3},{1,2},{1,3},{2,3}},{0});
 s.summary("saving2-single");s.reset();
 // Two triangles share one vertex (length zero), or joined by a path of length ell.
 for(int ell=0;ell+5<=n;ell++){vector<Edge>E={{0,ell+1},{0,ell+2},{ell+1,ell+2},{ell,ell+3},{ell,ell+4},{ell+3,ell+4}};for(int i=0;i<ell;i++)E.emplace_back(i,i+1);vector<int> reps={ell+1};for(int i=0;i<=ell/2;i++)reps.push_back(i);s.core(ell+5,E,reps);}
 s.summary("saving2-double");
}
