#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
#include <fstream>
#include <vector>
#include <algorithm>
using namespace std;
#ifndef ORDER
#define ORDER 9
#endif
constexpr int N=ORDER,L=1<<N;
using Adj=array<unsigned,N>;
thread_local Adj a;
unsigned reach(unsigned s){unsigned r=s;while(s){int u=countr_zero(s);s&=s-1;unsigned t=a[u]&~r;s|=t;r|=t;}return r;}
struct Result{int diameter,dp;unsigned witness;array<array<int,N>,N> dist;array<array<unsigned,N>,N> covers;};
Result solve(){Result out{};out.dp=2;array<unsigned,L> end{};
 // Reachability by visited vertex set, and union of all maximum-path supports.
 for(int u=0;u<N;u++){
  fill(end.begin(),end.end(),0);end[1<<u]=1<<u;
  for(int m=1<<u;m<L;m++)if(end[m]){int k=popcount((unsigned)m)-1;unsigned v=end[m];while(v){int j=countr_zero(v);v&=v-1;
   if(k>out.dist[u][j]){out.dist[u][j]=k;out.covers[u][j]=m;}else if(k==out.dist[u][j])out.covers[u][j]|=m;
   unsigned w=a[j]&~m;while(w){unsigned bit=w&-w;w-=bit;end[m|bit]|=bit;}
  }}
  for(int v=0;v<N;v++)out.diameter=max(out.diameter,out.dist[u][v]);
 }
 // An independent set of at least three is DP exactly when every pair's
 // maximum-support union meets the set only at the two endpoints.
 for(unsigned m=1;m<L;m++){
  int k=popcount(m);if(k<=out.dp)continue;bool good=true;
  for(unsigned s=m;s&&good;){int u=countr_zero(s);s&=s-1;if(a[u]&m){good=false;break;}
   for(unsigned t=s;t;){int v=countr_zero(t);t&=t-1;if(out.covers[u][v]&(m^((1u<<u)|(1u<<v)))){good=false;break;}}
  }if(good){out.dp=k;out.witness=m;}
 }
 return out;
}
void print(const Result&r){cout<<"FOUND N="<<N<<" D="<<r.diameter<<" dp="<<r.dp<<" S="<<r.witness<<"\n";for(int u=0;u<N;u++)cout<<a[u]<<' ';cout<<"\n";for(int u=0;u<N;u++)if(r.witness>>u&1)for(int v=u+1;v<N;v++)if(r.witness>>v&1)cout<<u<<' '<<v<<' '<<r.dist[u][v]<<' '<<r.covers[u][v]<<"\n";}
bool maybe(){for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)if(!(a[i]>>j&1))for(int k=j+1;k<N;k++)if(!((a[i]|a[j])>>k&1))return true;return false;}
int main(int argc,char**argv){if(argc<2)return 2;ifstream f(argv[1]);long long graphs=0,connected=0,tested=0,bad=0;int maxgap=-N;array<long long,N+1> maxDP{};while(f>>a[0]){for(int j=1;j<N;j++)if(!(f>>a[j]))return 3;graphs++;if(reach(1)!=L-1)continue;connected++;if(!maybe())continue;tested++;auto r=solve();int gap=r.dp-(N-r.diameter+1);maxgap=max(maxgap,gap);maxDP[r.dp]++;if(gap>0){bad++;if(bad<=20)print(r);}}
 cout<<"TOTAL "<<graphs<<" CONNECTED "<<connected<<" TESTED "<<tested<<" VIOLATIONS "<<bad<<" MAXGAP "<<maxgap<<"\n";for(int i=2;i<=N;i++)if(maxDP[i])cout<<i<<':'<<maxDP[i]<<' ';cout<<'\n';return 0;}
