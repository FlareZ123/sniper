#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;using U=uint64_t;
int p,n,a[10],w[128][128],prod[10][128];vector<int>B;long long tested,hard,bad;int mx;
bool dfs(int i,U used,int mask){if(i==n)return true;for(int j=0;j<n;++j)if(!(mask>>j&1)){int v=prod[i][a[j]];if(!(used>>v&1)&&dfs(i+1,used|(U(1)<<v),mask|(1<<j)))return true;}return false;}
void rec(int i,int last,int score){if(i==n){++tested;mx=max(mx,score);if(score<n*(n-1))return;++hard;if(!dfs(0,0,0)){++bad;cerr<<"BAD";for(int k=0;k<n;++k)cerr<<" "<<a[k];cerr<<"\n";}return;}for(int x=last;x<=p-(n-i);++x){int t=score;for(int j=0;j<i;++j)t+=w[a[j]][x];a[i]=x;rec(i+1,x+1,t);}}
int main(int argc,char**argv){p=atoi(argv[1]);for(int i=2;i<argc;++i)B.push_back(atoi(argv[i]));n=B.size();assert(p<=61&&n<=9);for(int x=1;x<p;++x)for(int y=1;y<p;++y)for(int r:B)for(int s:B)if(r!=s&&r*x%p==s*y%p)++w[x][y];for(int i=0;i<n;++i)for(int x=1;x<p;++x)prod[i][x]=B[i]*x%p;a[0]=1;rec(1,2,0);cout<<"p="<<p<<" n="<<n<<" tested="<<tested<<" hard="<<hard<<" bad="<<bad<<" mx="<<mx<<"\n";return bad>0;}
