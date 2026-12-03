#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <cstdint>
#include <map>
#include <set>
#include <cassert>
using namespace std;
using Mask=__uint128_t;
const int N=12, X=10,Y=11, ALL=(1<<12)-1;
int edgeid[N][N];
struct PM{array<int,N> mate; Mask mask;};
vector<PM> P;
void gen(int rem,PM m){if(!rem){P.push_back(m);return;}int a=__builtin_ctz((unsigned)rem);rem^=1<<a;for(int b=a+1;b<N;b++)if((rem>>b&1)&&((a^1)!=b)){PM z=m;z.mate[a]=b;z.mate[b]=a;z.mask|=Mask(1)<<edgeid[a][b];gen(rem^(1<<b),z);}}
array<int,4> sel;
uint64_t tests[5]={},surv[5]={},onepass=0,allpass=0,compnodes=0;
int forb[N];
bool path_forb(int cur,int target,int start,int pm,int cm,int k){forb[cur]|=pm;for(int c=0;c<k;c++)if(!(cm>>c&1)){int v=P[sel[c]].mate[cur];if(v==target)return true;if(v==start||(pm>>(v/2)&1))continue;if(path_forb(v^1,target,start,pm|(1<<(v/2)),cm|(1<<c),k))return true;}return false;}
constexpr uint32_t skip[5]={0x55555555u,0x33333333u,0x0f0f0f0fu,0x00ff00ffu,0x0000ffffu};
uint32_t extend(uint32_t dp,int allow){uint32_t d=dp;for(int c=0;c<5;c++)if(allow>>c&1)d|=(dp&skip[c])<<(1<<c);return d;}
bool hall(int start,int target,int k){fill(forb,forb+N,0);if(path_forb(start,target,start,0,0,k))return false;int ban=1<<target;for(int c=0;c<k;c++)ban|=1<<P[sel[c]].mate[target];uint32_t dp=1;for(int z=0;z<N;z++)if(!(ban>>z&1)){int allow=31&~forb[z];dp=extend(dp,allow);if(dp>>31&1)return true;}return false;}
bool possible(int k){return hall(X,Y,k)&&hall(Y,X,k);}
vector<array<int,N>> grp;
void group(){array<int,5> p={0,1,2,3,4};do{for(int f=0;f<64;f++){array<int,N> g;for(int i=0;i<6;i++)for(int j=0;j<2;j++)g[2*i+j]=2*(i==5?5:p[i])+(j^(f>>i&1));grp.push_back(g);}}while(next_permutation(p.begin(),p.end()));}
Mask permute(PM const&m,array<int,N>const&g){Mask z=0;for(int i=0;i<N;i++)if(i<m.mate[i])z|=Mask(1)<<edgeid[g[i]][g[m.mate[i]]];return z;}
int adj[N],col[N][N],bad[N][N],allow[N][N];
void setedge(int a,int b,int c){adj[a]|=1<<b;adj[b]|=1<<a;col[a][b]=col[b][a]=c;}
void deledge(int a,int b){adj[a]^=1<<b;adj[b]^=1<<a;col[a][b]=col[b][a]=-1;}
void init(){fill(adj,adj+N,0);for(auto &row:col)fill(row,row+N,-1);for(int c=0;c<5;c++)setedge(2*c,2*c+1,c);for(int c=0;c<4;c++)for(int a=0;a<N;a++){int b=P[sel[c]].mate[a];if(a<b)setedge(a,b,c+5);}}
void nearpm(int rem,int free,int used){if(!rem){if(__builtin_popcount((unsigned)free)==2){int a=__builtin_ctz((unsigned)free),b=__builtin_ctz((unsigned)(free^(1<<a)));bad[a][b]|=31&~used;bad[b][a]=bad[a][b];}return;}int a=__builtin_ctz((unsigned)rem);rem^=1<<a;if(__builtin_popcount((unsigned)free)<2)nearpm(rem,free|(1<<a),used);int s=rem&adj[a];while(s){int b=__builtin_ctz((unsigned)s);s^=1<<b;int c=1<<col[a][b];if(!(used&c))nearpm(rem^(1<<b),free,used|c);}}
bool rainbow(int rem,int used){if(!rem)return true;int a=__builtin_ctz((unsigned)rem);rem^=1<<a;int s=adj[a]&rem;while(s){int b=__builtin_ctz((unsigned)s);s^=1<<b;int c=1<<col[a][b];if(!(used&c)&&rainbow(rem^(1<<b),used|c))return true;}return false;}

