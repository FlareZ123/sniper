#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <vector>
using namespace std;constexpr int P=17;
int mod(int a){a%=P;return a<0?a+P:a;}int inv(int a){for(int i=1;i<P;i++)if(mod(i*a)==1)return i;abort();}int powm(int a,int b){int r=1;while(b--)r=mod(r*a);return r;}
int e[7][7]={{1},{0,0},{11,0,4},{0,0,0,0},{9,0,5,0,4},{0,0,0,0,0,0},{13,1,1,6,1,8,0}};
int m[17],q[17],baseval[17],lag[17][17],r[17],D=5,M,cap;uint64_t nodes=0,sols=0;map<vector<int>,uint64_t> hist;
void dfs(int i,int sum){if(sum>M)return;if(i>D){nodes++;int s=sum;for(int x=D+1;x<P;x++){int v=baseval[x];for(int j=0;j<=D;j++)v+=lag[x][j]*(r[j]-baseval[j]);r[x]=mod(v);if(r[x]>cap)return;s+=r[x];if(s>M)return;}if(s==M){sols++;vector<int> a(r,r+P);sort(a.begin(),a.end());hist[a]++;}return;}for(int x=0;x<=min(cap,M-sum);x++){r[i]=x;dfs(i+1,sum+x);}}
int main(int argc,char**argv){M=atoi(argv[1]);cap=argc>2?atoi(argv[2]):15;D=argc>3?atoi(argv[3]):5;assert(D>=4&&D<=7);for(int x=D+1;x<P;x++)for(int j=0;j<=D;j++){int z=1;for(int i=0;i<=D;i++)if(i!=j)z=mod(z*(x-i)*inv(mod(j-i)));lag[x][j]=z;}
 for(int t=0;t<=P;t++){int c[7]{};for(int i=0;i<=6;i++){if(t==P)c[i]=e[i][i];else for(int j=i;j>=0;j--)c[i]=mod(c[i]*t+e[i][j]);}m[0]=6;for(int j=1;j<=16-D-1;j++){int v=0;for(int i=1;i<=min(j-1,6);i++)v+=(i%2?1:-1)*c[i]*m[j-i];if(j<=6)v+=(j%2?1:-1)*j*c[j];m[j]=mod(v);}for(int x=0;x<P;x++){int v=0;for(int j=0;j<=16-D-1;j++)v-=m[j]*powm(x,16-j);baseval[x]=mod(v);}nodes=sols=0;hist.clear();dfs(0,0);cout<<"direction "<<t<<" mass "<<M<<" cap "<<cap<<" degreefree "<<D<<" prefixes "<<nodes<<" solutions "<<sols<<" hist "<<hist.size()<<"\n";if(t==1)for(auto&[h,n]:hist){for(int x:h)cout<<x<<",";cout<<" count "<<n<<"\n";}cout.flush();}
}
