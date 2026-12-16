#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
int main(){
 for(int n=4;n<=8;n++){
  const int N=4*n; uint32_t D[32][32]{};
  for(int v=0;v<N;v++)for(int w=0;w<N;w++)
   D[v][w]=1u<<(4*max(abs(v/4-w/4),abs(v%4-w%4)));
  int goal=n==4?6:5;
  for(int k=0;k<=goal;k++){
   uint64_t count=0,good=0; uint32_t witness=0; vector<int> s(k);
   for(int i=0;i<k;i++)s[i]=i;
   while(true){
    count++;uint32_t p[32]{};
    for(int v=0;v<N;v++)for(int w:s)p[v]+=D[v][w];
    sort(p,p+N);
    if(adjacent_find(p,p+N)==p+N){
     good++;if(!witness){for(int w:s)witness|=uint32_t(1)<<w;}
    }
    int i=k-1;while(i>=0&&s[i]==N-k+i)--i;if(i<0)break;
    ++s[i];for(int j=i+1;j<k;j++)s[j]=s[j-1]+1;
   }
   cout<<n<<" "<<k<<" "<<count<<" "<<good<<" witness="<<witness<<"\n";
   assert((good>0)==(k==goal));
  }
 }
}
