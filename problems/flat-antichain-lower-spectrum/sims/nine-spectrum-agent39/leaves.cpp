#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdio>
#include <vector>
using namespace std;
int main(){
 int pairid[8][8];vector<pair<int,int>> pairs;for(int i=0;i<8;i++)for(int j=i+1;j<8;j++){pairid[i][j]=pairid[j][i]=pairs.size();pairs.push_back({i,j});}
 vector<array<uint32_t,28>> maps;array<int,8> p{0,1,2,3,4,5,6,7};do{array<uint32_t,28> a;for(int i=0;i<28;i++)a[i]=1u<<pairid[p[pairs[i].first]][p[pairs[i].second]];maps.push_back(a);}while(next_permutation(p.begin(),p.end()));
 vector<bool> seen(1u<<28); seen[0]=1;printf("0\n");
 for(int k=1;k<=8;k++){int count=0;uint32_t m=(1u<<k)-1;for(;m<(1u<<28);){if(!seen[m]){count++;printf("%u\n",m);int bits[8],t=0;for(auto u=m;u;u&=u-1)bits[t++]=__builtin_ctz(u);for(auto &a:maps){uint32_t w=0;for(int i=0;i<t;i++)w|=a[bits[i]];seen[w]=1;}}uint32_t c=m&-m,r=m+c;m=(((r^m)>>2)/c)|r;}
 fprintf(stderr,"k=%d types=%d\n",k,count);}
}
