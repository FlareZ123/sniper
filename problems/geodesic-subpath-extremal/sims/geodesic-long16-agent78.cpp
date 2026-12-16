// Enumerate only the 29 no-internal-singleton BFS profiles at n=16, D>=7.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;using ll=long long;
const int N=16,TARGET=1231;
vector<int> w,off;vector<vector<int>> profiles;int adj[N],D;int inmask[16][16],support[16][16];ll leaves=0,valid=0,equals=0,noncanonical=0,prunes=0;int best=0;
const vector<int> canonical={1,2,2,3,3,2,2,1};
void score(bool complete){++leaves;int g=N;
 for(int root=0;root<N;++root){int q[N],dist[N],p[N]={},head=0,tail=0;fill(dist,dist+N,-1);q[tail++]=root;dist[root]=0;p[root]=1;
  while(head<tail){int u=q[head++];for(int m=adj[u];m;m&=m-1){int v=__builtin_ctz(m);if(dist[v]<0){dist[v]=dist[u]+1;if(dist[v]>D)return;q[tail++]=v;}if(dist[v]==dist[u]+1)p[v]+=p[u];}}
  assert(tail==N);for(int v=root+1;v<N;++v)g+=p[v];}
 ++valid;best=max(best,g);if(g>=TARGET){assert(g==TARGET);++equals;if(w!=canonical||!complete){++noncanonical;cerr<<"unexpected tie";for(int a:adj)cerr<<" "<<a;cerr<<endl;abort();}}}
void layers(int i,bool complete);
void cols(int i,int j,int lo,bool complete){int A=w[i-1],B=w[i],full=(1<<A)-1;
 if(j==B){
  // All first-layer vertices must have a monotone path to every farthest
  // vertex, since dist(first,far)>=D-1 and parity plus diameter <=D.
  int all=(1<<w[1])-1,join=0;for(int k=0;k<B;++k)join|=support[i][k];if(join!=all){++prunes;return;}
  if(i==D)for(int k=0;k<B;++k)if(support[i][k]!=all){++prunes;return;}
  // Rows that were identical twins in the prefix may be sorted by their
  // outgoing row words.  Here bit 0 is first, so use MSB-first words below.
  // Column-mask sorting alone already covers all orbits; do not prune by
  // this optional twin test in this certificate.
  layers(i+1,complete);return;}
 for(int mask=lo;mask<=full;++mask){int v=off[i]+j, bits=mask<<off[i-1];inmask[i][j]=mask;adj[v]|=bits;int sup=0;
  for(int m=mask;m;m&=m-1){int k=__builtin_ctz(m),u=off[i-1]+k;adj[u]|=1<<v;sup|=support[i-1][k];}support[i][j]=sup;
  cols(i,j+1,mask,complete&&mask==full);
  adj[v]&=~bits;for(int m=mask;m;m&=m-1)adj[off[i-1]+__builtin_ctz(m)]&=~(1<<v);}}
void layers(int i,bool complete){if(i>D){score(complete);return;}cols(i,0,1,complete);}
void comp(int left,int k){if(!k){if(left==0)profiles.push_back(w);return;}int lo=k==1?1:2;int reserve=k==1?0:2*(k-2)+1;for(int z=lo;z<=left-reserve;++z){w.push_back(z);comp(left-z,k-1);w.pop_back();}}
int main(int argc,char**argv){for(int d=7;d<N;++d){w={1};comp(N-1,d);}assert(profiles.size()==29);int start=argc>1?atoi(argv[1]):0,end=argc>2?atoi(argv[2]):profiles.size();assert(0<=start&&start<=end&&end<=(int)profiles.size());
 for(int id=start;id<end;++id){w=profiles[id];D=w.size()-1;off.assign(w.size(),0);for(int i=1;i<=D;++i)off[i]=off[i-1]+w[i-1];fill(adj,adj+N,0);leaves=valid=equals=noncanonical=prunes=0;best=0;
  // Root to first layer forced; each first-layer vertex is its own support.
  for(int j=0;j<w[1];++j){adj[0]|=1<<(1+j);adj[1+j]|=1;support[1][j]=1<<j;inmask[1][j]=1;}
  layers(2,true);cout<<"profile "<<id<<" D "<<D<<" widths";for(int x:w)cout<<" "<<x;cout<<" leaves "<<leaves<<" valid "<<valid<<" prunes "<<prunes<<" max "<<best<<" ties "<<equals<<" noncanonical "<<noncanonical<<endl;}
}
