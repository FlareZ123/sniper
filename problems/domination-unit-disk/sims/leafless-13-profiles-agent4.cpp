// g++ -O3 -std=c++17 leafless-13-profiles-agent4.cpp -o profiles
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using U=unsigned;constexpr int N=13,full=(1<<N)-1;
using G=array<U,N>;using Poly=array<int,N+1>;
const Poly targetD{0,0,0,54,270,702,1188,1395,1161,686,283,78,13,1};
int binom(int n,int k){if(k<0||k>n)return 0;int b=1;for(int i=1;i<=k;i++)b=b*(n-i+1)/i;return b;}
int pc(U x){return __builtin_popcount(x);}int first(U x){return __builtin_ctz(x);}
int C[N+1][N+1];
Poly dom(const G&g,int z=N){U E[N];int k=0;for(int i=0;i<z;i++){bool min=1;for(int j=0;j<z;j++)if(i!=j&&(g[i]&g[j])==g[j]&&(g[i]!=g[j]||j<i)){min=0;break;}if(min)E[k++]=g[i];}Poly P{},D{};P[N]=1;U un[1<<N];un[0]=0;for(int s=1;s<(1<<k);s++){U b=s&-s;un[s]=un[s^b]|E[first(b)];P[N-pc(un[s])]+=(pc(s)&1)?-1:1;}for(int i=0;i<=N;i++)for(int j=i;j<=N;j++)D[i]+=P[j]*C[j][i];return D;}
void edge(G&g,int i,int j){g[i]|=1u<<j;g[j]|=1u<<i;}
uint64_t total=0,noPair=0,top=0,domPass=0;vector<pair<G,int>> survive;
void check(G g,int z){total++;
 // All low-degree centers and hubs have fixed neighborhoods.
 for(int i=0;i<z;i++)if(pc(g[i])<3)return;
 for(int i=0;i<z;i++)for(int j=0;j<i;j++)if((g[i]|g[j])==full)return;noPair++;
 auto F=dom(g,z);for(int i=0;i<=N;i++)if(F[i]<targetD[i])return;top++;
 // Maximal completion; no possible actual graph has more dominating sets.
 G h=g;U out=full^((1<<z)-1);for(int i=z;i<N;i++)h[i]|=out;
 auto M=dom(h);for(int i=0;i<=N;i++)if(M[i]<targetD[i])return;domPass++;
 survive.push_back({g,z});
}
void comp(G g,int z,int i,int type){int h=z-3;if(i==N){check(g,z);return;}for(int t=type;t<(1<<h);t++){G k=g;for(int j=0;j<h;j++)if(t>>j&1)edge(k,i,j+3);comp(k,z,i+1,t);}}
int main(){for(int i=0;i<=N;i++)for(int j=0;j<=i;j++)C[i][j]=binom(i,j);
 for(auto ns:vector<array<U,3>>{{25,26,28},{41,42,52},{11,19,28},{35,11,52},{7,11,13},{7,11,21}}){G g{};for(int i=0;i<N;i++)g[i]=1<<i;U used=0;for(int i=0;i<3;i++){used|=ns[i];for(int j=0;j<N;j++)if(i!=j&&(ns[i]>>j&1))edge(g,i,j);}int z=pc(used);assert(used==(1u<<z)-1);
 vector<pair<int,int>> pairs;for(int i=3;i<z;i++)for(int j=3;j<i;j++)pairs.push_back({i,j});auto t0=total,n0=noPair,p0=top,d0=domPass;
 for(int s=0;s<(1<<(int)pairs.size());s++){G h=g;for(int i=0;i<(int)pairs.size();i++)if(s>>i&1)edge(h,pairs[i].first,pairs[i].second);comp(h,z,z,0);}
 cout<<"pattern="<<ns[0]<<","<<ns[1]<<","<<ns[2]<<" z="<<z<<" fixed profiles="<<total-t0<<" noPair="<<noPair-n0<<" top="<<top-p0<<" max="<<domPass-d0<<endl;
 }
 cerr<<"survivors="<<survive.size()<<endl;assert(survive.size()==10340);
 for(auto [g,z]:survive){cout<<z;for(U x:g)cout<<" "<<x;cout<<"\n";}
}
