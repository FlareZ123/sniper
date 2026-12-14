#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdio>
using namespace std;
constexpr int N=759375;
struct Option { int count[2]; };
Option option[15];
int optionIndex[5][5];
int power15[5]={1,15,225,3375,50625};
array<int8_t,5> widthTable[N];
uint32_t translateMask(uint32_t mask,int dx,int dy){
 uint32_t translated=mask;
 while(mask){int bit=__builtin_ctz(mask);mask&=mask-1;int x=bit%5,y=bit/5;translated|=1u<<(((y+dy)%5)*5+(x+dx)%5);}
 return translated;
}
int arcWidth(uint32_t mask,int y){
 unsigned row=(mask>>(5*y))&31u;if(!row)return -100;
 for(int d=0;d<=4;++d)for(int start=0;start<5;++start){
  bool fits=true;for(int x=0;x<5;++x)if((row>>x)&1u)if(((x+5-start)%5)>d)fits=false;
  if(fits)return d;
 }
 return 4;
}
int main(){
 int k=0;for(int a=0;a<=4;++a)for(int b=0;b<=4-a;++b){option[k]={{a,b}};optionIndex[a][b]=k++;}
 uint64_t digest=1469598103934665603ULL;
 int profileCount[21]={},minimum[21],violations[21]={};fill(minimum,minimum+21,100);
 for(int id=0;id<N;++id){
  int digit[5],total=0,z=id;
  for(int i=0;i<5;++i){digit[i]=z%15;z/=15;total+=option[digit[i]].count[0]+option[digit[i]].count[1];}
  uint32_t mask=1u;
  for(int i=0;i<5;++i)for(int c=1;c<=2;++c)for(int occ=0;occ<option[digit[i]].count[c-1];++occ)mask=translateMask(mask,(i*c)%5,c);
  for(int y=0;y<5;++y)widthTable[id][y]=static_cast<int8_t>(arcWidth(mask,y));
  for(int c=1;c<=2;++c)for(int i=0;i<5;++i)for(int j=i+1;j<5;++j){
   if(!option[digit[i]].count[c-1]||!option[digit[j]].count[c-1])continue;
   int ai=optionIndex[option[digit[i]].count[0]-(c==1)][option[digit[i]].count[1]-(c==2)];
   int aj=optionIndex[option[digit[j]].count[0]-(c==1)][option[digit[j]].count[1]-(c==2)];
   int smaller=id+(ai-digit[i])*power15[i]+(aj-digit[j])*power15[j];if(smaller<0||smaller>=id)return 2;
   int delta=(c*(j-i))%5;delta=min(delta,5-delta);
   for(int y=0;y<5;++y){int sub=widthTable[smaller][(y+5-c)%5];if(sub>=0)widthTable[id][y]=static_cast<int8_t>(max<int>(widthTable[id][y],delta+sub));}
  }
  for(int y=0;y<5;++y){digest^=static_cast<uint8_t>(widthTable[id][y]);digest*=1099511628211ULL;}
  int profileMin=*min_element(widthTable[id].begin(),widthTable[id].end());++profileCount[total];minimum[total]=min(minimum[total],profileMin);
  if(total>=9&&profileMin<total-8)++violations[total];
 }
 printf("digest %llu\n",static_cast<unsigned long long>(digest));
 for(int r=9;r<=20;++r){printf("%d %d %d %d\n",r,profileCount[r],minimum[r],violations[r]);if(violations[r])return 1;}
 return digest==16234885344839707331ULL?0:3;
}
