#include <bits/stdc++.h>
using namespace std; constexpr int m=7,a=12,INF=1000000; using A=array<int,m>; using Mat=array<A,m>;
struct Edge{int r,u,c;};
// Regimes from high-star population bound for nonstar heavies >=6:
// no star>=5; exactly one five; two fives; one six.
int caps[4][a]={{4,4,4,4,3,3,3,3,3,3,3,3},
{5,4,4,3,3,3,3,3,3,3,3,3},
{5,5,3,3,3,3,3,3,3,3,3,3},
{6,4,4,3,3,3,3,3,3,3,3,3}};
int table[13][7][7][4];
int bound(int h,int s,int d,int k){vector<Edge> ed;for(int r=0;r<a;r++)for(int u=r+1;u<a;u++)if(r+u<6)ed.push_back({r,u,6-r-u});ed.push_back({0,0,1});
 vector<int>w[a];for(int r=0;r<h;r++)w[r].push_back(h-r);for(int i=0;i<s;i++)w[0].push_back(1);for(int i=0;i<d;i++){w[0].push_back(2);w[1].push_back(1);}for(auto&v:w)sort(v.begin(),v.end());
 int deg[a]={},ans=INF;for(auto e:ed){deg[e.r]++;if(e.u!=e.r)deg[e.u]++;}
 for(int mask=0;mask<(1<<(int)ed.size());mask++){int n[a],c=0;copy(deg,deg+a,n);for(int j=0;j<(int)ed.size();j++)if(mask>>j&1){auto e=ed[j];c+=e.c;n[e.r]--;if(e.u!=e.r)n[e.u]--;}
  for(int r=0;r<a&&c<ans;r++){int del=max(0,n[r]+(int)w[r].size()-caps[k][r]);if(del>(int)w[r].size()){c=INF;break;}for(int j=0;j<del;j++)c+=w[r][j];}ans=min(ans,c);
 }return ans;}
void precompute(){for(int h=3;h<=12;h++)for(int s=0;s<=6;s++)for(int d=0;s+d<=6;d++)for(int k=0;k<4;k++)table[h][s][d][k]=bound(h,s,d,k);}
int main(int argc,char**argv){precompute();if(argc>1&&string(argv[1])=="table"){for(int h=6;h<=12;h++)for(int s=0;s<=6;s++)for(int d=0;s+d<=6;d++){cout<<h<<' '<<s<<' '<<d;for(int k=0;k<4;k++)cout<<' '<<table[h][s][d][k];cout<<'\n';}return 0;}
 int E,S;Mat g;uint64_t arr=0,passed=0,types[16]={};while(cin>>E>>S){for(auto&r:g)for(int&v:r)if(!(cin>>v))return 2;arr++;int mask=15;if(all_of(g.begin()+1,g.end(),[&](auto&r){return r[&r-&g[0]]>=6;})){int s=0,d=0;for(int b=1;b<m;b++){s+=g[b][0]==1;d+=g[b][0]==2;}mask=0;for(int k=0;k<4;k++)if(table[g[0][0]][s][d][k]<=S)mask|=1<<k;}types[mask]++;if(mask){passed++;if(argc>1){cout<<E<<' '<<S;for(auto&r:g)for(int v:r)cout<<' '<<v;cout<<'\n';}}}
 cerr<<"DONE arrays="<<arr<<" pass="<<passed<<" excluded="<<arr-passed<<" types";for(int i=0;i<16;i++)cerr<<' '<<types[i];cerr<<'\n';}
