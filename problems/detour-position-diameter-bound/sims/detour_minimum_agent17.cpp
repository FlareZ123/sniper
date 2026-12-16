#include <bits/stdc++.h>
using namespace std; using U=unsigned __int128;
struct Hash { size_t operator()(U x) const {return std::hash<uint64_t>{}((uint64_t)x)^std::hash<uint64_t>{}((uint64_t)(x>>64))*0x9e3779b97f4a7c15ULL;} };
int pop(U x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
int maxdeg=99; bool cycle=false,bipartite=false; int n,D,mark[3],eid[16][16]; U edge[16][16],base; int m;
vector<pair<U,int>> goodpaths[3]; int pa[3]={0,0,1},pb[3]={1,2,2},pc[3]={2,1,0};
int good[3],bad[3]; int adj[16]; long long nodes,paths_examined,pruned,branches; unordered_set<U,Hash> seen;
void init(int nn){n=nn;m=0; for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){eid[i][j]=eid[j][i]=m;edge[i][j]=edge[j][i]=U(1)<<m++;}}
void getadj(U E){fill(adj,adj+n,0);for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(E&edge[i][j]){adj[i]|=1<<j;adj[j]|=1<<i;}}
void dfs_paths(int a,int v,int vis,int len){
 // a is mark index; collect both pair maxima, without extending past pair endpoint forbidden? Continuing is okay for other pair.
 for(int p=0;p<3;p++)if(pa[p]==a && v==mark[pb[p]]) {int &t=(vis>>mark[pc[p]]&1)?bad[p]:good[p];t=max(t,len);}
 int z=adj[v]&~vis; while(z){int w=__builtin_ctz(z);z&=z-1;dfs_paths(a,w,vis|(1<<w),len+1);}
}
bool over(int v,int vis,int len){if(len>D)return true;int z=adj[v]&~vis;while(z){int w=__builtin_ctz(z);z&=z-1;if(over(w,vis|(1<<w),len+1))return true;}return false;}
void enumerate_good(int p,int v,int vis,U E,int len){
 if(v==mark[pb[p]]){goodpaths[p].push_back({E,len});return;}
 if(len>=D)return;
 int z=((1<<n)-1)&~vis&~(1<<mark[pc[p]]);while(z){int w=__builtin_ctz(z);z&=z-1;enumerate_good(p,w,vis|(1<<w),E|edge[v][w],len+1);}
}
void prepare(){for(int p=0;p<3;p++){goodpaths[p].clear();enumerate_good(p,mark[pa[p]],1<<mark[pa[p]],0,0);sort(goodpaths[p].begin(),goodpaths[p].end(),[](auto a,auto b){return a.second>b.second;});}}
U answer;
// Partial graph must have P. For any pair with bad>=good, every feasible extension must contain some avoiding path longer than current bad.
// Exact branching on inclusion-minimal sets of missing edges of all such paths.
bool search(U E){
 ++nodes;
 if(!seen.insert(E).second)return false;
 getadj(E);
 for(int v=0;v<n;v++)if(__builtin_popcount((unsigned)adj[v])>maxdeg){++pruned;return false;}
 if(bipartite){int colors[16];fill(begin(colors),end(colors),-1);for(int v=0;v<n;v++)if(colors[v]<0){colors[v]=0;vector<int> q{v};for(size_t i=0;i<q.size();i++){int x=q[i],z=adj[x];while(z){int y=__builtin_ctz(z);z&=z-1;if(colors[y]==colors[x]){++pruned;return false;}if(colors[y]<0){colors[y]=1-colors[x];q.push_back(y);}}}}}
 if(D<n-1)for(int v=0;v<n;v++)if(over(v,1<<v,0)){++pruned;return false;}
 fill(good,good+3,-1);fill(bad,bad+3,-1);
 for(int a=0;a<2;a++)dfs_paths(a,mark[a],1<<mark[a],0);
 int cap=min(D,n-2);for(int p=0;p<3;p++)if(bad[p]>=cap){++pruned;return false;}
 int pick=-1;vector<U> opts;
 for(int p=0;p<3;p++)if(good[p]<=bad[p]){
  vector<U> cand;for(auto [P,len]:goodpaths[p]){if(len<=bad[p])break; ++paths_examined; cand.push_back(P&~E);}
  if(cand.empty()){++pruned;return false;}
  if(pick<0||cand.size()<opts.size()){pick=p;opts=move(cand);}
 }
 if(pick<0){answer=E;return true;}
 sort(opts.begin(),opts.end(),[](U a,U b){int x=pop(a),y=pop(b);return x!=y?x<y:a<b;});opts.erase(unique(opts.begin(),opts.end()),opts.end());
 vector<U> minimal; for(U M:opts){bool subsumed=false;for(U A:minimal){if((A&M)==A){subsumed=true;break;}}if(!subsumed)minimal.push_back(M);}
 branches+=minimal.size();
 for(U M:minimal)if(search(E|M))return true;
 return false;
}
void printgraph(U E){cerr<<"edges";for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(E&edge[i][j])cerr<<" "<<i<<","<<j;cerr<<"\n";}
int main(int argc,char**argv){int lo=argc>1?atoi(argv[1]):3,hi=argc>2?atoi(argv[2]):11;bool all=argc>3&&atoi(argv[3]); if(argc>4)maxdeg=atoi(argv[4]); if(argc>5)cycle=atoi(argv[5]);if(argc>6)bipartite=atoi(argv[6]);if(lo<3||hi>15||lo>hi||(cycle&&all))return 2;for(int nn=lo;nn<=hi;nn++){init(nn);for(D=all?4:n-1;D<=n-1;D++){base=0;for(int i=0;i<D;i++)base|=edge[i][i+1];if(cycle)base|=edge[0][D];long long totals=0;for(int a=0;a<=D;a++)for(int b=a+2;b<=D;b++)for(int c=b+2;c<=D;c++){
 if(a+c>D)continue; if(cycle&&(a!=0 || b<3 || c-b<3 || D+1-c<3))continue; // reflection orbit: (a,b,c)->(D-c,D-b,D-a), retain a+c<=D
 if(c-a>=min(D,n-2))continue; // original P supplies bad length c-a
 mark[0]=a;mark[1]=b;mark[2]=c;prepare();seen.clear();nodes=paths_examined=pruned=branches=0;
 if(search(base)){cerr<<"FOUND n="<<n<<" D="<<D<<" marks="<<a<<","<<b<<","<<c<<" nodes="<<nodes<<" good="<<good[0]<<","<<good[1]<<","<<good[2]<<" bad="<<bad[0]<<","<<bad[1]<<","<<bad[2]<<"\n";printgraph(answer);return 0;}
 totals+=nodes;cerr<<"NO n="<<n<<" D="<<D<<" marks="<<a<<","<<b<<","<<c<<" nodes="<<nodes<<" branches="<<branches<<" paths="<<paths_examined<<"\n";
 }cerr<<"DONE n="<<n<<" D="<<D<<" nodes="<<totals<<"\n";}}
}
