// Independent deletion-fiber diagnostic. Dual triangular recursion with row pruning
// follows the repository's formal_integrality_fast_agent36.cpp.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
using Key=vector<int>;
using Table=vector<vector<int>>;
int a[13][13],n;vector<pair<int,int>> cells;uint64_t total;
map<Key,array<int,4>> fiber;
int val(int i,int j){return n-a[n-i][n-j];}
bool rowok(int r){for(int i=1;i<=r;i++)for(int j=max(i,r);j<n;j++)for(int k=j;k<n;k++){int x=a[a[i][j]][k];if(x!=a[a[i][k]][j])return false;if(j==r&&x!=a[a[j][k]][i])return false;}return true;}
bool dec(int r){for(int i=1;i<r;i++)for(int j=i;j<r;j++)if(val(i,j)==r)return true;return false;}
Key remove_rank(int r){Key b;for(int i=1;i<=n;i++)if(i!=r)for(int j=i;j<=n;j++)if(j!=r){int v=val(i,j);b.push_back(v-(v>=r));}return b;}
Table matrix(Key const& k,int m){Table b(m+1,vector<int>(m+1));int t=0;for(int i=1;i<=m;i++){b[0][i]=b[i][0]=i;for(int j=i;j<=m;j++)b[i][j]=b[j][i]=k[t++];}return b;}
bool assoc(Table const& b){int m=b.size()-1;for(int i=1;i<=m;i++)for(int j=i;j<=m;j++)for(int k=j;k<=m;k++){int x=b[b[i][j]][k];if(x!=b[b[i][k]][j]||x!=b[b[j][k]][i])return false;}return true;}
void check(){total++;int p=val(1,1);if(p==1){int z=n;while(z>0&&val(1,z)==z)z--;if(!z){fiber[remove_rank(1)][3]++;return;}int f=val(1,z),r=z;while(r>1&&val(1,r-1)==f)r--;if(r==z&&!dec(r))return; // This is a stripped case, not a u=0 source.
fiber[remove_rank(r)][3]++;return;}int e=1;while(val(1,e)!=e)e++;int r=e,t=0;if(p!=e){int h=1;while(val(1,h)!=e)h++;r=h;while(!dec(r))r++;assert(r<e);t=r==h?2:1;}fiber[remove_rank(r)][t]++;}
void go(size_t p){if(p==cells.size()){check();return;}auto [i,j]=cells[p];int lo=max(a[i-1][j],a[i][j-1]);for(int x=lo;x<=i;x++){a[i][j]=a[j][i]=x;if(j!=n-1||rowok(i))go(p+1);}}
int main(int argc,char**argv){int maxn=argc>1?stoi(argv[1]):9;uint64_t all=0;for(n=2;n<=maxn;n++){fill(&a[0][0],&a[0][0]+13*13,0);cells.clear();fiber.clear();total=0;for(int i=0;i<=n;i++)a[i][n]=a[n][i]=i;for(int i=1;i<n;i++)for(int j=i;j<n;j++)cells.emplace_back(i,j);go(0);int maxnon=0,maxjoint=0,maxassoc=0;uint64_t nc=0,ac=0;for(auto &[b,k]:fiber){int s=k[0]+k[1]+k[2];auto B=matrix(b,n-1);bool isassoc=assoc(B);assert(s<=2);assert(k[3]<=1+isassoc);if(!isassoc){nc++;assert(s+k[3]<=2);if(k[3])assert(!s);maxjoint=max(maxjoint,s+k[3]);}else{ac++;assert(s+k[3]<=4);maxassoc=max(maxassoc,s+k[3]);}maxnon=max(maxnon,s);}all+=total;cout<<n<<" monoids "<<total<<" max_nonidem "<<maxnon<<" max_joint_nonassoc "<<maxjoint<<" max_joint_assoc "<<maxassoc<<" base_keys_nonassoc "<<nc<<" assoc "<<ac<<endl;}cout<<"PASS "<<all<<" source monoids, n=2.."<<maxn<<endl;}
