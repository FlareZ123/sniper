// Exact set-partition enumeration for the chain-only unit profile model.
// g++ -O3 -std=c++17 chain-frontier-agent87.cpp -o /tmp/chains87
// /tmp/chains87 13 1
#include <algorithm>
#include <vector>
#include <iostream>
#include <unordered_set>
#include <cstdint>
#include <cstring>
using namespace std;
using u64=uint64_t;
int n,a[32],sz[32],pos[32],d[32],out[32];long long cnt,parts,miss;unordered_set<u64> seen;
void part(int i,int k){
 if(i==n){
  memset(pos,0,k*sizeof(int));memset(out,0,n*sizeof(int));
  for(int j=0;j<n;j++){int g=a[j];int v=j+sz[g]-1-2*pos[g]++;out[v]++;}
  u64 x=0;for(int j=0;j<n;j++){x=(x<<out[j])|((1ull<<out[j])-1);if(j+1<n)x<<=1;}
  seen.insert(x);parts++;return;
 }
 for(int g=0;g<=k;g++){a[i]=g;sz[g]++;part(i+1,k+(g==k));sz[g]--;}
}
void landau(int i,int sum,int lo){if(i==n){if(sum==n*(n-1)/2){cnt++;u64 x=0;int t=0;for(int j=0;j<n;j++){int c=0;while(t<n&&d[t]==j){c++;t++;}x=(x<<c)|((1ull<<c)-1);if(j+1<n)x<<=1;}if(!seen.count(x)){miss++;cout<<"BAD "<<n<<" ";for(int j=0;j<n;j++)cout<<d[j]<<",";cout<<endl;}}return;}for(int x=lo;x<n;x++){int s=sum+x;if(s<i*(i+1)/2)continue;if(s+(n-i-1)*x>n*(n-1)/2)break;if(s+(n-i-1)*(n-1)<n*(n-1)/2)continue;d[i]=x;landau(i+1,s,x);}}
int main(int argc,char**argv){int N=argc>1?stoi(argv[1]):13,M=argc>2?stoi(argv[2]):1;if(M<1||N>31||M>N)return 2;for(n=M;n<=N;n++){seen.clear();cnt=parts=miss=0;part(0,0);landau(0,0,0);cout<<n<<" "<<cnt<<" "<<seen.size()<<" missing="<<miss<<" partitions="<<parts<<endl;}}
