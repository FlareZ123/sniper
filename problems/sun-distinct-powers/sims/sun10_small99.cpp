#include <cassert>
#include <iostream>
#include <vector>
using namespace std;
int p,n,a[10],b[10]; bool distinct; long long tested=0,bad=0;
bool dfs(int i,int mask,int *ys){if(i==n)return true;for(int j=0;j<n;++j)if(!(mask>>j&1)){if(j&&a[j-1]==a[j]&&!(mask>>(j-1)&1))continue;int y=a[j]*b[i]%p;bool ok=true;for(int k=0;k<i;++k)if(ys[k]==y)ok=false;if(ok){ys[i]=y;if(dfs(i+1,mask|1<<j,ys))return true;}}return false;}
void rec(int i,int x){if(i==n){++tested;int ys[10];if(!dfs(0,0,ys)){++bad;if(bad<=20){for(int j=0;j<n;++j)cout<<a[j]<<",";cout<<" BAD\n";}}return;}for(int y=x;y<p;++y){a[i]=y;rec(i+1,y+distinct);}}
int main(int argc,char**argv){if(argc<5||argc>13)return 2;p=stoi(argv[1]);distinct=stoi(argv[2]);n=argc-3;assert(n<=10);for(int i=0;i<n;++i)b[i]=stoi(argv[i+3]);a[0]=1;rec(1,1+distinct);cout<<"p="<<p<<" n="<<n<<" distinct="<<distinct<<" tested="<<tested<<" bad="<<bad<<endl;return bad?1:0;}
