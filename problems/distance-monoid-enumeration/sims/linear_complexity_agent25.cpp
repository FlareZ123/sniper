// Exhaustive structural and translation-fiber checks, no external dependencies.
// Row-pruned reversed-order enumeration adapted from Agent36's formal_integrality_fast_agent36.cpp.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
int n, a[16][16], op[16][16];
vector<pair<int,int>> cells;
uint64_t total, codecs, witnesses, full_power, tight;
int max_cross;
// Every assigned entry has a smaller index <= r.
bool rowok(int r) {
 for(int i=1;i<=r;i++) for(int j=max(i,r);j<n;j++) for(int k=j;k<n;k++) {
  int x=a[a[i][j]][k];
  if(x!=a[a[i][k]][j]) return false;
  if(j==r && x!=a[a[j][k]][i]) return false;
 }
 return true;
}
void codec(int r,const vector<int>& power) {
 int l=power.size(), d=n-l;
 vector<int> T(n+1), rho(n+1), extra, fixed, known(n+1,0), H(n+1,0);
 for(int i=0;i<=n;i++) T[i]=op[r][i];
 for(int x:power) known[x]=1;
 known[0]=1;
 for(int i=1;i<=n;i++) if(!known[i]) extra.push_back(i);
 for(int i=0;i<=n;i++) if(T[i]==i) fixed.push_back(i);
 assert(!fixed.empty());
 for(int i=0;i<n;i++) if(T[i]==T[i+1]) H[i]=1;
 for(size_t i=0;i+1<fixed.size();i++) {assert(!H[fixed[i]]); H[fixed[i]]=1;}
 for(int i=1;i<=n;i++) rho[i]=rho[i-1]+H[i-1];
 assert(rho[n]<=d+1);
 for(int x=0;x<=n;x++) for(int y=x+1;y<=n;y++)
  if(T[x]==T[y] || (T[x]==x && T[y]==y)) assert(rho[x]<rho[y]);
 int dec[16][16];
 for(int i=0;i<=n;i++) for(int j=0;j<=n;j++) dec[i][j]=-1;
 for(int i=0;i<=n;i++) dec[0][i]=dec[i][0]=i;
 for(int x=0;x<=n;x++) {int z=x;for(int y:power){z=T[z];dec[x][y]=dec[y][x]=z;}}
 for(int s=2*n;s>=2;s--) for(int x:extra) {
  int y=s-x;if(y<x || y>n || known[y])continue;
  int target=rho[op[x][y]], u=x,v=y;
  if(T[u]==u && T[v]!=v) swap(u,v);
  int image=-1;
  if(T[u]!=u) {image=dec[T[u]][v];assert(image>=0);}
  int found=-1;
  for(int z=0;z<=n;z++) if(rho[z]==target && (image<0?T[z]==z:T[z]==image)) {
   assert(found<0);found=z;
  }
  assert(found>=0);dec[x][y]=dec[y][x]=found;
 }
 for(int i=0;i<=n;i++) for(int j=0;j<=n;j++) assert(dec[i][j]==op[i][j]);
 // The monotone array constraint is checked directly.
 for(size_t i=0;i<extra.size();i++) for(size_t j=0;j<extra.size();j++) {
  if(i)assert(rho[op[extra[i-1]][extra[j]]]<=rho[op[extra[i]][extra[j]]]);
  if(j)assert(rho[op[extra[i]][extra[j-1]]]<=rho[op[extra[i]][extra[j]]]);
 }
 codecs++;
}
void check() {
 total++;
 for(int i=0;i<=n;i++) for(int j=0;j<=n;j++) op[i][j]=n-a[n-i][n-j];
 for(int x=0;x<=n;x++) for(int y=x;y<=n;y++) for(int z=y;z<=n;z++)
  assert(op[op[x][y]][z]==op[x][op[y][z]] && op[op[x][z]][y]==op[x][op[y][z]]);
 int e[16], longest=0;
 for(int r=1;r<=n;r++) {
  vector<int> p={r};while(op[p.back()][r]>p.back())p.push_back(op[p.back()][r]);
  e[r]=p.back();longest=max(longest,(int)p.size());codec(r,p);
 }
 // Enumerate all irredundant sorted multisets by pruning insensitive suffixes.
 int k=1; vector<int> terms;
 auto dfs=[&](auto&& self,int t,int lo,int s)->void {
  assert(op[s][t]>s);
  int mult[16]={};mult[e[t]]++;
  for(int x:terms)mult[e[x]]++;
  uint64_t prod=1;int m=0,len=1+(int)terms.size();
  for(int x=1;x<=n;x++){prod*=mult[x]+1;m=max(m,mult[x]);}
  assert(prod<=(uint64_t)n+1);
  assert(longest>=m);
  if(prod==(uint64_t)n+1)tight++;
  assert((uint64_t)len*(len-m)<=2ULL*(n-len));
  if(2*len>n+1)assert(longest>=len);
  max_cross=max(max_cross,len-m);k=max(k,len);witnesses++;
  for(int x=lo;x<=n;x++) {int z=op[s][x];if(z>s && op[z][t]>z){terms.push_back(x);self(self,t,x,z);terms.pop_back();}}
 };
 for(int t=1;t<=n;t++)dfs(dfs,t,t,0);
 assert(longest<=k);
 if(2*k>n+1){assert(longest==k);full_power++;}
}
void go(size_t p) {
 if(p==cells.size()){check();return;}
 auto [i,j]=cells[p];int lo=max(a[i-1][j],a[i][j-1]);
 for(int x=lo;x<=i;x++){a[i][j]=a[j][i]=x;if(j!=n-1||rowok(i))go(p+1);}
}
int main(int argc,char**argv){
 int cap=argc>1?stoi(argv[1]):9;assert(cap>=1&&cap<=12);
 for(n=1;n<=cap;n++){
  total=codecs=witnesses=full_power=tight=0;max_cross=0;cells.clear();
  for(auto &row:a)fill(begin(row),end(row),0);
  for(int i=0;i<=n;i++)a[i][n]=a[n][i]=i;
  for(int i=1;i<n;i++)for(int j=i;j<n;j++)cells.emplace_back(i,j);
  go(0);
  cout<<"n="<<n<<" monoids="<<total<<" codecs="<<codecs<<" witnesses="<<witnesses<<" sharp_witnesses="<<tight<<" full_power="<<full_power<<" max_cross="<<max_cross<<" PASS\n";
 }
}
