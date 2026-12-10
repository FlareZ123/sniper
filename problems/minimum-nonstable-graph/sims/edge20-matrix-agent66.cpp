#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
#include <unordered_set>
#include <gmpxx.h>
using namespace std;
using Mask=uint32_t;using Poly=array<uint16_t,18>;
struct Hash { size_t operator()(const Poly&p)const{uint64_t h=0xcbf29ce484222325ULL;for(auto x:p)h=(h^x)*0x100000001b3ULL;return h;} };
int n,r,t,e,m=20,C[18][18],cross,lowD=0,highD=17;
int cnt[18],dc[18],degree[18];Mask col[18],allrows;uint64_t matrices=0,connected=0,distinct=0,bad=0,nodes=0;
vector<pair<int,int>> pairs;vector<vector<Mask>> ext;vector<vector<pair<Mask,int>>> terms;vector<vector<Mask>> edgeLists;unordered_set<Poly,Hash> seen;
// Exact fraction-free Routh; no zero pivot accepted.
bool stable(const Poly &v){mpz_class R[4][18];int cols=(r+2)/2;for(int j=0;j<cols;j++){if(r-2*j>=0)R[0][j]=v[r-2*j];if(r-1-2*j>=0)R[1][j]=v[r-1-2*j];}for(int i=2;i<=r;i++){auto *out=R[i%4],*x=R[(i-2)%4],*y=R[(i-1)%4];const auto&den=R[(i-3+4)%4][0];for(int j=0;j<cols-1;j++){out[j]=y[0]*x[j+1]-x[0]*y[j+1];if(i>=4){assert(mpz_divisible_p(out[j].get_mpz_t(),den.get_mpz_t()));mpz_divexact(out[j].get_mpz_t(),out[j].get_mpz_t(),den.get_mpz_t());}if(j==0&&out[j]<=0)return false;}out[cols-1]=0;}return true;}
void extgen(int k,int left,vector<Mask>&adj){if(!left){ext.push_back(adj);return;}for(int i=k;i<=int(pairs.size())-left;i++){auto [u,v]=pairs[i];adj[u]|=1u<<v;adj[v]|=1u<<u;extgen(i+1,left-1,adj);adj[u]^=1u<<v;adj[v]^=1u<<u;}}
// All columns are sorted first by decreasing degree, then by decreasing
// lexicographic row mask (row zero is highest bit); rows are lex sorted.
// A lexicographically maximal ordered pair of such row/column permutations
// always has these properties. Each column refines existing row classes.
void leaf(){++matrices;int lim=1<<t;Mask cover[1<<10]{},join[18]{};uint8_t h[1<<10]{},sz[1<<10]{};bool tightbad[1<<10]{};
 h[0]=r;int nbad=0;for(int s=1;s<lim;s++){int i=__builtin_ctz(s),p=s&(s-1);cover[s]=cover[p]|col[i];sz[s]=sz[p]+1;h[s]=r-__builtin_popcount(cover[s]);tightbad[s]=sz[s]+h[s]>r;nbad+=tightbad[s];}if(!e&&nbad)return;
 for(int i=0;i<t;i++)for(int j=i+1;j<t;j++)if(col[i]&col[j]){join[i]|=1u<<j;join[j]|=1u<<i;}
 Mask conn=1,old=0;while(conn!=old){old=conn;for(int i=0;i<t;i++)if(conn>>i&1)conn|=join[i];}bool full=conn==Mask(lim-1);if(!e&&!full)return;
 // Superset zeta transform of the contribution polynomial of each subset.
 // Coefficients never exceed binomial(n,k), so uint16_t is sufficient.
 Poly Q[1<<10]{};for(int s=0;s<lim;s++)for(int k=0;k<=h[s];k++)Q[s][sz[s]+k]=C[h[s]][k];
 for(int j=0;j<t;j++)for(int s=0;s<lim;s++)if(!(s>>j&1))for(int k=0;k<=n;k++)Q[s][k]+=Q[s|(1<<j)][k];
 for(int f=0;f<(int)ext.size();f++){
  const auto&adj=ext[f];
  if(!full){Mask conn=1,old=0;while(conn!=old){old=conn;for(int i=0;i<t;i++)if(conn>>i&1)conn|=join[i]|adj[i];}if(conn!=Mask(lim-1))continue;}
  // Inclusion-exclusion over prohibited exterior edges, with equal union
  // masks collected once when the exterior graph is generated.
  int x[18]{};for(auto [s,w]:terms[f])for(int k=0;k<=n;k++)x[k]+=w*Q[s][k];
  bool ok=true;for(int k=r+1;k<=n;k++)if(x[k]){ok=false;break;}if(!ok)continue;
  Poly p{};for(int k=0;k<=r;k++){assert(x[k]>=0&&x[k]<=C[n][k]);p[k]=x[k];}
  ++connected;assert(p[0]==1&&p[1]==n&&p[2]==C[n][2]-m);if(!seen.insert(p).second)continue;++distinct;if(!stable(p)){++bad;cout<<"BAD ";for(int i=0;i<=r;i++)cout<<p[i]<<',';cout<<" columns ";for(int i=0;i<t;i++)cout<<col[i]<<',';cout<<" exterior ";for(int i=0;i<t;i++)cout<<adj[i]<<',';cout<<endl;exit(2);}
 }
}
void rec(int j,int left,const vector<int>&blocks,Mask used);
void pick(int j,int left,int d,const vector<int>&blocks,int b,int off,int remain,Mask mask,vector<int>&next,Mask used){
 if(b==(int)blocks.size()){
  if(remain)return;if(j&&d==degree[j-1]&&mask>col[j-1])return;
  if(r-__builtin_popcount(used|mask)>left-d)return;
  col[j]=mask;degree[j]=d;
  // Hall bound for every subset of chosen columns, if exterior is independent.
  if(!e){int l=1<<j;Mask u[1<<10]{};for(int s=0;s<l;s++){if(s){int i=__builtin_ctz(s);u[s]=u[s&(s-1)]|col[i];}if(__builtin_popcount(u[s]|mask)<__builtin_popcount(unsigned(s))+1)return;}}
  rec(j+1,left-d,next,used|mask);return;
 }
 int c=blocks[b],tail=r-off-c;for(int q=max(0,remain-tail);q<=min(c,remain);q++){
  // Take q highest bits of this row class, so rows stay lex decreasing.
  Mask add=q?((1u<<q)-1)<<(r-off-q):0;
  size_t old=next.size();if(q)next.push_back(q);if(c-q)next.push_back(c-q);
  pick(j,left,d,blocks,b+1,off+c,remain-q,mask|add,next,used);next.resize(old);
 }
}
void rec(int j,int left,const vector<int>&blocks,Mask used){++nodes;if(j==t){if(left==0&&used==allrows)leaf();return;}
 int slots=t-j,minD=e?0:1;int maxD=j?degree[j-1]:min(r,highD);if(!j)minD=max(minD,lowD);
 for(int d=max(minD,(left+slots-1)/slots);d<=min({maxD,r,left-(slots-1)*(e?0:1)});d++){
  if(left-d>(slots-1)*d)continue;vector<int>next;next.reserve(r);pick(j,left,d,blocks,0,0,d,0,next,used);
 }
}
int main(int argc,char**argv){assert(argc==4||argc==6);n=atoi(argv[1]);r=atoi(argv[2]);e=atoi(argv[3]);t=n-r;assert(n<=17&&r<=11&&t<=9&&e>=0&&e<=20&&t>=1);if(argc==6){lowD=atoi(argv[4]);highD=atoi(argv[5]);}cross=m-e;allrows=(1u<<r)-1;for(int i=0;i<=n;i++){C[i][0]=C[i][i]=1;for(int j=1;j<i;j++)C[i][j]=C[i-1][j-1]+C[i-1][j];}for(int i=0;i<t;i++)for(int j=i+1;j<t;j++)pairs.push_back({i,j});vector<Mask>adj(t);extgen(0,e,adj);for(const auto&a:ext){vector<Mask>edges;for(int i=0;i<t;i++)for(int j=i+1;j<t;j++)if(a[i]>>j&1)edges.push_back((1u<<i)|(1u<<j));vector<int>w(1<<t);w[0]=1;for(auto edge:edges){auto old=w;for(int s=0;s<(1<<t);s++)w[s|edge]-=old[s];}vector<pair<Mask,int>>v;for(int s=0;s<(1<<t);s++)if(w[s])v.push_back({s,w[s]});terms.push_back(v);}seen.reserve(100000);rec(0,cross,vector<int>{r},0);cout<<"n="<<n<<" r="<<r<<" e="<<e<<" D="<<lowD<<':'<<highD<<" nodes="<<nodes<<" matrices="<<matrices<<" accepted="<<connected<<" distinct="<<distinct<<" bad="<<bad<<" complete=1"<<endl;}
