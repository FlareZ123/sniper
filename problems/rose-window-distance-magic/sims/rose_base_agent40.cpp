// Exact finite exclusion of R_24(8,19), Agent40, 2026-12-03.
// g++ -O3 -std=c++17 rose_base_agent40.cpp -o rose_base && ./rose_base
#include <cassert>
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <vector>
#include <unordered_set>
#include <algorithm>
using namespace std;
int rows[24][7]={{-1,-1,0,1,-1,0,-1},{1,1,0,0,1,-1,1},{0,-1,0,0,0,1,-1},{0,0,0,1,-1,-1,0},{1,0,1,0,1,0,0},{0,-1,0,1,-1,0,0},{1,0,1,0,0,-1,0},{0,-1,1,1,0,0,0},{1,0,0,0,0,-1,1},{0,-1,1,0,0,0,-1},{0,0,0,1,0,-1,1},{1,0,0,-1,1,0,0},{0,0,0,-1,0,0,0},{-1,0,0,0,0,0,0},{0,1,-1,-1,1,0,1},{-1,0,-1,-1,0,1,-1},{-1,1,-1,0,0,0,0},{0,1,-1,-1,1,1,0},{-1,0,-1,0,-1,1,-1},{0,1,0,0,0,0,0},{0,0,0,0,0,1,0},{0,0,0,0,-1,0,0},{0,0,1,0,0,0,0},{0,0,0,0,0,0,1}};
int x[7],y[7],unit[7]; vector<int> at[7]; long long nodes[7];
long long full=0; unordered_set<uint64_t> masks;
constexpr uint64_t ALL=(1ull<<48)-1;
int mod(int i){return (i%24+24)%24;}
void check_basis(){
 vector<int> X,Y;int rowof[48];fill(rowof,rowof+48,-1);
 for(int i=0;i<48;i++)if((i%2==0)==(i<24)){rowof[i]=X.size();X.push_back(i);}else Y.push_back(i);
 assert(X.size()==24&&Y.size()==24);
 for(int v:Y){
  vector<int> nbr;
  if(v<24)nbr={mod(v+1),mod(v-1),24+v,24+mod(v-8)};
  else {int i=v-24;nbr={24+mod(i+19),24+mod(i-19),i,mod(i+8)};}
  for(int j=0;j<7;j++){int s=0;for(int u:nbr){assert(rowof[u]>=0);s+=rows[rowof[u]][j];}assert(s==0);}
 }
 for(int j=0;j<24;j++){
  int count=0,last=-1,sum=0;
  for(int k=0;k<7;k++)if(rows[j][k]){count++;last=k;sum+=rows[j][k];}
  assert(last>=0&&sum%2!=0);
  at[last].push_back(j);
  if(count==1){assert(abs(rows[j][last])==1);assert(!unit[last]);unit[last]=rows[j][last];}
 }
 for(int k=0;k<7;k++)assert(unit[k]);assert(unit[0]==-1);
}
bool second(int k,uint64_t used,uint64_t available){
 int constants[24],coef[24],cnt=0;
 for(int j:at[k]){int s=0;for(int h=0;h<k;h++)s+=rows[j][h]*y[h];constants[cnt]=s;coef[cnt++]=rows[j][k];}
 uint64_t rem=available&~used;
 if(k==0)rem&=-rem; // transitivity: smallest available label at fixed unit row
 while(rem){int idx=__builtin_ctzll(rem);rem&=rem-1;int v=(2*idx-47)*unit[k];y[k]=v;uint64_t m=used;bool ok=true;
 for(int j=0;j<cnt;j++){int s=v*coef[j]+constants[j];if(abs(s)>47){ok=false;break;}assert(s%2!=0);uint64_t bit=1ull<<((s+47)/2);if(!(available&bit)||(m&bit)){ok=false;break;}m|=bit;}
 if(!ok)continue;if(k==6){assert(m==available);return true;}if(second(k+1,m,available))return true;
 }return false;
}
void rec(int k,uint64_t used){++nodes[k];int constants[24],coef[24],cnt=0;for(int j:at[k]){int s=0;for(int h=0;h<k;h++)s+=rows[j][h]*x[h];constants[cnt]=s;coef[cnt++]=rows[j][k];}
 for(int v=k==0?47:-47;v<=47;v+=2){x[k]=v;uint64_t m=used;bool ok=true;for(int j=0;j<cnt;j++){int s=v*coef[j]+constants[j];if(abs(s)>47){ok=false;break;}assert(s%2!=0);uint64_t bit=1ull<<((s+47)/2);if(m&bit){ok=false;break;}m|=bit;}if(!ok)continue;
 if(k==6){assert(__builtin_popcountll(m)==24);++full;if(masks.insert(m).second&&second(0,0,ALL^m)){puts("FOUND");for(int v:x)printf("%d ",v);puts("");for(int v:y)printf("%d ",v);puts("");exit(1);}}
 else rec(k+1,m);
 }}
int main(){check_basis();rec(0,0);printf("no solution: masks %zu full %lld\n",masks.size(),full);for(long long v:nodes)printf("%lld ",v);puts("");assert(masks.size()==22997&&full==188496);}
