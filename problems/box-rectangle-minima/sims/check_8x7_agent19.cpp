#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <algorithm>
using namespace std;
int C2(int x){return x*(x-1)/2;}
int cost(int x,int y){return C2(__builtin_popcount(x&y))+C2(__builtin_popcount((~(x|y))&255));}
vector<int> B;int W[70][70];int budget=29;uint64_t nodes=0;vector<int> prefix;vector<int> weights;
// Remaining columns are sorted balanced masks. Their mutual contributions
// are nonnegative, and each pays at least the minimum current increment.
bool dfs(int start,int left,int value){
 ++nodes;if(left==0)return true;int low=10000;
 for(int i=start;i<70;i++)low=min(low,weights[i]);
 if(value+left*low>budget)return false;
 for(int i=start;i<70;i++){
  int v=value+weights[i];if(v>budget)continue;
  prefix.push_back(B[i]);for(int j=i;j<70;j++)weights[j]+=W[i][j];
  if(dfs(i,left-1,v))return true;
  for(int j=i;j<70;j++)weights[j]-=W[i][j];prefix.pop_back();
 }
 return false;
}
int main(){
 for(int m=0;m<256;m++)if(__builtin_popcount(m)==4)B.push_back(m);
 assert(B.size()==70);
 for(int i=0;i<70;i++)for(int j=0;j<70;j++)W[i][j]=cost(B[i],B[j]);
 for(int first:{15,7}){
  int f=__builtin_popcount(first);
  for(int t=max(0,f+4-8);t<=min(f,4);t++){
   int second=((1<<t)-1)|(((1<<(4-t))-1)<<f);
   assert(__builtin_popcount(second)==4);
   prefix={first,second};weights.assign(70,0);
   for(int i=0;i<70;i++)weights[i]=cost(first,B[i])+cost(second,B[i]);
   nodes=0;bool found=dfs(0,5,cost(first,second));
   cout<<first<<" "<<t<<" "<<nodes<<" "<<found<<"\n";
   if(found){for(auto x:prefix)cout<<x<<" ";cout<<"\n";return 1;}
  }
 }
 cout<<"PASS: no <=29 rectangle matrix with zero or one unbalanced column\n";
}
