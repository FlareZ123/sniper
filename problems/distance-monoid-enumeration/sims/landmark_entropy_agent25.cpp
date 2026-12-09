// Standalone exhaustive checker for the landmark/canonical-word entropy code.
// Row-pruned reversed-order enumeration adapted from Agent36.
#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
constexpr int MAX=16;
using W=array<int,MAX>;
int n,a[MAX][MAX],op[MAX][MAX];
vector<pair<int,int>> cells;
uint64_t total,codecs,decoded_pairs,relations,landmark_cells,parent_codes,marker_count;
bool rowok(int r) {
 for(int i=1;i<=r;i++) for(int j=max(i,r);j<n;j++) for(int k=j;k<n;k++) {
  int x=a[a[i][j]][k];
  if(x!=a[a[i][k]][j])return false;
  if(j==r&&x!=a[a[j][k]][i])return false;
 }return true;
}
void codec(int r,const vector<int>& power) {
 int l=(int)power.size(),s=n-l,e=power.back();
 vector<int>A(n+1,-1),T(n+1),phi(n+1),F,extra,G={r},G0,D;
 A[0]=0;for(int i=0;i<l;i++)A[power[i]]=i+1;
 for(int x=0;x<=n;x++)T[x]=op[r][x];
 auto iter=[&](int x,int t){while(t--)x=T[x];return x;};
 for(int x=0;x<=n;x++){
  phi[x]=iter(x,l);assert(phi[x]==op[e][x]);assert(T[phi[x]]==phi[x]);
  if(T[x]==x)F.push_back(x);
  if(x>0&&A[x]<0){
   extra.push_back(x);bool strict=false;
   for(int y=1;y<x;y++)for(int z=y;z<x;z++)if(op[y][z]==x)strict=true;
   if(!strict){G.push_back(x);if(T[x]!=x)G0.push_back(x);}
   else if(T[x]!=x)D.push_back(x);
  }
 }
 assert((int)F.size()>=1&&F.front()==e);int f=F.size()-1,g=G0.size(),p=D.size();assert(f+g+p==s);
 vector<int> idx(n+1,-1);for(int i=0;i<(int)G.size();i++)idx[G[i]]=i;
 auto lessw=[&](const W&u,const W&v){int x=0,y=0;for(int i=1;i<(int)G.size();i++)x+=u[i],y+=v[i];if(x!=y)return x<y;if(u[0]!=v[0])return u[0]<v[0];return u<v;};
 vector<W> C(n+1);map<W,int> rank;
 rank[C[0]]=0;
 for(int x=1;x<=n;x++){
  bool got=false;W best{};
  for(int y=0;y<x;y++)for(int j=0;j<(int)G.size();j++)if(op[y][G[j]]==x){W w=C[y];w[j]++;if(!got||lessw(w,best))best=w,got=true;}
  assert(got);C[x]=best;assert(rank.emplace(best,x).second);
  if(A[x]>=0){W w{};w[0]=A[x];assert(w==best);}
  if(idx[x]>=1){W w{};w[idx[x]]=1;assert(w==best);}
 }
 // Store parent code: offchain parent index or anchor flag, plus removed generator.
 vector<W> Crec(n+1);
 for(int x=1;x<=n;x++){
  if(A[x]>=0){Crec[x][0]=A[x];continue;}
  int j=0;while(C[x][j]==0)j++;W w=C[x];w[j]--;int y=rank.at(w);assert(y<x);
  if(A[y]>=0){int t=0,z=G[j];while(z!=x){assert(T[z]>z);z=T[z];t++;}assert(t==A[y]);Crec[x][0]=t;}
  else Crec[x]=Crec[y];
  Crec[x][j]++;assert(Crec[x]==C[x]);parent_codes++;
 }
 // Check every canonical immediate divisor is canonical.
 for(int x=1;x<=n;x++)for(int j=0;j<(int)G.size();j++)if(C[x][j]){W w=C[x];w[j]--;assert(rank.count(w));}
 // Short path landmarks, one least populated positive-depth residue.
 int h=max(1,(int)ceil(sqrt((double)s)));vector<int>depth(n+1),counts(h),mark(n+1);
 for(int x=n;x>=0;x--)if(A[x]<0&&T[x]!=x){assert(T[x]>x);depth[x]=1+depth[T[x]];counts[depth[x]%h]++;}
 int res=min_element(counts.begin(),counts.end())-counts.begin();
 vector<int>landmarks;for(int x:extra)if(depth[x]>0&&depth[x]%h==res){mark[x]=1;landmarks.push_back(x);}
 assert((int)landmarks.size()*h<=s);
 auto terminal=[&](int x){return A[x]>=0||T[x]==x||mark[x];};
 // Encode a result as offchain index or one of a bounded set of possible anchor ranks.
 auto alphabet=[&](const vector<int>&args){vector<int>v=extra;int lo=0,hi=0;bool anchor=true;for(int x:args){if(x>e){anchor=false;break;}int i=upper_bound(power.begin(),power.end(),x)-power.begin();lo+=i;hi+=i+(A[x]<0);}
  if(anchor){lo=min(lo,l);hi=min(hi,l);for(int i=lo;i<=hi;i++)v.push_back(i?power[i-1]:0);}return v;};
 auto code_output=[&](const vector<int>&args,int out){auto v=alphabet(args);auto it=find(v.begin(),v.end(),out);assert(it!=v.end());assert(v.size()<=extra.size()+args.size()+1);return v[it-v.begin()];};
 int stored[MAX][MAX];for(auto &row:stored)fill(begin(row),end(row),-1);
 for(int u:landmarks)for(int v:G0){stored[u][v]=code_output({u,v},op[u][v]);landmark_cells++;}
 // Mark all but the last candidate in each fiber of T^h.
 vector<int>candidate(n+1),H(n+1),rho(n+1),last(n+1,-1);
 for(int x:power)candidate[x]=1;for(int x:F)candidate[x]=1;for(int x:D)candidate[x]=1;
 for(int x=1;x<=n;x++)if(candidate[x]){int z=iter(x,h);if(last[z]>=0)H[last[z]]=1;last[z]=x;}
 for(int x=1;x<=n;x++)rho[x]=rho[x-1]+H[x-1];assert(rho[n]<=p+h);marker_count+=rho[n];
 vector<int>absorb(g);int pairval[MAX][MAX];for(auto&row:pairval)fill(begin(row),end(row),-1);
 for(int j=0;j<g;j++)for(int i=0;i<=j;i++)if(op[G0[i]][G0[j]]==G0[j])absorb[j]=i+1;
 for(int i=0;i<g;i++)for(int j=i;j<g;j++){
  int x=G0[i],y=G0[j],u=x,t=0;while(!terminal(u)){u=T[u];t++;}assert(t<=h);
  int z;if(A[u]>=0)z=iter(y,A[u]);else if(T[u]==u)z=op[u][phi[y]];else {z=stored[u][y];assert(z>=0);}
  z=iter(z,h-t);assert(z==iter(op[x][y],h));
  int out=-1,target=rho[op[x][y]];
  if(i<absorb[j])out=y;else for(int w=1;w<=n;w++)if(candidate[w]&&rho[w]==target&&iter(w,h)==z){assert(out<0);out=w;}
  assert(out==op[x][y]);pairval[x][y]=pairval[y][x]=out;decoded_pairs++;
  if(i)assert(rho[op[G0[i-1]][y]]<=target);if(j)assert(rho[op[x][G0[j-1]]]<=target);
 }
 // List all minimally forbidden words, by adjoining a variable to a canonical word.
 set<W>border;for(auto&entry:rank)for(int j=0;j<(int)G.size();j++){
  W w=entry.first;w[j]++;if(rank.count(w))continue;bool ok=true;
  for(int i=0;i<(int)G.size();i++)if(w[i]){W v=w;v[i]--;if(!rank.count(v)){ok=false;break;}}
  if(ok)border.insert(w);
 }
 map<W,int>rules;int pure_c=0,pure_higher=0;
 auto pure=[&](const W&w){if(w[0])return false;for(int j=1;j<(int)G.size();j++)if(w[j]&&T[G[j]]==G[j])return false;return true;};
 for(auto&entry:rank)if(pure(entry.first))pure_c++;assert(pure_c<=s+1);
 for(const W&w:border){int out=-1,truth=0,len=0;vector<int>args;
  for(int j=0;j<(int)G.size();j++)for(int i=0;i<w[j];i++){truth=op[truth][G[j]];args.push_back(G[j]);len++;}
  if(w[0]){W v=w;v[0]--;out=T[rank.at(v)];}
  else if(!pure(w)){out=e;for(int x:args)out=op[out][phi[x]];}
  else if(len==2){out=pairval[args[0]][args[1]];assert(out>=0);}
  else if(len>=3){assert(len<=s+1);out=code_output(args,truth);pure_higher++;relations++;}
  assert(out==truth);rules.emplace(w,out);
 }
 assert(pure_higher<=pow((double)pure_c,1.5)+pure_c*log2((double)pure_c)+1e-8);
 // Reconstruct arbitrary products by strictly descending canonical rewrites.
 for(int x=0;x<=n;x++)for(int y=x;y<=n;y++){
  W w=Crec[x];for(int j=0;j<(int)G.size();j++)w[j]+=Crec[y][j];
  while(!rank.count(w)){
   W v=w;bool changed=true;while(changed){changed=false;for(int j=0;j<(int)G.size();j++)if(v[j]){W u=v;u[j]--;if(!rank.count(u)){v=u;changed=true;break;}}}
   W next=w;const W&rep=Crec[rules.at(v)];for(int j=0;j<(int)G.size();j++)next[j]+=rep[j]-v[j];assert(lessw(next,w));w=next;
  }
  assert(rank.at(w)==op[x][y]);
 }
 codecs++;
}
void check(){total++;for(int i=0;i<=n;i++)for(int j=0;j<=n;j++)op[i][j]=n-a[n-i][n-j];
 for(int x=0;x<=n;x++)for(int y=x;y<=n;y++)for(int z=y;z<=n;z++)assert(op[op[x][y]][z]==op[x][op[y][z]]&&op[op[x][z]][y]==op[x][op[y][z]]);
 for(int r=1;r<=n;r++){vector<int>power={r};while(op[power.back()][r]>power.back())power.push_back(op[power.back()][r]);codec(r,power);}}
void go(size_t p){if(p==cells.size()){check();return;}auto [i,j]=cells[p];int lo=max(a[i-1][j],a[i][j-1]);for(int x=lo;x<=i;x++){a[i][j]=a[j][i]=x;if(j!=n-1||rowok(i))go(p+1);}}
int main(int argc,char**argv){int cap=argc>1?stoi(argv[1]):8;assert(cap>=1&&cap<=10);for(n=1;n<=cap;n++){
 total=codecs=decoded_pairs=relations=landmark_cells=parent_codes=marker_count=0;cells.clear();for(auto&row:a)fill(begin(row),end(row),0);for(int i=0;i<=n;i++)a[i][n]=a[n][i]=i;for(int i=1;i<n;i++)for(int j=i;j<n;j++)cells.emplace_back(i,j);go(0);
 cout<<"n="<<n<<" monoids="<<total<<" codecs="<<codecs<<" generator_pairs="<<decoded_pairs<<" higher_relations="<<relations<<" landmarks="<<landmark_cells<<" parents="<<parent_codes<<" markers="<<marker_count<<" PASS"<<endl;}}
