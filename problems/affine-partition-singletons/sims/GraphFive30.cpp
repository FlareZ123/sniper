#include <bits/stdc++.h>
using namespace std;
constexpr int q=17, full=(1<<17)-1;
int mod(int x){x%=17;return x<0?x+17:x;}
int inv(int x){for(int y=1;y<17;y++)if(mod(x*y)==1)return y;abort();}
int rot(int x,int a){return ((uint32_t(x)<<a)|(uint32_t(x)>>(17-a)))&full;}
vector<array<int,18>> group(){vector<array<int,18>> g;for(int a=0;a<17;a++)for(int b=0;b<17;b++)for(int c=0;c<17;c++)for(int d=0;d<17;d++)if(mod(a*d-b*c)&&(a?a:b?b:c?c:d)==1){array<int,18> p;for(int i=0;i<18;i++){int x=i==17?0:1,y=i==17?1:i;int u=mod(a*x+b*y),v=mod(c*x+d*y);p[i]=u?mod(v*inv(u)):17;}g.push_back(p);}assert(g.size()==4896);return g;}
int slope[4],shiftv[17][4],iv[17],used[4],count_slope[17],ys[17],chosenmask;
uint64_t nodes=0,leaves=0,allleaves=0;
int maxline=0;
void dfs(int unassigned,int sat){nodes++;if(!unassigned){leaves++;if(leaves<=20){cout<<"WIT mask "<<chosenmask<<" f";for(int y:ys)cout<<' '<<y;cout<<"\n";}return;}
 int best=-1,domain=0,nd=18;for(int m=unassigned;m;m&=m-1){int x=__builtin_ctz((unsigned)m),bad=0;for(int i=0;i<4;i++)bad|=rot(used[i],shiftv[x][i]);int a=full^bad;if(sat){int b=0;for(int s=sat;s;s&=s-1)b|=1<<mod(x*__builtin_ctz((unsigned)s));a&=~b;}int d=__builtin_popcount((unsigned)a);if(!d)return;if(d<nd){best=x;domain=a;nd=d;if(d==1)break;}}
 int x=best;for(int m=domain;m;m&=m-1){int y=__builtin_ctz((unsigned)m),s=mod(y*iv[x]);assert(count_slope[s]<4);ys[x]=y;for(int i=0;i<4;i++)used[i]|=1<<mod(y-shiftv[x][i]);count_slope[s]++;dfs(unassigned^(1<<x),sat|(count_slope[s]==4?(1<<s):0));count_slope[s]--;for(int i=0;i<4;i++)used[i]^=1<<mod(y-shiftv[x][i]);}}
int main(int argc,char**argv){auto g=group();for(int x=1;x<17;x++)iv[x]=inv(x);set<int> seen;int rep=0;for(int i=2;i<17;i++)for(int j=i+1;j<17;j++){int mask=(1<<17)|3|(1<<i)|(1<<j);if(seen.count(mask))continue;for(auto&p:g){int v=0;for(int k=0;k<18;k++)if(mask>>k&1)v|=1<<p[k];seen.insert(v);}int id=rep++;if(argc>1&&atoi(argv[1])!=id)continue;int z=0;for(int k=0;k<17;k++)if(mask>>k&1)slope[z++]=k;assert(z==4);for(int x=0;x<17;x++)for(int k=0;k<4;k++)shiftv[x][k]=mod(x*slope[k]);chosenmask=mask;for(int k=0;k<4;k++)used[k]=1;fill(count_slope,count_slope+17,0);nodes=leaves=0;dfs(full^1,0);cout<<"REP "<<id<<" mask "<<mask<<" nodes "<<nodes<<" leaves "<<leaves<<"\n";allleaves+=leaves;}cout<<"TOTAL reps "<<rep<<" leaves "<<allleaves<<"\n";}
