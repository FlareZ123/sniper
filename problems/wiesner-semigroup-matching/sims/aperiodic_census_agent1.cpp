// Exhaust all commutative aperiodic semigroup tables with zero labeled 0,
// idempotents labeled 0,...,k-1. Usage: c++ -O3 -std=c++17 ... -o census;
// ./census 7 [k]; counts across all k are fixed-label tables, not isomorphism classes.
#include <array>
#include <algorithm>
#include <iostream>
#include <cstdlib>
#include <cstdint>
using namespace std;
constexpr int MAX=8; using T=array<array<int,MAX>,MAX>;
int n,k; uint64_t nodes=0,leaves=0,aper=0,minimal=0,failures=0,strictfails=0,weakfails=0; int bestdiff=100;
void setval(T&a,int i,int j,int z){a[i][j]=a[j][i]=z;}
bool allowed(int i,int j,int v){if(i==0||j==0)return v==0;if(i==j)return (i<k)==(v==i);return true;}
bool propagate(T&a){bool again=true;while(again){again=false;for(int x=0;x<n;x++)for(int y=0;y<n;y++)if(a[x][y]>=0)for(int z=x+1;z<n;z++)if(a[y][z]>=0){int i=a[x][y],j=a[y][z];int l=a[i][z],r=a[x][j];if(l>=0&&r>=0){if(l!=r)return false;}else if(l>=0){if(!allowed(x,j,l))return false;setval(a,x,j,l);again=true;}else if(r>=0){if(!allowed(i,z,r))return false;setval(a,i,z,r);again=true;}}}return true;}
int omega(T const&a,int x){int y=x;for(int i=0;i<n;i++){int z=a[x][y];if(y==z)return y;y=z;}return -1;}
int matching(T const&a,bool strict){int best=0;for(int x=0;x<n;x++)for(int y=x+1;y<n;y++){int p[MAX]={},q[MAX]={};for(int z=0;z<n;z++){if(z!=y&&(!strict||z!=x))p[a[x][z]]++;if(z!=x&&(!strict||z!=y))q[a[y][z]]++;}int r=0;for(int z=0;z<n;z++)r+=min(p[z],q[z]);best=max(best,r);}return best;}
void print(T const&a){for(int i=0;i<n;i++){for(int j=0;j<n;j++)cout<<a[i][j]<<' ';cout<<'\n';}}
void check(T const&a){leaves++;int e[MAX];for(int i=0;i<n;i++){e[i]=omega(a,i);if(e[i]<0)return;}aper++;T b=a;bool mind=true;for(int i=0;i<n;i++)for(int j=0;j<n;j++){int z=a[i][j];if(i==j)b[i][j]=i;else if(z!=i&&z!=j)b[i][j]=e[z];if(i>=k&&z!=i&&z>=k)mind=false;}for(int x=0;x<n;x++)for(int y=0;y<n;y++)for(int z=0;z<n;z++)if(b[b[x][y]][z]!=b[x][b[y][z]]){cerr<<"not a semilattice\n";print(a);exit(1);}if(mind){minimal++;for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(i!=j&&a[i][j]!=b[i][j])exit(2);}int r=matching(a,true),s=matching(b,true),w=matching(a,false);if(r<s){strictfails++;if(strictfails<=3){cout<<"strict fail n="<<n<<" r="<<r<<" s="<<s<<" weak="<<w<<'\n';print(a);print(b);}}if(w<s){weakfails++;if(weakfails<=3){cout<<"weak fail n="<<n<<" r="<<r<<" s="<<s<<" weak="<<w<<'\n';print(a);print(b);}}if(r<(n-1)/2)failures++;bestdiff=min(bestdiff,r-s);}
void dfs(T a){nodes++;if(!propagate(a))return;int bi=-1,bj=-1;for(int i=1;i<n;i++)if(a[i][i]<0){bi=bj=i;break;}if(bi<0)for(int i=1;i<n&&bi<0;i++)for(int j=i+1;j<n;j++)if(a[i][j]<0){bi=i;bj=j;break;}if(bi<0){check(a);return;}for(int v=0;v<n;v++)if(allowed(bi,bj,v)){T b=a;setval(b,bi,bj,v);dfs(b);}}
int main(int argc,char**argv){n=argc>1?atoi(argv[1]):5;if(n<2||n>MAX)return 1;for(k=1;k<=n;k++){if(argc>2&&k!=atoi(argv[2]))continue;T a;for(auto&r:a)r.fill(-1);for(int i=0;i<n;i++)setval(a,0,i,0);for(int i=1;i<k;i++)setval(a,i,i,i);dfs(a);cerr<<"n="<<n<<" k="<<k<<" nodes="<<nodes<<" leaves="<<leaves<<" aper="<<aper<<" minimal="<<minimal<<" strictfails="<<strictfails<<" weakfails="<<weakfails<<" actualfails="<<failures<<" bestdiff="<<bestdiff<<"\n";}}
