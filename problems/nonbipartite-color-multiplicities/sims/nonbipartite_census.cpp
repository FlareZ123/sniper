// Exact normalized-A/B census of three disjoint perfect matchings.
// Usage: ./nonbipartite_census min_n max_n
#include <algorithm>
#include <array>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using Mask=uint32_t;
int n,N; Mask ALL; vector<int> lengths; int aa[24],bb[24],cc[24],comp[24];
vector<uint32_t> perfect,nearPerfect;
vector<pair<int,int>> targets[13];
uint64_t total,connected,allK4,failEven,failConnected,failOdd;
uint64_t failures[13][13][13];
int maxC;
int firstbit(Mask s){return __builtin_ctz(s);}
// All AB matchings using every vertex of mask, counted by B-edges.
void precompute(){
 perfect.assign(ALL+1,0); nearPerfect.assign(ALL+1,0);perfect[0]=1;
 for(Mask s=1;s<=ALL;s++){
  if(__builtin_popcount(s)&1)continue;
  int x=firstbit(s);Mask rest=s^(1u<<x);
  if(rest&(1u<<aa[x]))perfect[s]|=perfect[rest^(1u<<aa[x])];
  if(rest&(1u<<bb[x]))perfect[s]|=perfect[rest^(1u<<bb[x])]<<1;
  // Either lowest vertex is matched, or it is one of the two holes.
  if(rest&(1u<<aa[x]))nearPerfect[s]|=nearPerfect[rest^(1u<<aa[x])];
  if(rest&(1u<<bb[x]))nearPerfect[s]|=nearPerfect[rest^(1u<<bb[x])]<<1;
  for(Mask t=rest;t;t&=t-1)nearPerfect[s]|=perfect[rest^(1u<<firstbit(t))];
 }
}
Mask em[13];
// OR all possible B counts when exactly c C edges are used; early stop if all requested B counts reached.
uint32_t quotaBits[13];
uint32_t collect(int k,int left,Mask rem,uint32_t goal,uint32_t got){
 if(!left)return got|nearPerfect[rem];
 for(int i=k;i<=n-left;i++){
  got=collect(i+1,left-1,rem^em[i],goal,got);
  if((got&goal)==goal)break;
 }
 return got;
}
void printGraph(int a,int b,int c,bool conn,bool k4){
 cout<<"FAIL n="<<n<<" quotas="<<a<<","<<b<<","<<c<<" lengths=";
 for(int l:lengths)cout<<l<<",";cout<<" C=";
 for(int i=0;i<N;i++)if(i<cc[i])cout<<i<<"-"<<cc[i]<<",";
 cout<<" connected="<<conn<<" allK4="<<k4<<"\n";
}
int parent[13];int root(int x){while(x!=parent[x])x=parent[x];return x;}
void inspect(){
 total++;
 int r=lengths.size();for(int i=0;i<r;i++)parent[i]=i;
 for(int i=0;i<N;i++)if(i<cc[i]){int x=root(comp[i]),y=root(comp[cc[i]]);if(x!=y)parent[x]=y;}
 bool conn=true,k4=true;int sizes[13]={};
 for(int i=0;i<r;i++){int j=root(i);if(j!=root(0))conn=false;sizes[j]+=lengths[i];}
 for(int j=0;j<r;j++)if(sizes[j]!=0&&sizes[j]!=2)k4=false;
 connected+=conn; allK4+=k4;
 // A sorted quota triple suffices because the full census permits arbitrary color labels.
 // c=1 is covered by the analytic theorem; test it as well as a diagnostic.
 if(k4)return;
 for(int c=1;c<=maxC;c++){
  uint32_t goal=quotaBits[c],got=collect(0,c,ALL,goal,0);
  if((got&goal)==goal)continue;
  for(auto [a,b]:targets[c])if(!(got&(1u<<b))){
   bool even=!(a%2&&b%2&&c%2);if(even){if(failEven<8)printGraph(a,b,c,conn,k4);failEven++;}else{if(failOdd<8)printGraph(a,b,c,conn,k4);failOdd++;}
   if(conn)failConnected++;failures[a][b][c]++;
  }
 }
}
void enumerate(Mask s,int i){
 if(!s){inspect();return;}
 int x=firstbit(s);Mask rest=s^(1u<<x);Mask allowed=rest&~((1u<<aa[x])|(1u<<bb[x]));
 for(Mask t=allowed;t;t&=t-1){int y=firstbit(t);cc[x]=y;cc[y]=x;em[i]=(1u<<x)|(1u<<y);enumerate(rest^(1u<<y),i+1);}
}
void profile(){
 int start=0,j=0;for(int l:lengths){int m=2*l;for(int i=0;i<m;i++){
  aa[start+i]=start+(i^1);bb[start+i]=start+(i%2?(i+1)%m:(i+m-1)%m);comp[start+i]=j;}
  start+=m;j++;}
 precompute();uint64_t old=total;enumerate(ALL,0);cout<<"profile";for(int l:lengths)cout<<" "<<l;cout<<" cases="<<total-old<<" cumulative="<<total<<"\n"<<flush;
}
void partitions(int rem,int mx){if(!rem){profile();return;}for(int l=min(rem,mx);l>=2;l--)if(rem-l!=1){lengths.push_back(l);partitions(rem-l,l);lengths.pop_back();}}
int main(int argc,char**argv){int lo=argc>1?atoi(argv[1]):3,hi=argc>2?atoi(argv[2]):9;if(lo<2||hi>11||lo>hi)return 1;for(n=lo;n<=hi;n++){
 N=2*n;ALL=(1u<<N)-1;maxC=(n-1)/3;total=connected=allK4=failEven=failConnected=failOdd=0;for(int a=0;a<13;a++)for(int b=0;b<13;b++)for(int c=0;c<13;c++)failures[a][b][c]=0;
 for(int c=0;c<13;c++){targets[c].clear();quotaBits[c]=0;}
 for(int c=1;c<=maxC;c++)for(int b=c;b<=n-1-c-b;b++){int a=n-1-b-c;targets[c].emplace_back(a,b);quotaBits[c]|=1u<<b;}
 auto t=chrono::steady_clock::now();partitions(n,n);
 cout<<"SUMMARY n="<<n<<" total="<<total<<" connected="<<connected<<" allK4="<<allK4<<" failOdd="<<failOdd<<" failEven="<<failEven<<" failConnected="<<failConnected<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-t).count()<<"\n";
 for(int a=1;a<n;a++)for(int b=1;b<=a;b++)for(int c=1;c<=b;c++)if(failures[a][b][c])cout<<"  quota "<<a<<","<<b<<","<<c<<" failures="<<failures[a][b][c]<<"\n";cout<<flush;
 }}
