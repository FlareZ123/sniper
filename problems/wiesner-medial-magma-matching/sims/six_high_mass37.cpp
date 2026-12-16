#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using Arr=array<int,6>;
struct Pat {Arr x; int mass, pen; array<int,15> c;};
vector<Pat> pats[6]; int pidx[6][6]; int cap[15], e[6], G[6][6]; uint64_t nodes[7]={},leaves[40]={},canonical[40]={}; int minE, maxP; bool output;
int bin(int x){return x*(x-1)/2;}
void prep(){int k=0;for(int i=0;i<6;i++)for(int j=i+1;j<6;j++)pidx[i][j]=pidx[j][i]=k++;
for(int z=0;z<6;z++)for(int v=0;v<1024;v++){Pat p{};int w=v;for(int i=0;i<6;i++)if(i!=z){p.x[i]=w%4;w/=4;p.mass+=p.x[i];}
if(z==0&&!is_sorted(p.x.begin()+1,p.x.end()))continue;
int cost=0;for(int i=0;i<6;i++)for(int j=i+1;j<6;j++){int c=i==z?p.x[j]:j==z?p.x[i]:min(p.x[i],p.x[j]);cost+=c;p.c[pidx[i][j]]=c;}p.pen=cost-2*p.mass+3;assert(p.pen>=0);if(p.pen<=maxP)pats[z].push_back(p);}
for(auto &ps:pats)sort(ps.begin(),ps.end(),[](const Pat&a,const Pat&b){return a.mass>b.mass;});}
bool canon(){Arr perm={0,1,2,3,4,5};do{bool ok=true;for(int i=1;i<6;i++)if(G[i][0]!=G[perm[i]][0])ok=false;if(!ok)continue;int cmp=0;for(int z=1;z<6&&!cmp;z++)for(int i=0;i<6;i++)if(G[i][z]!=G[perm[i]][perm[z]]){cmp=G[i][z]<G[perm[i]][perm[z]]?-1:1;break;}if(cmp>0)return false;}while(next_permutation(perm.begin()+1,perm.end()));return true;}
void dfs(int z,int E,int pen);
// Enumerate a single column by its five off-heavy coordinates. Charge pair budgets
// immediately, including the owner pair and every earlier off-heavy coordinate.
void column(int z,int i,int E,int pen,int mass,Arr &x,int counts[4]){
 if(i==6){int p=0;for(int l=1;l<=3;l++){int k=counts[l];p+=(k-1)*(k-2)/2;}if(pen+p>maxP)return;for(int j=0;j<6;j++){e[j]+=x[j];G[j][z]=x[j];}dfs(z+1,E+mass,pen+p);for(int j=0;j<6;j++)e[j]-=x[j];return;}
 if(i==z){x[i]=0;column(z,i+1,E,pen,mass,x,counts);return;}
 int lo=z==0&&i>1?x[i-1]:0;
 int hi=min({3,cap[pidx[z][i]],9-e[i]});
 for(int j=0;j<i;j++)if(j!=z&&x[j]>cap[pidx[i][j]])hi=min(hi,cap[pidx[i][j]]);
 for(int v=hi;v>=lo;v--){x[i]=v;int pmin=0;for(int l=1;l<=3;l++){if(v>=l)counts[l]++;int k=counts[l];if(k>=3)pmin+=(k-1)*(k-2)/2;}if(pmin+pen<=maxP){cap[pidx[z][i]]-=v;for(int j=0;j<i;j++)if(j!=z)cap[pidx[i][j]]-=min(v,x[j]);column(z,i+1,E,pen,mass+v,x,counts);cap[pidx[z][i]]+=v;for(int j=0;j<i;j++)if(j!=z)cap[pidx[i][j]]+=min(v,x[j]);}for(int l=1;l<=v;l++)counts[l]--;}
}
void dfs(int z,int E,int pen){nodes[z]++;if(pen>maxP)return;int budget=0,erem=0,totcap=0;for(int i=0;i<6;i++){erem+=9-e[i];for(int j=i+1;j<6;j++){totcap+=cap[pidx[i][j]];if(j>=z)budget+=cap[pidx[i][j]];}}if(E+min(budget,erem)<minE || 2*(minE-E)>totcap+3*(6-z))return;if(z==6){if(E<minE)return;int M=0;for(int i=0;i<6;i++){M+=bin(13-e[i]);for(int j=0;j<6;j++)if(i!=j)M+=bin(G[i][j]);}if(M>352)return;leaves[E]++;if(!canon())return;canonical[E]++;if(output){cout<<E<<' '<<M;for(int i=0;i<6;i++)for(int j=0;j<6;j++)cout<<' '<<(i==j?13-e[i]:G[i][j]);cout<<'\n';}return;}
 Arr x={};int counts[4]={};column(z,0,E,pen,0,x,counts);
}
int main(int argc,char**argv){minE=argc>1?atoi(argv[1]):30;output=argc>2;maxP=63-2*minE;assert(minE>=20&&minE<=31);prep();for(auto&ps:pats)cerr<<ps.size()<<' ';cerr<<'\n';fill(cap,cap+15,3);dfs(0,0,0);for(int i=0;i<7;i++)cerr<<"depth "<<i<<" "<<nodes[i]<<'\n';for(int E=minE;E<=31;E++)cerr<<"E "<<E<<" leaves "<<leaves[E]<<" canonical "<<canonical[E]<<'\n';}
