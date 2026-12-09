// Exact universal positive-Borda EFX spectra for small connected graphs.
// C++17; all cuts have mathematical proofs in the companion manuscript.
#include <algorithm>
#include <array>
#include <bitset>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
using namespace std;
constexpr int MAXN=5,MAXA=20;
using A=array<int,MAXN>;
struct State{A rem{},last{},F{};array<int,MAXA>L{},G{};};
int n,m,alpha,na,Cmax;bool hasleaf;int arc[MAXA][2],opp[MAXA],dist[MAXN][MAXN];bool adj[MAXN][MAXN];
vector<A> autom,syms;A b{};int path[1000];string result;
uint64_t nodes,profiles,rawprofiles;int maxdepth;bool enumerateAll=false;
uint64_t orbitcount,labeledcount;vector<string> words;
inline int small(int p,int k){return p*(2*k+p+1)/2;} // p smallest ranks after k
inline int large(int p){return p*(2*m-p+1)/2;}
void setup(string name){
 if(name[0]=='G') {
  auto colon=name.find(':');if(colon==string::npos)abort();
  n=stoi(name.substr(1,colon-1));if(n<3||n>MAXN)abort();int mask=stoi(name.substr(colon+1));
  if(mask<0||mask>=(1<<(n*(n-1)/2)))abort();
  int z=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++,z++)adj[i][j]=adj[j][i]=bool(mask>>z&1);
 }else n=(name=="C4"||name=="P4"||name=="S4")?4:(name=="P3"?3:5);
 if(name=="P3"||name=="P4"||name=="P5"||name=="C4"||name=="C5"){
  for(int i=0;i<n-1;i++)adj[i][i+1]=adj[i+1][i]=true;
  if(name[0]=='C')adj[0][n-1]=adj[n-1][0]=true;
 } else if(name=="S4"||name=="S5") {for(int i=1;i<n;i++)adj[0][i]=adj[i][0]=true;}
 else if(name[0]!='G') {cerr<<"Unknown graph\n";exit(2);}
 alpha=0;for(int mask=0;mask<(1<<n);mask++){bool independent=true;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(adj[i][j]&&(mask>>i&1)&&(mask>>j&1))independent=false;if(independent)alpha=max(alpha,__builtin_popcount((unsigned)mask));}
 for(int i=0;i<n;i++)for(int j=0;j<n;j++){dist[i][j]=i==j?0:adj[i][j]?1:1000;if(adj[i][j]){arc[na][0]=i;arc[na++][1]=j;}}
 for(int k=0;k<n;k++)for(int i=0;i<n;i++)for(int j=0;j<n;j++)dist[i][j]=min(dist[i][j],dist[i][k]+dist[k][j]);
 for(int a=0;a<na;a++)for(int z=0;z<na;z++)if(arc[a][0]==arc[z][1]&&arc[a][1]==arc[z][0])opp[a]=z;
 A p{};iota(p.begin(),p.begin()+n,0);do{bool ok=true;for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(adj[i][j]!=adj[p[i]][p[j]])ok=false;if(ok)autom.push_back(p);}while(next_permutation(p.begin(),p.begin()+n));
 for(int i=0;i<n;i++){int d=0;for(int j=0;j<n;j++){if(dist[i][j]>=1000)abort();d+=adj[i][j];}hasleaf|=d==1;}
 for(int a=0;a<na;a++){int i=arc[a][0],j=arc[a][1],s=0;for(int k=0;k<n;k++)s+=dist[i][k]+dist[j][k];Cmax=max(Cmax,s);}
 assert(autom.size()<=120);
}
bool canon(const A& cnt){for(auto p:autom){A c{};for(int i=0;i<n;i++)c[i]=cnt[p[i]];if(c<cnt)return false;}return true;}
// Global necessary Q interval and terminal-count bound from the source's final interval theorem.
// For m>=2 every universal word has Q>=1. Heavy leaf implies b_e<=Q-1.
bool globalQ(int M,int Q){
 if(1LL*n*Q*(Q+1)>2LL*M*(M+1)+2LL*Cmax*M)return false;
 int ell=(M-Q)/3+1;
 if(ell<=n+alpha)return true;
 if(!hasleaf)return false;
 int N=ell-n-alpha+3;
 return (N-2)*(2*ell+N-1)<=2*ell+Q-3;
}
int globalUpper(){int U=0;for(int M=1;M<17*n+153*alpha;M++)for(int Q=1;Q<=M;Q++)if(globalQ(M,Q)){U=M;break;}return U;}
bool arcCount(int p,int q){return q<=1 || 1LL*(q-1)*(2*m-2*p-q+2)<=1LL*p*(2*m-p+1);}
bool countok(){
 int Q=0;for(int a=0;a<na;a++){int i=arc[a][0],j=arc[a][1];if(!arcCount(b[i],b[j]))return false;Q=max(Q,b[i]+b[j]);}
 if(!globalQ(m,Q))return false;
 int low[MAXN],high[MAXN];for(int i=0;i<n;i++){low[i]=small(b[i],0);high[i]=large(b[i]);}
 bool changed=true;while(changed){changed=false;
  for(int a=0;a<na;a++){int i=arc[a][0],j=arc[a][1];if(b[i]<2)continue;
   int l=(low[i]*(b[i]-1)+b[i]-1)/b[i];if(l>low[j])low[j]=l,changed=true;
   int u=high[j]*b[i]/(b[i]-1);if(u<high[i])high[i]=u,changed=true;
  }
  for(int mask=1;mask<(1<<n);mask++){
   int k=0,sl=0,sh=0;for(int i=0;i<n;i++)if(mask>>i&1)k+=b[i],sl+=low[i],sh+=high[i];
   int mn=small(k,0),mx=large(k);if(sl>mx||sh<mn)return false;
   for(int i=0;i<n;i++)if(mask>>i&1){int l=mn-(sh-high[i]),u=mx-(sl-low[i]);if(l>low[i])low[i]=l,changed=true;if(u<high[i])high[i]=u,changed=true;}
  }
  for(int i=0;i<n;i++)if(low[i]>high[i])return false;
 }
 return true;
}
bool dfs(int depth,const State& s,bitset<120> symmask){
 ++nodes;maxdepth=max(maxdepth,depth);int r=depth+1;
 for(int a=0;a<na;a++){
  int i=arc[a][0],j=arc[a][1],ni=s.rem[i],nj=s.rem[j],nn=m-depth-ni-nj;
  if(!b[j])continue;
  // Exact single-arc minimum completion (T* J* I* reverse extension).
  int d=s.F[j]-s.F[i]-s.last[j]+s.G[a];
  int z=d-large(ni);
  if(s.last[j])z+=nn*s.L[a]+small(nj,depth+nn);
  else z+=small(nj-1,depth+nn+1);
  if(z>0)return false;
  if(a<opp[a]&&b[i]){
   int G=s.G[a]+s.G[opp[a]],li=s.last[i],lj=s.last[j],K=s.L[a]+s.L[opp[a]];
   if(li&&lj){if(G+nn*K>li+lj)return false;}
   else if(li||lj){ // one absent: all neutral, then all present-endpoint letters, then missing endpoint
    int missing=li?j:i,seen=li?li:lj;
    if(G+nn*K>seen+m-b[missing]+1)return false;
   }
  }
 }
 if(depth==m){
  result.clear();for(int k=m-1;k>=0;k--)result+=char('0'+path[k]);
  if(enumerateAll){orbitcount++;unsigned stabilizer=0;for(auto p:autom){bool ok=true;for(int k=0;k<m;k++)if(p[path[k]]!=path[k])ok=false;if(ok)stabilizer++;}labeledcount+=autom.size()/stabilizer;words.push_back(result);return false;}
  return true;
 }
 for(int v=0;v<n;v++)if(s.rem[v]){
  auto sm=symmask;bool bad=false;for(unsigned k=0;k<syms.size();k++)if(sm.test(k)){int u=syms[k][v];if(u<v){bad=true;break;}if(u>v)sm.reset(k);}if(bad)continue;
  State q=s;q.rem[v]--;q.F[v]+=r;bool first=!q.last[v];if(first)q.last[v]=r;
  for(int a=0;a<na;a++){int i=arc[a][0],j=arc[a][1];if(v==i)q.L[a]=max(0,q.L[a]-1);else if(v==j){if(!first)q.L[a]++;}else q.G[a]+=q.L[a];}
  path[depth]=v;if(dfs(depth+1,q,sm))return true;
 }
 return false;
}
bool searchCounts(int i,int rem){
 if(i<0||i>=n||i>=MAXN)abort();
 if(i<n-1){for(int c=0;c<=rem;c++){b[i]=c;bool ok=true;for(int j=0;j<MAXN&&j<i;j++)if(adj[i][j]&&(!arcCount(b[i],b[j])||!arcCount(b[j],b[i])))ok=false;if(ok&&searchCounts(i+1,rem-c))return true;}return false;}
 b[i]=rem;rawprofiles++;if(!canon(b)||!countok())return false;profiles++;
 syms.clear();for(auto p:autom){bool ok=true;for(int v=0;v<n;v++)if(b[p[v]]!=b[v])ok=false;if(ok)syms.push_back(p);}
 State s{};s.rem=b;bitset<120> mask;for(unsigned k=0;k<syms.size();k++)mask.set(k);return dfs(0,s,mask);
}
int main(int argc,char**argv){
 string name=argc>1?argv[1]:"C5";setup(name);int U=globalUpper();cout<<name<<" upper "<<U<<" automorphisms "<<autom.size()<<"\n";
 int lo=argc>2?atoi(argv[2]):0,hi=argc>3?atoi(argv[3]):U;enumerateAll=argc>4&&string(argv[4])=="all";
 assert(lo>=0&&hi<=U&&hi<1000);
 for(m=lo;m<=hi;m++){
  if(m==0){cout<<"0 EMPTY profiles 1 nodes 1 depth 0\n";continue;}
  nodes=profiles=rawprofiles=orbitcount=labeledcount=0;maxdepth=0;result.clear();words.clear();bool found=searchCounts(0,m);
  cout<<m<<" "<<(enumerateAll?(orbitcount?"SAT":"UNSAT"):found?result:"UNSAT")<<" profiles "<<profiles<<" nodes "<<nodes<<" depth "<<maxdepth;
  if(enumerateAll)cout<<" orbits "<<orbitcount<<" labeled "<<labeledcount;
  cout<<endl;if(enumerateAll)for(auto w:words)cout<<"word "<<w<<"\n";
 }
}
