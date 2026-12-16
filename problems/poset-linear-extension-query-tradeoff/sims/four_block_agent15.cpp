// Exact certificate for the four-child graph-entropy bound for H*.
// Compile: g++ -O3 -std=c++17 four_block.cpp -o four_block && ./four_block
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
using namespace std;
using V=array<int,4>;
int pi[4][4];
vector<int> sg;
int agree(int i,int j){return 63^(sg[i]^sg[j]);}
int tri[24][24][24];
vector<int> components(int mask,int S){
 vector<int> out;
 while(S){int seed=S&-S,seen=0,todo=seed;
  while(todo){int x=__builtin_ctz((unsigned)todo);todo&=todo-1;
   if(seen>>x&1)continue;seen|=1<<x;
   for(int y=0;y<4;y++)if(y!=x&&(S>>y&1)&&!(seen>>y&1)&&(mask>>pi[x][y]&1))todo|=1<<y;
  }out.push_back(seen);S^=seen;
 }return out;
}
int rankcost(int mask,int S){
 if(__builtin_popcount((unsigned)S)<=1)return 0;
 auto C=components(mask,S);
 if(C.size()>1){int v=0;for(int c:C)v+=rankcost(mask,c);return v;}
 auto D=components(63^mask,S);
 if(D.size()>1){int v=D.size()-1;for(int d:D)v+=rankcost(mask,d);return v;}
 assert(S==15);return 1; // P4 lower rank cost
}
bool path4(int mask){
 if(__builtin_popcount((unsigned)mask)!=3)return false;
 int deg[4]={};for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)if(mask>>pi[i][j]&1)deg[i]++,deg[j]++;
 sort(deg,deg+4);return deg[0]==1&&deg[1]==1&&deg[2]==2&&deg[3]==2&&components(mask,15).size()==1;
}
bool matching(int mask){
 if(__builtin_popcount((unsigned)mask)!=2)return false;
 int deg[4]={};for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)if(mask>>pi[i][j]&1)deg[i]++,deg[j]++;
 return all_of(deg,deg+4,[](int d){return d==1;});
}
// Special profiles proved by complement entropy and inclusion in the paper.
bool exceptional(const array<int,64>& h){
 if(h[0]!=114||h[63]!=7)return false;
 for(int M=0;M<64;M++)if(matching(M)&&h[M]==3&&h[63^M]==9){
  for(int P=0;P<64;P++)if(path4(P)&&h[P]==9&&h[63^P]==3&&(P&M)==M){
   array<int,64> expect{};expect[0]=114;expect[63]=7;expect[M]=3;expect[63^M]=9;expect[P]=9;expect[63^P]=3;
   if(h==expect)return true;
  }
 }return false;
}
int main(){
 int k=0;for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)pi[i][j]=pi[j][i]=k++;
 V p={0,1,2,3};do{V r{};for(int i=0;i<4;i++)r[p[i]]=i;int s=0;for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)if(r[i]<r[j])s|=1<<pi[i][j];sg.push_back(s);}while(next_permutation(p.begin(),p.end()));
 assert(sg.size()==24&&sg[0]==63);
 int cost[64],prime[64];fill(prime,prime+64,-1);vector<int> pm;
 for(int i=0;i<64;i++){cost[i]=rankcost(i,15);bool primeg=components(i,15).size()==1&&components(63^i,15).size()==1;assert(primeg==path4(i));if(primeg){prime[i]=pm.size();pm.push_back(i);}}
 assert(pm.size()==12);
 for(int i=0;i<24;i++)for(int j=0;j<24;j++)for(int k=0;k<24;k++)tri[i][j][k]=agree(i,j)&agree(i,k);
 vector<array<int,3>> Btrip;vector<array<int,2>> Bpair;
 for(int i=0;i<5;i++)for(int j=i+1;j<5;j++){Bpair.push_back({i,j});for(int k=j+1;k<5;k++)Btrip.push_back({i,j,k});}
 assert(Btrip.size()==10&&Bpair.size()==10);
 struct Anchor{int i,j,mask;};vector<Anchor>A;
 for(int i=0;i<24;i++)for(int j=i;j<24;j++)A.push_back({i,j,agree(0,i)&agree(0,j)});
 assert(A.size()==300);
 long long bs=0,base_under=0,corrected_under=0;int minimum=1000;array<int,5>B{};
 auto rec=[&](auto&&rec,int i,int lo)->void{
  if(i<5){for(int x=lo;x<24;x++){B[i]=x;rec(rec,i+1,x);}return;}
  bs++;int ordinary=0;array<int,12> ob{};
  for(auto t:Btrip){int mask=tri[B[t[0]]][B[t[1]]][B[t[2]]];ordinary+=4*cost[mask];if(prime[mask]>=0)ob[prime[mask]]+=4;}
  if(ordinary>=57)return;
  int single[24]{};array<array<int,12>,24> sb{};
  for(int a=0;a<24;a++)for(auto t:Bpair){int mask=tri[a][B[t[0]]][B[t[1]]];single[a]+=3*cost[mask];if(prime[mask]>=0)sb[a][prime[mask]]+=3;}
  for(auto a:A){int v=ordinary+single[0]+single[a.i]+single[a.j];if(v>=57)continue;
   array<int,12> hist=ob;for(int j=0;j<12;j++)hist[j]+=sb[0][j]+sb[a.i][j]+sb[a.j][j];
   for(int b:B){int mask=a.mask&agree(0,b);v+=3*cost[mask];if(prime[mask]>=0)hist[prime[mask]]+=3;}
   if(v>=57)continue;base_under++;
   for(int j=0;j<12;j++){int q=prime[63^pm[j]];assert(q>=0);if(j<q)v+=min(hist[j],hist[q]);}
   minimum=min(minimum,v);if(v>=57)continue;corrected_under++;
   array<int,64> h{};
   for(auto t:Btrip)h[tri[B[t[0]]][B[t[1]]][B[t[2]]]]+=4;
   for(int a0:{0,a.i,a.j})for(auto t:Bpair)h[tri[a0][B[t[0]]][B[t[1]]]]+=3;
   for(int b:B)h[a.mask&agree(0,b)]+=3;
   assert(accumulate(h.begin(),h.end(),0)==145&&exceptional(h));
   cout<<"exception ";for(int j=0;j<64;j++)if(h[j])cout<<j<<":"<<h[j]<<",";cout<<"\n";
  }
 };
 rec(rec,0,0);
 assert(bs==98280&&base_under==1935&&corrected_under==3&&minimum==51);
 cout<<"PASS: ordinary multisets="<<bs<<" anchor multisets="<<A.size()<<" raw assignments="<<bs*A.size()<<" base below 57="<<base_under<<" corrected below 57="<<corrected_under<<" all three exact complementary-profile witnesses\n";
}