int covered[N];
bool localHall(){for(int a=0;a<N;a++){uint32_t dp=1u<<covered[a];for(int b=0;b<N;b++)if(a!=b&&col[a][b]<0)dp=extend(dp,allow[a][b]);if(!(dp>>31&1))return false;}return true;}
bool complete(){compnodes++;if(rainbow(ALL,0))return false;int bestv=-1,bestc=-1,bestn=99,bestmask=0;for(int a=0;a<N;a++)for(int c=0;c<5;c++)if(!(covered[a]>>c&1)){int z=0;for(int b=0;b<N;b++)if(a!=b&&col[a][b]<0&&(allow[a][b]>>c&1))z|=1<<b;int n=__builtin_popcount((unsigned)z);if(!n)return false;if(n<bestn){bestn=n;bestv=a;bestc=c;bestmask=z;}}if(bestv<0)return true;if(!localHall())return false;int a=bestv,c=bestc;int olda=covered[a];while(bestmask){int b=__builtin_ctz((unsigned)bestmask);bestmask^=1<<b;int oldb=covered[b];setedge(a,b,c);covered[a]|=1<<c;covered[b]|=1<<c;if(complete())return true;covered[a]=olda;covered[b]=oldb;deledge(a,b);}return false;}
bool check(){init();for(auto&row:bad)fill(row,row+N,0);nearpm(ALL,0,0);for(int a=0;a<N;a++){uint32_t dp=1;int goal=31; if(a<10){goal^=1<<(a/2);dp=1u<<(1<<(a/2));}for(int b=0;b<N;b++){allow[a][b]=0;if(a==b||col[a][b]>=0)continue;int forbidden=bad[a][b];allow[a][b]=31&~forbidden;dp=extend(dp,allow[a][b]);}if(!(dp>>31&1))return false;}
onepass++;for(int a=0;a<N;a++)covered[a]=a<10?1<<(a/2):0;if(complete()){allpass++;cout<<"COUNTEREXAMPLE\n";for(int a=0;a<N;a++)for(int b=a+1;b<N;b++)if(col[a][b]>=0)cout<<a<<" "<<b<<" "<<col[a][b]<<"\n";return true;}return false;}
int main(int argc,char**argv){int only=argc>1?atoi(argv[1]):-1;int j=0;for(int a=0;a<N;a++)for(int b=a+1;b<N;b++)edgeid[a][b]=edgeid[b][a]=j++;gen(ALL,PM{});group();cerr<<"P="<<P.size()<<" group="<<grp.size()<<"\n";map<Mask,int> ix;for(int i=0;i<(int)P.size();i++)ix[P[i].mask]=i;vector<int> orb(P.size(),-1);vector<vector<int>> stabs(P.size());for(int i=0;i<(int)P.size();i++)if(orb[i]<0){for(int g=0;g<(int)grp.size();g++){auto z=permute(P[i],grp[g]);orb[ix.at(z)]=i;if(z==P[i].mask)stabs[i].push_back(g);}}for(int i=0;i<(int)P.size();i++)if(orb[i]==i){cerr<<"orbit "<<i<<" stab="<<stabs[i].size()<<"\n";if(only!=-1&&only!=i)continue;auto &stab=stabs[i];sel[0]=i;uint64_t rows[4]={};vector<int> orb2(P.size(),-1);for(int j=0;j<(int)P.size();j++)if(orb[j]>=i&&!(P[j].mask&P[i].mask)&&orb2[j]<0){for(int g:stab)orb2[ix.at(permute(P[j],grp[g]))]=j;}for(int j=0;j<(int)P.size();j++)if(orb2[j]==j){sel[1]=j;tests[2]++;if(!possible(2))continue;surv[2]++;rows[0]++;Mask m=P[i].mask|P[j].mask;for(int k=0;k<(int)P.size();k++)if(orb2[k]>=j&&!(P[k].mask&m)){sel[2]=k;tests[3]++;if(!possible(3))continue;surv[3]++;rows[1]++;Mask m2=m|P[k].mask;for(int l=k+1;l<(int)P.size();l++)if(orb2[l]>=j&&!(P[l].mask&m2)){sel[3]=l;tests[4]++;if(!possible(4))continue;surv[4]++;rows[2]++;if(check())return 2;}}}
 cerr<<"first="<<i<<" survivors="<<rows[0]<<","<<rows[1]<<","<<rows[2]<<" onepass="<<onepass<<" complete="<<allpass<<" nodes="<<compnodes<<"\n";}
for(int k=2;k<=4;k++)cerr<<k<<" tests="<<tests[k]<<" survive="<<surv[k]<<"\n";cerr<<"onepass="<<onepass<<" complete="<<allpass<<" nodes="<<compnodes<<"\n";}
