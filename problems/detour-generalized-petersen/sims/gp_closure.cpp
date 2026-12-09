#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using U=uint64_t;
int n,k,N,best[64],limit[64],remaining;U adj[64],full;unsigned long long calls;
void dfs(int v,U used,int len){
 ++calls;
 if(len>best[v]){if(len==limit[v])--remaining;best[v]=len;}
 if(!remaining)return;
 U options=adj[v]&~used;
 while(options&&remaining){int w=__builtin_ctzll(options);options&=options-1;dfs(w,used|(U(1)<<w),len+1);}
}
vector<vector<int>> matrix(int n_,int k_){
 n=n_;k=k_;N=2*n;assert(N<64);full=(U(1)<<N)-1;fill(adj,adj+N,0);calls=0;
 auto edge=[](int u,int v){adj[u]|=U(1)<<v;adj[v]|=U(1)<<u;};
 for(int i=0;i<n;i++){edge(i,(i+1)%n);edge(i,n+i);edge(n+i,n+(i+k)%n);}
 bool bip=n%2==0&&k%2==1;
 auto color=[](int v){return ((v%n)+(v>=n))%2;};
 vector<vector<int>> D(N,vector<int>(N));
 for(int s:{0,n}){
  fill(best,best+N,-1);remaining=0;
  for(int v=0;v<N;v++){limit[v]=v==s?0:(bip&&color(v)==color(s)?N-2:N-1);++remaining;}
  dfs(s,U(1)<<s,0);
  for(int i=0;i<n;i++)for(int v=0;v<N;v++)D[s+i][(v/n)*n+(v%n+i)%n]=best[v];
 }
 for(int u=0;u<N;u++)for(int v=0;v<N;v++)assert(D[u][v]==D[v][u]);
 return D;
}
U close(U S,const vector<vector<U>>&W){
 U done=0,rem=S;
 while(rem){int v=__builtin_ctzll(rem);U b=U(1)<<v;rem^=b;U a=done;while(a){int u=__builtin_ctzll(a);a&=a-1;rem|=W[u][v]&~(done|b);if((rem|done|b)==full)return full;}done|=b;}
 return done;
}
void run(int n_,int k_){
 auto D=matrix(n_,k_);bool bip=n%2==0&&k%2==1;
 auto color=[](int v){return ((v%n)+(v>=n))%2;};
 vector<vector<U>> W(N,vector<U>(N));
 for(int u=0;u<N;u++)for(int v=u+1;v<N;v++)for(int w=0;w<N;w++)if(D[w][u]==D[w][v]){W[u][v]|=U(1)<<w;W[v][u]|=U(1)<<w;}
 int bad=0;
 for(int u=0;u<N;u++)for(int v=u+1;v<N;v++){
  U s=(U(1)<<u)|(U(1)<<v),c=close(s,W);
  U want=(bip&&color(u)!=color(v))?s:full;
  if(c!=want){bad++;cerr<<"anomaly "<<n<<" "<<k<<" "<<u<<" "<<v<<" closure "<<c<<"\n";}
 }
 cout<<n<<" "<<k<<" anomalies "<<bad<<" calls "<<calls<<"\n"<<flush;
}
int main(int argc,char**argv){int maxn=argc>1?stoi(argv[1]):20;assert(maxn<32);for(int i=3;i<=maxn;i++)for(int j=1;2*j<i;j++)run(i,j);}
