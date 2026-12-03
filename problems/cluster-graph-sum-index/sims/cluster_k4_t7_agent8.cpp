// Exact enumeration of abstract rank patterns for K=4,t=7.
// Every pruning rule is proved in the accompanying manuscript.
// C++17, standard library only.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using Mask=uint32_t;
constexpr int N=7, E=21;
int idx[N][N];
vector<pair<int,int>> pairs;
vector<Mask> subset[8];
vector<int> vertexsets[8];
vector<array<int,N>> perms;
uint64_t count_stage[9]{};
uint64_t graphs=0, remaining=0;
int pc(Mask x){return __builtin_popcount(x);}
Mask pairbit(int i,int j){return Mask(1)<<idx[i][j];}
Mask clique(int v){Mask m=0;for(int e=0;e<E;e++){auto [i,j]=pairs[e];if((v>>i&1)&&(v>>j&1))m|=Mask(1)<<e;}return m;}
void setup(){
 for(int i=0;i<N;i++)for(int j=i+1;j<N;j++){idx[i][j]=idx[j][i]=pairs.size();pairs.push_back({i,j});}
 for(int v=0;v<(1<<N);v++){subset[__builtin_popcount((unsigned)v)].push_back(clique(v));vertexsets[__builtin_popcount((unsigned)v)].push_back(v);}
 array<int,N> p{};iota(p.begin(),p.end(),0);do{perms.push_back(p);}while(next_permutation(p.begin(),p.end()));
}
void check(Mask H,Mask H3,Mask H4){
 // H3 includes all pairs of rank >=3, H4 all of rank 4.
 ++count_stage[0];
 auto defect=[&](Mask s){return pc(H&s)-pc(H3&s)-pc(H4&s);};
 for(Mask s:subset[4])if(defect(s)>3)return; // no tight four-set
 for(Mask s:subset[5])if(defect(s)>4)return; // sharp five-map theorem
 ++count_stage[1];
 int r[N][N]{};int g[N]{},good[N]{};
 for(int e=0;e<E;e++){auto [i,j]=pairs[e];Mask b=Mask(1)<<e;r[i][j]=r[j][i]=(H&b)?1:(H4&b)?4:(H3&b)?3:2;if(H&b){g[i]|=1<<j;g[j]|=1<<i;}}
 for(int v=0;v<N;v++)for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)if((g[v]>>i&1)&&(g[v]>>j&1)&&r[i][j]==2){good[v]|=(1<<i)|(1<<j);good[i]|=1<<v;good[j]|=1<<v;}
 int color[N];fill(color,color+N,-1);
 for(int v=0;v<N;v++)if(color[v]<0){int q[N],a=0,b=0;q[b++]=v;color[v]=0;while(a<b){int x=q[a++];for(int y=0;y<N;y++)if(good[x]>>y&1){if(color[y]<0){color[y]=1-color[x];q[b++]=y;}else if(color[y]==color[x])return;}}}
 ++count_stage[2];
 // Gram support: local directed off-diagonal count is sum (r-2).
 for(int v=0;v<N;v++){
   int d=__builtin_popcount((unsigned)good[v]),s=0;
   for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)if((good[v]>>i&1)&&(good[v]>>j&1))s+=r[i][j]-2;
   if(s<2*(d-4))return;
   // Five pairwise orthogonal rank-one projections cannot fit in dimension 4.
   for(int z:vertexsets[5])if((z&good[v])==z && !(clique(z)&H3))return;
 }
 ++count_stage[3];
 // Induced six-cycle, every other pair rank 2.
 for(int v:vertexsets[6])if(!(clique(v)&H3)){
   bool cycle=true;for(int x=0;x<N;x++)if(v>>x&1)if(__builtin_popcount((unsigned)(g[x]&v))!=2){cycle=false;break;}
   if(cycle)return; // triangle-free, so six vertices of degree 2 form a C6
 }
 ++count_stage[4];
 // Common good-neighbor lemma at a rank-3 pair.
 for(int x=0;x<N;x++)for(int y=x+1;y<N;y++)if(r[x][y]==3){int c=good[x]&good[y];for(int u=0;u<N;u++)for(int v=u+1;v<N;v++)if((c>>u&1)&&(c>>v&1)&&r[u][v]==2)for(int z=0;z<N;z++)if(z!=u&&z!=v&&(c>>z&1)&&r[u][z]!=4&&r[v][z]!=4)return;}
 ++count_stage[5];
 // Four-reflection path: low two-step and low three-step endpoints imply rank 4 at its endpoints.
 for(int a=0;a<N;a++)for(int b=0;b<N;b++)if(r[a][b]==1)for(int c=0;c<N;c++)if(c!=a&&r[b][c]==1&&r[a][c]==2)for(int d=0;d<N;d++)if(d!=a&&d!=b&&r[c][d]==1&&r[b][d]==2&&r[a][d]==2)for(int e=0;e<N;e++)if(e!=a&&e!=b&&e!=c&&r[d][e]==1&&r[c][e]==2&&r[b][e]==2&&r[a][e]!=4)return;
 ++count_stage[6];
 // One common neighbor at a low rank-2 pair, with three mutually orthogonal extra neighbors.
 for(int v=0;v<N;v++)for(int w=0;w<N;w++)if(r[v][w]==2)for(int u=0;u<N;u++)if(r[v][u]==1&&r[w][u]==1){
   int J=0;for(int j=0;j<N;j++)if(r[v][j]==1&&r[u][j]==2&&r[w][j]==2)J|=1<<j;
   for(int z:vertexsets[3])if((J&z)==z&&!(clique(z)&(H|H3)))return;
 }
 ++count_stage[7];
 // Two common neighbors of a low rank-2 pair, independent image/row lines, plus orthogonal extra neighbor.
 for(int v=0;v<N;v++)for(int w=0;w<N;w++)if(r[v][w]==2)for(int u=0;u<N;u++)for(int z=u+1;z<N;z++)if(r[v][u]==1&&r[v][z]==1&&r[w][u]==1&&r[w][z]==1&&(r[u][z]==2||r[u][z]==3))for(int j=0;j<N;j++)if(r[v][j]==1&&r[j][u]==2&&r[j][z]==2&&r[w][j]==2)return;
 ++count_stage[8];
 ++remaining;
 cerr<<"SURVIVOR H="<<H<<" H3="<<H3<<" H4="<<H4<<'\n';
}
void enumerate_high(Mask H,const vector<int>& non,int pos,int budget,Mask H3,Mask H4){
 if(pos==(int)non.size()||budget==0){check(H,H3,H4);return;}
 enumerate_high(H,non,pos+1,budget,H3,H4);
 Mask b=Mask(1)<<non[pos];
 enumerate_high(H,non,pos+1,budget-1,H3|b,H4);
 if(budget>=2)enumerate_high(H,non,pos+1,budget-2,H3|b,H4|b);
}
int main(){
 setup();vector<bool> seen(1<<E,false);uint64_t labeled=0;
 for(Mask H=0;H<(Mask(1)<<E);H++){
   int e=pc(H);if(e<7||e>12)continue; // Mantel
   bool triangle=false;for(Mask s:subset[3])if((H&s)==s){triangle=true;break;}if(triangle)continue;
   ++labeled;if(seen[H])continue;
   ++graphs;for(const auto& p:perms){Mask m=0;for(int k=0;k<E;k++)if(H>>k&1)m|=pairbit(p[pairs[k].first],p[pairs[k].second]);seen[m]=true;}
   vector<int> non;for(int k=0;k<E;k++)if(!(H>>k&1))non.push_back(k);
   enumerate_high(H,non,0,e-7,0,0);
 }
 cout<<"labeled triangle-free graphs with 7..12 edges="<<labeled<<"; orbit representatives="<<graphs<<'\n';
 for(int i=0;i<9;i++)cout<<"stage "<<i<<": "<<count_stage[i]<<'\n';
 cout<<"remaining="<<remaining<<'\n';
 return remaining?1:0;
}
