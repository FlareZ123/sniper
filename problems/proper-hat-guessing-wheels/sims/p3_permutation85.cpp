#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;const int N=6,FULL=63;int pc[64];using M=array<int,6>;
// Effective bipartite incidence matrix, rows outer colours and columns centres.
// Decompose its ten edges into two size-five partial permutation matchings.
bool split(const M&E){vector<pair<int,int>>edges;for(int a=0;a<6;a++)for(int b=0;b<6;b++)if(E[a]>>b&1)edges.emplace_back(a,b);assert(edges.size()==10);auto dfs=[&](auto&&self,int i,int a0,int b0,int a1,int b1,int n0,int n1)->bool{if(i==10)return n0==5&&n1==5;auto [a,b]=edges[i];if(n0<5&&!(a0>>a&1)&&!(b0>>b&1)&&self(self,i+1,a0|1<<a,b0|1<<b,a1,b1,n0+1,n1))return true;if(n1<5&&!(a1>>a&1)&&!(b1>>b&1)&&self(self,i+1,a0,b0,a1|1<<a,b1|1<<b,n0,n1+1))return true;return false;};return dfs(dfs,0,0,0,0,0,0,0);}
int main(){for(int s=0;s<64;s++)pc[s]=__builtin_popcount(s);for(int mode=0;mode<3;mode++){
 M P{},Q{},E{};P[0]=FULL&~(1|(1<<(mode==0?1:2)));P[1]=FULL&~(2|(1<<(mode==2?2:0)));int UP=(FULL^P[0])|(FULL^P[1]);long long pcount=0,psplit=0,qcount=0,qsplit=0;bool found=false;map<pair<int,int>,long long> types;
 auto doP=[&](){int col[6]={};for(int a=0;a<6;a++){E[a]=(FULL^P[a])&~(1<<a);for(int b=0;b<6;b++)col[b]+=E[a]>>b&1;}for(int b=0;b<6;b++)if(col[b]>2)return;pcount++;if(!split(E))return;psplit++;
  vector<int> opts[6];for(int c=0;c<6;c++)for(int s=0;s<64;s++)if(!(s>>c&1)&&(pc[s]==3||(pc[s]==4&&!(UP&(FULL^s))))){bool ok=true;for(int a=0;a<6;a++)if(pc[P[a]&s]>2)ok=false;if(ok)opts[c].push_back(s);}
  int rows[6]={};auto dfs=[&](auto&&self,int c,int nt)->void{if(nt>2||nt+6-c<2)return;if(c==6){if(nt!=2)return;for(int b=0;b<6;b++)if(rows[b]<3)return;qcount++;M F;for(int c=0;c<6;c++)F[c]=(FULL^Q[c])&~(1<<c);if(!split(F))return;qsplit++;int UQ=0;for(int c=0;c<6;c++)if(pc[Q[c]]==4)UQ|=FULL^Q[c];types[{pc[UP],pc[UQ]}]++;if(!found){found=true;cout<<"witness mode "<<mode<<" P rows";for(int s:P)cout<<' '<<s;cout<<" Q cols";for(int s:Q)cout<<' '<<s;cout<<'\n';}return;}
   for(int s:opts[c]){bool ok=true;for(int b=0;b<6;b++){rows[b]+=s>>b&1;if(rows[b]+5-c<3)ok=false;}Q[c]=s;if(ok)self(self,c+1,nt+(pc[s]==4));for(int b=0;b<6;b++)rows[b]-=s>>b&1;}
  };dfs(dfs,0,0);
 };
 auto rec=[&](auto&&self,int a)->void{if(a==6){doP();return;}for(int s=0;s<64;s++)if(pc[s]==3&&!(s>>a&1)){P[a]=s;self(self,a+1);}};rec(rec,2);cout<<"mode "<<mode<<" P "<<pcount<<" splittable "<<psplit<<" PQ "<<qcount<<" both splittable "<<qsplit<<"\n";for(auto [k,v]:types)cout<<"types "<<k.first<<','<<k.second<<": "<<v<<'\n';}}
