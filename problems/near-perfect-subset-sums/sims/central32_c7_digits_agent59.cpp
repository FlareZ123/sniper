// Independent scalar C7 census, binary and ternary Frobenius compression.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <set>
using namespace std;
using V=array<int,7>;V n{};uint64_t total=0,binary=0,ternary=0,exact=0;set<V> out;
int mod(int x,int p){x%=p;return x<0?x+p:x;}
bool mod2(){uint64_t P[7]={1};for(int i=0;i<7;i++)for(int k=1;k<=32;k*=2)if(n[i]&k){uint64_t Q[7];int x=i*k%7;for(int y=0;y<7;y++)Q[y]=P[y]^(P[mod(y-x,7)]<<k);copy(Q,Q+7,P);}for(int y=0;y<7;y++)if((P[y]>>32)&1)return false;return true;}
bool mod3(){int P[33][7]={};P[0][0]=1;for(int i=0;i<7;i++){int a=n[i];for(int k=1;k<=32&&a;k*=3,a/=3)for(int c=0;c<a%3;c++)for(int j=32;j>=k;j--)for(int y=0;y<7;y++)P[j][y]=(P[j][y]+P[j-k][mod(y-i*k,7)])%3;}for(int y=0;y<7;y++)if(P[32][y])return false;return true;}
bool check(){uint64_t P[33][7]={};P[0][0]=1;for(int i=0;i<7;i++)for(int k=0;k<n[i];k++)for(int j=32;j>=1;j--)for(int y=0;y<7;y++)P[j][y]+=P[j-1][mod(y-i,7)];for(int y=1;y<7;y++)if(P[32][y]!=P[32][0])return false;return true;}
V canon(){V v=n;for(int a=1;a<7;a++)for(int b=0;b<7;b++){V w{};for(int i=0;i<7;i++)w[(a*i+b)%7]=n[i];v=min(v,w);}return v;}
void rec(int i,int rem,int lo,int hi){if(i==7){assert(!rem);total++;if(!mod2())return;binary++;if(!mod3())return;ternary++;if(!check())return;exact++;out.insert(canon());return;}for(int j=max(lo,rem-(6-i)*hi);j<=min(hi,rem-(6-i)*lo);j++){n[i]=j;rec(i+1,rem-j,lo,hi);}}
int main(){assert(1832624140942590534ULL/7%6==0);for(int lo=0;lo<=9;lo++)for(int hi=10;hi<=64;hi++){if(6*lo+hi>64||lo+6*hi<64)continue;n[0]=lo;n[1]=hi;rec(2,64-lo-hi,lo,hi);}printf("C7 normalized %llu mod2 %llu mod3 %llu exact %llu orbits %zu\n",(unsigned long long)total,(unsigned long long)binary,(unsigned long long)ternary,(unsigned long long)exact,out.size());assert(total==4179600&&exact==2&&out.size()==2);assert(out.count(V{9,9,9,9,9,9,10})&&out.count(V{8,8,9,8,9,9,13}));for(auto v:out){for(int x:v)printf("%d ",x);puts("");}}
