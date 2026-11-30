// Exact incremental triangle closure + visited-interior path filter.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstring>
#include <unordered_map>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <set>
#include <string>
#include <vector>
using namespace std;
#ifndef N
#define N 15
#endif
constexpr int n=N,full=(1<<n)-1;
using Mat=array<array<int,n>,n>;
int T,W[n],P[2*n+2],C[2*n+2][2*n+2],D[n][n],ord[n],threshold;
int arc[n][n],between[n][n],fromComp=1,toComp=1000000000;
unordered_map<int,int> imemo[n][n];
struct PairInfo{int x,y,middle;};
unordered_map<int,vector<PairInfo>> pmemo;
long long comps,hardcomps,states,tries,early,metricok,graphpossible,boundreject,istates,pstates;
set<vector<int>> survivors;
int interval_bound(){int m=n-1;P[0]=0;for(int i=1;i<=2*m;i++){int k=(i-1)%m;P[i]=P[i-1]+(k==m-1?W[n-1]+W[0]:W[k+1]);}for(int i=0;i<=2*m;i++)C[i][i]=0;for(int i=0;i<2*m;i++)C[i][i+1]=0;for(int l=2;l<=m;l++)for(int i=0;i+l<=2*m;i++){int j=i+l;C[i][j]=0;for(int k=i+1;k<j;k++)C[i][j]=max(C[i][j],min(P[k]-P[i],P[j]-P[k])+C[i][k]+C[k][j]);}int q=min(W[0],W[n-1]),ans=0;for(int v=0;v<m;v++){int d=W[0]+P[v];ans=max(ans,C[v][v+m]+q+min(d,T-d));}return ans;}
int interval(int i,int j,int M){if(!M)return 0;auto &memo=imemo[i][j];auto it=memo.find(M);if(it!=memo.end())return it->second;int best=0;for(int a=M;a;a&=a-1){int k=__builtin_ctz((unsigned)a);best=max(best,min(arc[i][k],arc[k][j])+interval(i,k,M&between[i][k])+interval(k,j,M&between[k][j]));}memo.emplace(M,best);istates++;return best;}
const vector<PairInfo>& pairs(int M){auto it=pmemo.find(M);if(it!=pmemo.end())return it->second;vector<PairInfo> z;for(int a=M;a;a&=a-1){int x=__builtin_ctz((unsigned)a);for(int b=a&(a-1);b;b&=b-1){int y=__builtin_ctz((unsigned)b);z.push_back({x,y,interval(x,y,M&between[x][y])+interval(y,x,M&between[y][x])});}}pstates++;return pmemo.emplace(M,move(z)).first->second;}
int upper(int M,int v,const Mat&A){if(!M)return A[v][0];int q=100;for(int a=M;a;a&=a-1)q=min(q,A[v][__builtin_ctz((unsigned)a)]);if(!(M&(M-1)))return q+A[__builtin_ctz((unsigned)M)][0];int z=0;for(auto p:pairs(M))z=max(z,p.middle+A[p.x][p.y]+max(A[p.x][0],A[p.y][0]));return q+z;}
bool tighten(const Mat&A,const Mat&L,int v,int w,int q,Mat&B){if(q<L[v][w])return false;if(A[v][w]==q){B=A;return true;}assert(A[v][w]>q);for(int i=0;i<n;i++)for(int j=i;j<n;j++){int d=min({A[i][j],A[i][v]+q+A[w][j],A[i][w]+q+A[v][j]});if(d<L[i][j])return false;B[i][j]=B[j][i]=d;}return true;}
void finish(const Mat&A,const Mat&L){metricok++;Mat G;for(int i=0;i<n;i++)for(int j=0;j<n;j++)G[i][j]=i==j?0:L[i][j]<=1?1:100;for(int k=0;k<n;k++)for(int i=0;i<n;i++)for(int j=0;j<n;j++)G[i][j]=min(G[i][j],G[i][k]+G[k][j]);for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(G[i][j]>A[i][j])return;graphpossible++;vector<int>code;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)code.push_back(L[ord[i]][ord[j]]);for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)code.push_back(A[ord[i]][ord[j]]);survivors.insert(code);}
// Every internal vertex of a shortest NN leg is already visited; otherwise
// it is an unvisited vertex strictly closer than the chosen target. The
// potential adjacency on visited vertices is irrevocably determined by L.
bool add_possible(const Mat&G,const Mat&L,int visited,int v,int w,int q,Mat&H){
 int dw[n];for(int a=visited;a;a&=a-1){int u=__builtin_ctz((unsigned)a);dw[u]=100;
  for(int b=visited;b;b&=b-1){int x=__builtin_ctz((unsigned)b);if(L[x][w]==1)dw[u]=min(dw[u],G[u][x]+1);}}
 if(dw[v]>q)return false;
 H=G;H[w][w]=0;for(int a=visited;a;a&=a-1){int u=__builtin_ctz((unsigned)a);H[w][u]=H[u][w]=dw[u];
 for(int b=a;b;b&=b-1){int x=__builtin_ctz((unsigned)b);H[u][x]=H[x][u]=min(G[u][x],dw[u]+dw[x]);}}
 return true;
}
void recover(int m,int v,int depth,int sum,const Mat&A,const Mat&L,const Mat&G){states++;if(sum+upper(m,v,A)<threshold){boundreject++;return;}if(!m){int lo=max({1,L[v][0],threshold-sum});for(int q=lo;q<=A[v][0];q++){tries++;Mat LL=L,B;LL[v][0]=LL[0][v]=q;if(tighten(A,LL,v,0,q,B))finish(B,LL);else early++;}return;}
 int maxq=depth+1;for(int b=m;b;b&=b-1)maxq=min(maxq,A[v][__builtin_ctz((unsigned)b)]);
 for(int b=m;b;b&=b-1){int w=__builtin_ctz((unsigned)b);int rest=m^(1<<w);int lo=max({1,L[v][w],threshold-sum-upper(rest,w,A)});if(lo>maxq)continue;ord[depth+1]=w;for(int q=maxq;q>=lo;q--){tries++;Mat LL=L,B,H;for(int a=m;a;a&=a-1){int u=__builtin_ctz((unsigned)a);LL[v][u]=LL[u][v]=max(LL[v][u],q);}if(!add_possible(G,LL,full^m,v,w,q,H)||!tighten(A,LL,v,w,q,B)){early++;continue;}recover(rest,w,depth+1,sum+q,B,LL,H);}}
}
void test(){for(int i=0;i<n;i++){if(W[i]<W[n-1-i])break;if(W[i]>W[n-1-i])return;}comps++;if(comps<fromComp||comps>toComp)return;if(interval_bound()<threshold)return;hardcomps++;int pos[n];pos[0]=0;for(int i=1;i<n;i++)pos[i]=pos[i-1]+W[i-1];Mat A,L;for(int i=0;i<n;i++)for(int j=0;j<n;j++){int d=abs(pos[i]-pos[j]);A[i][j]=D[i][j]=min(d,T-d);L[i][j]=(i!=j);}for(int i=0;i<n;i++){int j=(i+1)%n;L[i][j]=L[j][i]=W[i];if(A[i][j]<L[i][j])return;}for(int i=0;i<n;i++)for(int j=0;j<n;j++){arc[i][j]=(pos[j]-pos[i]+T)%T;between[i][j]=0;if(i!=j)for(int k=(i+1)%n;k!=j;k=(k+1)%n)between[i][j]|=1<<k;imemo[i][j].clear();}pmemo.clear();assert(upper(full^1,0,A)>=threshold);ord[0]=0;Mat G;for(int i=0;i<n;i++)for(int j=0;j<n;j++)G[i][j]=(i==j?0:100);recover(full^1,0,0,0,A,L,G);if(comps%100==0)cout<<"DONE comp "<<comps<<" states "<<states<<" metric "<<metricok<<" unique "<<survivors.size()<<endl;}
void gen(int i,int left){if(i==n-1){W[i]=left;test();return;}for(int j=1;j<=left-(n-1-i);j++){W[i]=j;gen(i+1,left-j);}}
int main(int argc,char**argv){assert(argc==6||argc==8);if(argc==8){fromComp=stoi(argv[6]);toComp=stoi(argv[7]);}int lo=stoi(argv[1]),hi=stoi(argv[2]),num=stoi(argv[3]),den=stoi(argv[4]),off=stoi(argv[5]);for(T=lo;T<=hi;T++){threshold=num*T/den+off;comps=hardcomps=states=tries=early=metricok=graphpossible=boundreject=istates=pstates=0;survivors.clear();gen(0,T);cout<<T<<" comps "<<comps<<" hard "<<hardcomps<<" states "<<states<<" tries "<<tries<<" early "<<early<<" metric "<<metricok<<" graphpossible "<<graphpossible<<" unique "<<survivors.size()<<" boundreject "<<boundreject<<" istates "<<istates<<" pstates "<<pstates<<endl;ofstream f("interval-survivors-"+to_string(n)+"-"+to_string(T)+"-"+to_string(off)+"-"+to_string(fromComp)+"-"+to_string(toComp)+".txt");for(auto &c:survivors){for(int x:c)f<<x<<" ";f<<"\n";}}}
