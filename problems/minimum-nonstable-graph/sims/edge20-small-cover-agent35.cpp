// Exact restricted 20-edge independence-polynomial census.
// g++ -std=c++17 -O3 edge20-small-cover.cpp -o edge20
// ./edge20 N K M bipartite|cover [dump]
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>
#include <unordered_set>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std; using boost::multiprecision::cpp_int;
constexpr int MAX=22;
using Poly=array<int64_t,MAX>;
struct Hash { size_t operator()(Poly const& a)const { size_t h=0; for(auto v:a)h=h*1000003u+v; return h; } };
cpp_int gcd(cpp_int a,cpp_int b){if(a<0)a=-a;if(b<0)b=-b;while(b!=0){cpp_int r=a%b;a=b;b=r;}return a;}
// Sign of first nonpositive Routh pivot; positive means all strictly positive.
// Each row is positively rescaled to primitive integral coefficients.
int routh(Poly p){int d=MAX-1;while(d>0&&!p[d])--d;if(!d)return 1;
 vector<cpp_int> a(d+2),b(d+2),c(d+2);for(int j=0;2*j<=d;j++)a[j]=p[d-2*j];for(int j=0;2*j+1<=d;j++)b[j]=p[d-2*j-1];
 if(a[0]<=0||b[0]<=0)return b[0]<0?-1:0;
 for(int i=2;i<=d;i++){cpp_int g=0;for(int j=0;j<=(d-i)/2;j++){c[j]=b[0]*a[j+1]-a[0]*b[j+1];g=gcd(g,c[j]);}if(c[0]<=0)return c[0]<0?-1:0;for(int j=0;j<=(d-i)/2;j++)c[j]/=g; a.swap(b);b.swap(c);fill(c.begin(),c.end(),0);}
 return 1;
}
int n,k,m,b,L,mode; bool dump=false; vector<int> masks, cnt, degree, pc, lo, hi; int64_t choose_[MAX][MAX];
vector<vector<int>> cover_adj, byh(11); vector<vector<vector<int>>> allowed; unordered_set<Poly,Hash> seen;
uint64_t leaves=0, sortedLeaves=0, connectedGraphs=0, negative=0, zero=0;
// Cover connectivity: contract each outside vertex to a clique on its neighbors.
// All outside vertices have nonempty neighborhoods by construction.
bool connected(const vector<int>& cross, const vector<int>& extra){int adj[5];for(int j=0;j<k;j++)adj[j]=cross[j]|extra[j];
 int reached=1,prev=0;while(reached!=prev){prev=reached;for(int j=0;j<k;j++)if(reached>>j&1)reached|=adj[j];}return reached==(1<<k)-1;
}
void visit(int h){++leaves;for(int j=0;j+1<k;j++)if(degree[j]<degree[j+1])return;++sortedLeaves;
 // z[T] counts outside vertices whose neighborhoods lie in T, via subset zeta transform.
 int z[32]={}; vector<int> cross(k), empty(k); for(int i=0;i<L;i++)if(cnt[i]){int s=masks[i];z[s]=cnt[i];for(int j=0;j<k;j++)if(s>>j&1)cross[j]|=s;} bool crossConnected=connected(cross,empty);for(int j=0;j<k;j++)for(int s=0;s<(1<<k);s++)if(s>>j&1)z[s]+=z[s^(1<<j)];
 for(int id:byh[h]){ // edge list in slot 0; independent masks in slot 1
  if(!crossConnected&&!connected(cross,cover_adj[id]))continue;++connectedGraphs;Poly p{};
  for(int s:allowed[id][1]){int r=pc[s],q=z[((1<<k)-1)^s];for(int j=0;j<=q;j++)p[r+j]+=choose_[q][j];}
  assert(p[0]==1&&p[1]==n&&p[2]==n*(n-1)/2-m);
  if(!seen.insert(p).second)continue;
  if(dump){for(auto x:p)cout<<x<<",";cout<<"\n";}
  int result=routh(p);if(result<=0){if(result==0)++zero;else ++negative;cerr<<"NONPOSITIVE "<<result<<" n="<<n<<" k="<<k<<" edges="<<m<<" counts=";for(int i=0;i<L;i++)if(cnt[i])cerr<<masks[i]<<":"<<cnt[i]<<",";cerr<<" cover_adj=";for(int x:allowed[id][0])cerr<<x<<",";cerr<<" polynomial=";for(auto x:p)cerr<<x<<",";cerr<<"\n";}
 }
}
void gen(int i,int rem,int e,int h){if(rem==0){if(e==0){fill(cnt.begin()+i,cnt.end(),0);visit(h);}return;}if(i==L||e<rem*lo[i]||e>rem*hi[i])return;
 int s=masks[i],d=pc[s];for(int c=0;c<=rem&&c*d<=e;c++){cnt[i]=c;gen(i+1,rem-c,e-c*d,h);for(int j=0;j<k;j++)if(s>>j&1)degree[j]++;} // reset accumulated changes; loop exits after maxc+1 increments
 int v=min(rem,e/d)+1;for(int j=0;j<k;j++)if(s>>j&1)degree[j]-=v;cnt[i]=0;
}
int main(int argc,char**argv){assert(argc>=5);n=stoi(argv[1]);k=stoi(argv[2]);m=stoi(argv[3]);mode=string(argv[4])=="cover";dump=argc>5;assert(n<MAX&&k>=1&&k<=5&&k<n);assert(!mode||k<=5);b=n-k;L=(1<<k)-1;pc.resize(1<<k);for(int s=1;s<=L;s++){pc[s]=__builtin_popcount((unsigned)s);masks.push_back(s);}sort(masks.begin(),masks.end(),[&](int a,int b){return pc[a]!=pc[b]?pc[a]<pc[b]:a<b;});cnt.resize(L);degree.resize(k);lo.resize(L);hi.resize(L);for(int i=0;i<L;i++){lo[i]=pc[masks[i]];hi[i]=k;}for(int i=0;i<MAX;i++){choose_[i][0]=choose_[i][i]=1;for(int j=1;j<i;j++)choose_[i][j]=choose_[i-1][j-1]+choose_[i-1][j];}
 vector<pair<int,int>> pairs;for(int i=0;i<k;i++)for(int j=i+1;j<k;j++)pairs.push_back({i,j});int H=mode?(1<<pairs.size()):1;
 for(int t=0;t<H;t++){vector<int> adj(k),edgeids,ind;for(int i=0;i<(int)pairs.size();i++)if(t>>i&1){auto [u,v]=pairs[i];adj[u]|=1<<v;adj[v]|=1<<u;edgeids.push_back(i);}for(int s=0;s<=L;s++){bool ok=true;for(int i=0;i<k;i++)if((s>>i&1)&&(adj[i]&s)){ok=false;break;}if(ok)ind.push_back(s);}byh[edgeids.size()].push_back(cover_adj.size());cover_adj.push_back(adj);allowed.push_back({edgeids,ind});}
 for(int h=0;h<=(mode?(int)pairs.size():0);h++)if(m-h>=b&&m-h<=b*k){gen(0,b,m-h,h);assert(all_of(degree.begin(),degree.end(),[](int x){return x==0;}));}
 cerr<<n<<" "<<k<<" "<<m<<" "<<mode<<" leaves="<<leaves<<" sorted="<<sortedLeaves<<" connected="<<connectedGraphs<<" distinct="<<seen.size()<<" zero="<<zero<<" negative="<<negative<<"\n";return negative||zero?1:0;
}
