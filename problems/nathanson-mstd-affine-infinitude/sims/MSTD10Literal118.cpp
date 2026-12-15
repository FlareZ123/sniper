// Literal enumeration of all ten-point primitive sets of span <= limit.
// Independent of the relation-space census: bit shifts on the integer set.
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
using namespace std;
using W=__uint128_t;
array<int,10>a{};
uint64_t tests=0,classes=0;
int limit=34;
int pop(W x){return popcount(uint64_t(x))+popcount(uint64_t(x>>64));}
void dfs(int i,int next,uint64_t m){if(i==10){tests++;W sums=0;uint64_t diffs=0;for(int x:a){sums|=W(m)<<x;diffs|=m>>x;}if(pop(sums)<=2*popcount(diffs)-1)return;int g=0;for(int x:a)g=gcd(g,x);if(g!=1)return;array<int,10>b;for(int j=0;j<10;j++)b[j]=a.back()-a[9-j];if(b<a)return;if(b==a)abort();cout<<"CLASS";for(int x:a)cout<<" "<<x;cout<<"\n";classes++;return;}for(int x=next;x<=limit-(9-i);x++){a[i]=x;dfs(i+1,x+1,m|(uint64_t(1)<<x));}}
int main(int argc,char**argv){if(argc>1)limit=atoi(argv[1]);if(limit<9||limit>63)return 2;dfs(1,1,1);cout<<"EXHAUSTED literal limit="<<limit<<" tests="<<tests<<" classes="<<classes<<"\n";}
