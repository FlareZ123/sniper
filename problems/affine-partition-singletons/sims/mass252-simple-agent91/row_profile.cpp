#include <array>
#include <algorithm>
#include <bit>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
constexpr unsigned Q=17,FULL=(1u<<Q)-1;
int m[7],need[17],cap[7][17],shift[7][17],zval[7][17][17];unsigned ys[17];uint64_t nodes=0,leaves=0;
int nchoose(int n,int k){if(n<k)return 0;int r=1;for(int j=1;j<=k;++j)r=r*(n-j+1)/j;return r;}
void dfs(unsigned xs);
void pick(unsigned xs,int x,unsigned cand,unsigned chosen,int k){
 if(k==0){for(unsigned u=chosen;u;u&=u-1){int y=countr_zero(u);for(int j=0;j<7;++j)--cap[j][zval[j][x][y]];}
 ys[x]=chosen;dfs(xs|(1u<<x));
 for(unsigned u=chosen;u;u&=u-1){int y=countr_zero(u);for(int j=0;j<7;++j)++cap[j][zval[j][x][y]];}return;}
 while(popcount(cand)>=k){unsigned v=cand&(-cand);cand^=v;pick(xs,x,cand,chosen|v,k-1);}
}
void dfs(unsigned xs){++nodes;if(xs==FULL){++leaves;for(int x=0;x<17;++x)for(unsigned u=ys[x];u;u&=u-1)cout<<17*x+countr_zero(u)<<' ';cout<<'\n';return;}
 int best=-1,nb=1000000;unsigned avail=0;
 for(unsigned u=FULL^xs;u;u&=u-1){int x=countr_zero(u);unsigned z=0;for(int y=0;y<17;++y){bool ok=true;for(int j=0;j<7;++j)if(!cap[j][zval[j][x][y]]){ok=false;break;}if(ok)z|=1u<<y;}
 int n=nchoose(popcount(z),need[x]);if(n<nb){best=x;nb=n;avail=z;if(n<=1)break;}}
 if(!nb)return;pick(xs,best,avail,0,need[best]);}
int main(){for(int&x:need)cin>>x;for(int j=0;j<7;++j){int a,b;cin>>a>>b;assert(b);for(int&x:cap[j])cin>>x;for(int x=0;x<17;++x)for(int y=0;y<17;++y)zval[j][x][y]=(a*x+b*y)%17;}
 dfs(0);cerr<<"nodes="<<nodes<<" leaves="<<leaves<<'\n';}
