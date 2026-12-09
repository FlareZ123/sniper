#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
int a[12][12], n; uint64_t raw=0, assoc=0; vector<pair<int,int>> cells;
bool ok(){for(int i=1;i<n;i++)for(int j=i;j<n;j++)for(int k=j;k<n;k++){int x=a[a[i][j]][k];if(x!=a[a[i][k]][j]||x!=a[a[j][k]][i])return false;}return true;}
void go(size_t p){if(p==cells.size()){raw++;if(!ok())return;assoc++;for(int i=1;i<=n;i++)for(int j=i;j<=n;j++)cout<<char('0'+n-a[n-i][n-j]);cout<<'\n';return;}auto [i,j]=cells[p];int lo=max(a[i-1][j],a[i][j-1]);for(int x=lo;x<=i;x++){a[i][j]=a[j][i]=x;go(p+1);}}
int main(int argc,char**argv){n=argc>1?stoi(argv[1]):8;assert(n<=9);for(int i=0;i<=n;i++)a[i][n]=a[n][i]=i;for(int i=1;i<n;i++)for(int j=i;j<n;j++)cells.emplace_back(i,j);go(0);cerr<<n<<" raw "<<raw<<" assoc "<<assoc<<'\n';}
