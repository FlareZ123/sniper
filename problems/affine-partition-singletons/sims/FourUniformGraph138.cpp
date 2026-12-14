// Enumerate all noncollinear 17-point graphs with four prescribed uniform directions.
// Compile: g++ -O3 -std=c++17 FourUniformGraph138.cpp -o fourgraph
// Run: ./fourgraph > graphs.txt
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
constexpr int p=17;using P=pair<int,int>;
int mod(int x){x%=p;return x<0?x+p:x;}
int inv[17],pw[17][17];P V[18];
int det(P a,P b){return mod(a.first*b.second-a.second*b.first);}
int idx(P a){return a.first?mod(a.second*inv[a.first]):17;}
unsigned canon(unsigned m){vector<int>S;for(int i=0;i<18;i++)if(m>>i&1)S.push_back(i);unsigned best=~0u;
 for(int a:S)for(int b:S)if(a!=b)for(int c:S)if(c!=a&&c!=b){unsigned out=0;int x=det(V[c],V[b]),y=det(V[a],V[c]);for(int i:S)out|=1u<<idx({mod(det(V[i],V[b])*y),mod(det(V[a],V[i])*x)});best=min(best,out);}return best;}
int f[17],slopes[6],ns;unsigned used[6];int rowbit[17][17][6];long long nodes,leaves,nonline;long long firstCount[17];
void emit(){++leaves;unsigned un=1u<<17;for(int a=0;a<17;a++){unsigned v=0;for(int x=0;x<17;x++)v|=1u<<mod(f[x]-a*x);if(__builtin_popcount(v)==17)un|=1u<<a;}
 if(__builtin_popcount(un)==17)return;++nonline;
 assert(__builtin_popcount(un)==4||__builtin_popcount(un)==8);
 int first=0;for(int d=1;d<=15&&!first;d++)for(int s=0;s<17;s++){int a=0;for(int x=0;x<17;x++)a+=pw[mod(f[x]-s*x)][d];if(a%17){first=d;break;}}
 assert(first==4||first==5||first==6||first==8);++firstCount[first];
 printf("%u %u",0u,un);for(int x=0;x<17;x++)printf(" %d",f[x]);puts("");
}
void rec(unsigned rows){++nodes;if(!rows){emit();return;}int best=-1,bc=18;unsigned bm=0;
 for(int x=1;x<17;x++)if(rows>>x&1){unsigned ys=0;for(int y=1;y<17;y++){bool ok=1;for(int j=0;j<ns;j++)if(used[j]&rowbit[x][y][j]){ok=0;break;}if(ok)ys|=1u<<y;}int c=__builtin_popcount(ys);if(c<bc){bc=c;best=x;bm=ys;if(c<=1)break;}}
 if(!bm)return;rows^=1u<<best;while(bm){int y=__builtin_ctz(bm);bm&=bm-1;f[best]=y;for(int j=0;j<ns;j++)used[j]|=rowbit[best][y][j];rec(rows);for(int j=0;j<ns;j++)used[j]^=rowbit[best][y][j];}}
int main(){for(int i=1;i<17;i++)for(int j=1;j<17;j++)if(i*j%17==1)inv[i]=j;
 for(int i=0;i<17;i++){V[i]={1,i};pw[i][0]=1;for(int k=1;k<=16;k++)pw[i][k]=pw[i][k-1]*i%17;}V[17]={0,1};
 set<unsigned> reps;for(int i=2;i<17;i++)reps.insert(canon(1u|2u|(1u<<17)|(1u<<i)));assert(reps.size()==3);
 const long long expect[3][4]={{5712,2176,136,238},{19448,1088,544,272},{7344,1088,0,204}};
 int n=0;for(unsigned r:reps){++n;
 vector<int>S;for(int i=0;i<18;i++)if(r>>i&1)S.push_back(i);unsigned m=0;int a=S[0],b=S[1],c=S[2],x=det(V[c],V[b]),y=det(V[a],V[c]);for(int i:S)m|=1u<<idx({mod(det(V[i],V[b])*y),mod(det(V[a],V[i])*x)});
 ns=0;for(int a=0;a<17;a++)if(m>>a&1)slopes[ns++]=a;assert(ns==3&&(m&1));for(int x=0;x<17;x++)for(int y=0;y<17;y++)for(int j=0;j<ns;j++)rowbit[x][y][j]=1u<<mod(y-slopes[j]*x);
 nodes=leaves=nonline=0;fill(firstCount,firstCount+17,0);f[0]=0;for(int j=0;j<ns;j++)used[j]=1;
 printf("# %d mask %u\n",n,m);fflush(stdout);rec((1u<<17)-2);
 cerr<<n<<" mask="<<m<<" nodes="<<nodes<<" leaves="<<leaves<<" nonlinear="<<nonline;
 int j=0;for(int d:{4,5,6,8}){assert(firstCount[d]==expect[n-1][j++]);cerr<<" first"<<d<<"="<<firstCount[d];}cerr<<'\n';
 }}
