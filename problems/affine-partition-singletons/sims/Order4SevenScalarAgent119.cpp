#include <array>
#include <vector>
#include <set>
#include <map>
#include <unordered_map>
#include <algorithm>
#include <iostream>
#include <cstdint>
#include <cassert>
using namespace std;
using Eval=array<unsigned char,18>;using Key=array<unsigned char,54>;using Weights=vector<vector<int>>;
int mu[4]={1,4,16,13},inv[17],pw[17][17];
int mod(int x){x%=17;return x<0?x+17:x;}
int mon(int t,int d,int j){return t==17?int(j==d):pw[t][j];}
Weights weights(const vector<int>&nodes,int d){int n=d+1;assert((int)nodes.size()==n);vector<vector<int>> a(n,vector<int>(2*n));for(int i=0;i<n;++i){for(int j=0;j<n;++j)a[i][j]=mon(nodes[i],d,j);a[i][i+n]=1;}for(int j=0;j<n;++j){int i=j;while(i<n&&!a[i][j])++i;assert(i<n);swap(a[i],a[j]);int z=inv[a[j][j]];for(int &x:a[j])x=x*z%17;for(i=0;i<n;++i)if(i!=j){z=a[i][j];for(int k=0;k<2*n;++k)a[i][k]=mod(a[i][k]-z*a[j][k]);}}Weights w(18,vector<int>(n));for(int t=0;t<18;++t)for(int i=0;i<n;++i)for(int j=0;j<n;++j)w[t][i]=(w[t][i]+mon(t,d,j)*a[j][n+i])%17;return w;}
uint32_t T[8][17][17];uint8_t costL[17][17],costH[17][17][17];int cubeL[17][17],mincost[17];vector<pair<int,int>> D[17];
const vector<int> H={0,1,17},L={2,3,4,5,6,7,8,9,10,11,12,13,14,15,16};
vector<int> nodes12;Weights w12;map<int,Weights> w8;set<Key> sols;
uint64_t qtested=0,qgood=0,p8anchors=0,p8good=0,p12good=0;
void init(){for(int a=0;a<17;++a){pw[a][0]=1;for(int j=1;j<=16;++j)pw[a][j]=pw[a][j-1]*a%17;for(int b=1;b<17;++b)if(a*b%17==1)inv[a]=b;}
 T[0][0][0]=1;for(int n=1;n<=7;++n)for(int a=0;a<17;++a)for(int b=0;b<17;++b)for(int c=0;c<17;++c)if(T[n-1][a][b]>>c&1)for(int x:mu)T[n][(a+x)%17][(b+pw[x][2])%17]|=1u<<((c+pw[x][3])%17);
 for(int a=0;a<17;++a){mincost[a]=4;for(int b=0;b<17;++b){int c0=-1,k0=-1;for(int c=0;c<17;++c){for(int n=0;n<=3;++n)if(T[n][a][b]>>c&1){assert(c0<0||(c0==c&&k0==3-n));c0=c;k0=3-n;}for(int n=4;n<=7;++n)if(T[n][a][b]>>c&1)costH[a][b][c]|=1u<<(7-n);}cubeL[a][b]=c0;if(c0>=0){D[a].push_back({b,k0});costL[a][b]=k0;mincost[a]=min(mincost[a],k0);}}assert(mincost[a]<=3);}
 nodes12.assign(L.begin(),L.begin()+13);w12=weights(nodes12,12);
}
void checkP8(const Eval&h4,Eval&h8,const vector<int>&nodes,const Weights&w,int budget){++p8anchors;Eval h12{};for(int t:L){if(find(nodes.begin(),nodes.end(),t)==nodes.end()){int v=0;for(int i=0;i<9;++i)v+=w[t][i]*h8[nodes[i]];h8[t]=v%17;int c=cubeL[h4[t]][h8[t]];if(c<0)return;budget+=costL[h4[t]][h8[t]];if(budget>3)return;}h12[t]=cubeL[h4[t]][h8[t]];assert(h12[t]<17);}
 ++p8good;for(int t:{15,16}){int v=0;for(int i=0;i<13;++i)v+=w12[t][i]*h12[nodes12[i]];if(v%17!=h12[t])return;}
 int possible=1u<<budget;for(int t:H){int v=0,z=0;for(int i=0;i<9;++i)v+=w[t][i]*h8[nodes[i]];h8[t]=v%17;for(int i=0;i<13;++i)z+=w12[t][i]*h12[nodes12[i]];h12[t]=z%17;int cm=costH[h4[t]][h8[t]][h12[t]],r=0;for(int i=0;i<=3;++i)if(possible>>i&1)r|=cm<<i;possible=r&15;if(!possible)return;}if(!(possible&8))return;++p12good;
 Key k{};copy(h4.begin(),h4.end(),k.begin());copy(h8.begin(),h8.end(),k.begin()+18);copy(h12.begin(),h12.end(),k.begin()+36);assert(sols.insert(k).second);
}
void checkP4(const Eval&h4){++qtested;int cost=0;for(int t:L)cost+=mincost[h4[t]];if(cost>3)return;++qgood;
 vector<int> order=L;sort(order.begin(),order.end(),[&](int a,int b){int x=D[h4[a]].size(),y=D[h4[b]].size();return x!=y?x<y:a<b;});vector<int> nodes(order.begin(),order.begin()+9);sort(nodes.begin(),nodes.end());int mask=0;for(int t:nodes)mask|=1u<<t;auto it=w8.find(mask);if(it==w8.end())it=w8.emplace(mask,weights(nodes,8)).first;auto&w=it->second;Eval h8{};int remain=cost;for(int t:nodes)remain-=mincost[h4[t]];
 auto rec=[&](auto&&self,int i,int budget)->void{if(i==9){checkP8(h4,h8,nodes,w,budget);return;}int t=nodes[i];for(auto [v,k]:D[h4[t]])if(budget+k+remain<=3){h8[t]=v;self(self,i+1,budget+k);}};rec(rec,0,0);
}
int main(int argc,char**argv){init();Eval h4{};int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):17;for(int a=lo;a<hi;++a){for(int b=0;b<17;++b)for(int c=0;c<17;++c)for(int d=0;d<17;++d)for(int e=0;e<17;++e){for(int t=0;t<17;++t)h4[t]=(a+t*(b+t*(c+t*(d+t*e))))%17;h4[17]=e;checkP4(h4);}cerr<<"a "<<a<<" quartics "<<qtested<<" feasible P1 "<<qgood<<" P2 anchors "<<p8anchors<<" light P2 "<<p8good<<" scalar solutions "<<sols.size()<<endl;}
 cout<<"quartics "<<qtested<<" feasible P1 "<<qgood<<" P2 anchors "<<p8anchors<<" light P2 "<<p8good<<" scalar solutions "<<sols.size()<<endl;
 set<Key> expected;vector<Eval> qs;for(int t=0;t<18;++t)for(int c:mu){Eval q{};for(int u=0;u<18;++u){int l=t==17?(u==17?0:1):(u==17?1:mod(u-t));q[u]=c*pw[l][4]%17;}qs.push_back(q);}
 for(int i=0;i<72;++i)for(int j=i;j<72;++j)for(int k=j;k<72;++k){Key v{};for(int t=0;t<18;++t)for(int a=1;a<=3;++a)v[(a-1)*18+t]=(pw[qs[i][t]][a]+pw[qs[j][t]][a]+pw[qs[k][t]][a])%17;if(v[0]>=lo&&v[0]<hi)expected.insert(v);}
 size_t extra=0,missing=0;for(auto&x:sols)extra+=!expected.count(x);for(auto&x:expected)missing+=!sols.count(x);cout<<"expected "<<expected.size()<<" extra "<<extra<<" missing "<<missing<<endl;
 assert(!extra&&!missing&&sols==expected);if(lo==0&&hi==17)assert(qtested==1419857&&qgood==1398016&&p8anchors==37191256&&p8good==65040&&sols.size()==64824);
}
