// Exact enumeration of integer range profiles, not of affine partitions.
// g++ -O3 -std=c++17 thin_slices_range56.cpp -o /tmp/range56 && /tmp/range56
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdio>
#include <limits>
#include <set>
#include <vector>
using namespace std;
int p,h,D, a[32], pw[32][32], mom[32];
long long tested, low, high;
int minHigh, minNonconstant;
set<vector<int>> classical;
void check(){
  ++tested;
  if(*max_element(a,a+p)>=p) return; // a full line is forbidden
  int d=0;
  for(int j=0;j<p-1;++j) if(mom[j]%p){d=p-1-j;break;}
  if(d==0){for(int i=0;i<p;++i)assert(a[i]==1);return;}
  if(d>D)return;
  int pairs=0;for(int i=0;i<p;++i)pairs+=a[i]*(a[i]-1)/2;
  minNonconstant=min(minNonconstant,pairs);
  if(d<=h){assert(d==h);assert(classical.count(vector<int>(a,a+p)));++low;}
  else {assert(d==h+1);++high;minHigh=min(minHigh,pairs);}
}
void rec(int x,int rem){
  if(x==p-1){a[x]=rem;for(int j=0;j<p-1;++j)mom[j]+=rem*pw[x][j];
    check();for(int j=0;j<p-1;++j)mom[j]-=rem*pw[x][j];return;}
  for(int k=0;k<=rem;++k){a[x]=k;for(int j=0;j<p-1;++j)mom[j]+=k*pw[x][j];
    rec(x+1,rem-k);for(int j=0;j<p-1;++j)mom[j]-=k*pw[x][j];}
}
int main(){for(int q:{11,13}){
  p=q;h=(p-1)/2;D=h+1;tested=low=high=0;minHigh=minNonconstant=9999;classical.clear();
  for(int x=0;x<p;++x){pw[x][0]=1;for(int j=1;j<p-1;++j)pw[x][j]=pw[x][j-1]*x%p;}
  for(int b=0;b<p;++b)for(int e:{1,p-1})for(int c:{1,(p+1)/2}){
    vector<int> v;for(int x=0;x<p;++x)v.push_back(c*(1+e*pw[(x-b+p)%p][h])%p);classical.insert(v);}
  rec(0,p);assert(low==4*p);assert(tested==(p==11?352716:5200300));
  assert(minNonconstant>=h);assert(high==(p==11?220:156));assert(minHigh==(p==11?5:14));
  printf("p=%d compositions=%lld low=%lld high=%lld min-high-pairs=%d min-nonconstant-pairs=%d PASS\n",p,tested,low,high,minHigh,minNonconstant);
}}
