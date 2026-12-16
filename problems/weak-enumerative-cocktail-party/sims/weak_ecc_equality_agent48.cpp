// Independent diagnostic: canonical color-incidence multisets for m=2,3.
// Compile: g++ -O3 -std=c++17 weak_ecc_equality_agent48.cpp -o check && ./check
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
using U=uint32_t;
struct Audit {
 int m,n,b,N,maxmask,target; vector<int> powb; vector<vector<int64_t>> memo;
 vector<int> masks; uint64_t assignments=0, minima=0; array<uint64_t,4> eqtype{};
 Audit(int m):m(m),n(2*m),b(m+1),N(1),maxmask((1<<n)-1),target(m==2?2:6) {
  for(int j=0;j<n;++j){powb.push_back(N);N*=b;}
  memo.assign(maxmask+2, vector<int64_t>(N,-1));
 }
 int weight(int mask) { int w=0; for(int j=0;j<n;++j) if(mask>>j&1)w+=powb[j]; return w; }
 int maxmult(int mask,int state) {int q=m;for(int j=0;j<n;++j)if(mask>>j&1)q=min(q,state/powb[j]%b);return q;}
 int64_t ways(int mask,int state) {
  if(!state)return 1;if(mask>maxmask)return 0;
  auto &z=memo[mask][state];if(z>=0)return z;z=0;
  int w=weight(mask),q=maxmult(mask,state);for(int k=0;k<=q;++k)z+=ways(mask+1,state-k*w);return z;
 }
 int expected(const vector<U>& L) {
  U C=L[0]&L[1]; for(int i=1;i<m;++i)if((L[2*i]&L[2*i+1])!=C)return 0;
  int q=__builtin_popcount(C),t=m-q;
  if(t==0)return 1;
  U extras=(L[0]|L[1])&~C;
  for(int i=1;i<m;++i)if(((L[2*i]|L[2*i+1])&~C)!=extras)return 0;
  if(t==1)return 2;
  if(t==2 && (m==2||m==3)) {
   set<U> partitions;
   for(int i=0;i<m;++i){U a=L[2*i]&~C,b=L[2*i+1]&~C;partitions.insert(min(a,b));}
   if(int(partitions.size())==m)return 3;
  }
  return 0;
 }
 int count(const vector<U>& L,int i,U used) {
  if(i==m)return 1;
  int z=0;U A=L[2*i]&~used,B=L[2*i+1]&~used;
  for(U aa=A;aa;aa&=aa-1){U a=aa&-aa;for(U bb=B;bb;bb&=bb-1){U b=bb&-bb;z+=count(L,i+1,used|a|b);if(z>target)return target+1;}}
  return z;
 }
 void inspect(){++assignments;vector<U>L(n,0);for(int c=0;c<(int)masks.size();++c)for(int j=0;j<n;++j)if(masks[c]>>j&1)L[j]|=U(1)<<c;
  int actual=count(L,0,0),e=expected(L);if(actual<target || (actual==target)!=(e!=0)){cerr<<"FAIL m="<<m<<" count="<<actual<<" class="<<e<<" masks:";for(int x:masks)cerr<<" "<<x;cerr<<"\n";exit(1);} if(actual==target){++minima;++eqtype[e];}
 }
 void visit(int mask,int state){if(!state){inspect();return;}if(mask>maxmask)return;int w=weight(mask),q=maxmult(mask,state);for(int k=0;k<=q;++k){if(ways(mask+1,state-k*w))visit(mask+1,state-k*w);if(k<q)masks.push_back(mask);}for(int k=0;k<q;++k)masks.pop_back();}
 void run(){int64_t predicted=ways(1,N-1);visit(1,N-1);assert(assignments==uint64_t(predicted));cout<<"m="<<m<<" assignments="<<assignments<<" equality="<<minima<<" identical="<<eqtype[1]<<" singleton="<<eqtype[2]<<" partition="<<eqtype[3]<<" PASS\n";}
};
int main(){for(int m:{2,3})Audit(m).run();}
