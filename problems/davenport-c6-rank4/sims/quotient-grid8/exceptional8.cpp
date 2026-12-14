// Literal zero-sum test for the exceptional two-direction domain.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
constexpr int Q=625, H=16*Q;
const int odd[14]={1,5,25,34,125,131,226,155,126,130,130,525,126,534};
const int bin[14]={4,5,6,7,8,9,10,11,12,13,14,14,15,15};
int add[Q][Q],neg[Q],trans[14][H];
using Counts=array<uint8_t,14>;
struct Half{Counts c;int n;};
vector<Half> buckets[39][Q];
long long nl=0,nr=0,checked=0,bad=0,survived=0;
int add2(int a,int b){return add[a][b];}
int reachable[H],seen[H];int stamp=0;
bool hasProperZero(Counts c){
 // Total is zero; some side of a proper complementary zero-sum pair
 // omits the last position. It is enough to process all but that position.
 for(int i=13;i>=0;i--)if(c[i]){c[i]--;break;}
 ++stamp;int len=1;seen[0]=stamp;reachable[0]=0;
 for(int i=0;i<14;i++)for(int k=0;k<c[i];k++){
  const int old=len;
  if(seen[bin[i]*Q+neg[odd[i]]]==stamp)return true;
  for(int j=0;j<old;j++){int t=trans[i][reachable[j]];if(seen[t]!=stamp){seen[t]=stamp;reachable[len++]=t;}}
 }
 return false;
}
void recL(int i,int n,int v,Counts&c){
 if(i==6){buckets[n][v].push_back({c,n});nl++;return;}
 for(int k=1,w=odd[i];k<=9&&n+k<=33;k+=2,w=add2(w,add2(odd[i],odd[i]))){c[i]=k;recL(i+1,n+k,add2(v,w),c);}
}
void recR(int i,int n,int v,Counts&c){
 if(i==14){nr++;if(n>38)return;for(auto&h:buckets[38-n][neg[v]]){
   Counts all=c;for(int j=0;j<6;j++)all[j]=h.c[j];
   checked++;if(hasProperZero(all))bad++;else{survived++;cout<<"SURVIVOR";for(int x:all)cout<<' '<<x;cout<<'\n';}
  }return;}
 if(i<10){for(int k=1,w=odd[i];k<=9&&n+k<=32;k+=2,w=add2(w,add2(odd[i],odd[i]))){c[i]=k;recR(i+1,n+k,add2(v,w),c);}return;}
 // Two categories in each variable fiber. Each individual count <=9,
 // their sum must be positive odd. Counts zero are allowed separately.
 for(int k=0,w=0;k<=9&&n+k<=32;k++,w=add2(w,odd[i])){
  if((i==11||i==13)&&((c[i-1]+k)%2!=1))continue;
  c[i]=k;recR(i+1,n+k,add2(v,w),c);
 }
}
int main(){
 for(int a=0;a<Q;a++)for(int b=0;b<Q;b++){int x=a,y=b,z=0;for(int p=1;p<Q;p*=5,x/=5,y/=5)z+=(x%5+y%5)%5*p;add[a][b]=z;if(z==0)neg[a]=b;}
 for(int i=0;i<14;i++)for(int a=0;a<H;a++)trans[i][a]=((a/Q)^bin[i])*Q+add[a%Q][odd[i]];
 Counts c{};recL(0,0,0,c);recR(6,0,0,c);
 cout<<"buckets="<<nl<<" right="<<nr<<" total_zero="<<checked<<" excluded="<<bad<<" survivors="<<survived<<'\n';
 return survived!=0;
}
