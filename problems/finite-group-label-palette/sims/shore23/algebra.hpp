#include <array>
#include <vector>
#include <set>
#include <unordered_set>
#include <map>
#include <unordered_map>
#include <cstdint>
#include <iostream>
#include <algorithm>
#include <cassert>
#include <tuple>
using namespace std;
using U=uint32_t;using V=array<int,3>; constexpr U FULL=~U(0);int perm[32][32], neg[32], addc[64][64], adde[27][27];V reps[32];
int id(V v){for(int &x:v)x=(x+8)%4;assert((v[0]+v[1]+v[2])%2==0);return v[0]+4*v[1]+16*((v[2]-v[0]-v[1]+8)%4/2);}
int mass(V v){return v[0]+v[1]+v[2];}
int cid(V v,int base){return v[0]+base*v[1]+base*base*v[2];}
U tr(U s,int g){U t=0;while(s){int i=__builtin_ctz(s);s&=s-1;t|=U(1)<<perm[g][i];}return t;}
U canon(U s){U t=s;for(U a=s;a;a&=a-1)t=min(t,tr(s,neg[__builtin_ctz(a)]));return t;}
U sumraw(U a,U b){U s=0;while(b){int g=__builtin_ctz(b);b&=b-1;s|=tr(a,g);if(s==FULL)break;}return s;}
U sum(U a,U b){return canon(sumraw(a,b));}
U group(V v,int p){U s=0;for(int a=0;a<=v[0];a++)for(int b=0;b<=v[1];b++)for(int c=0;c<=v[2];c++)if((a+b+c)%2==p)s|=U(1)<<id({a-p,b,c});return canon(s);}
void init(){for(int i=0;i<32;i++){int a=i%4,b=(i/4)%4,c=i/16;reps[i]={a,b,(a+b+2*c)%4};auto v=reps[i];for(int& x:v)x=-x;neg[i]=id(v);}for(int i=0;i<32;i++)for(int j=0;j<32;j++){auto v=reps[i];for(int k=0;k<3;k++)v[k]+=reps[j][k];perm[i][j]=id(v);}for(int i=0;i<64;i++)for(int j=0;j<64;j++){V v{};int a=i,b=j;for(int k=0;k<3;k++){v[k]=min(3,a%4+b%4);a/=4;b/=4;}addc[i][j]=cid(v,4);}for(int i=0;i<27;i++)for(int j=0;j<27;j++){V v{};int a=i,b=j;for(int k=0;k<3;k++){v[k]=min(2,a%3+b%3);a/=3;b/=3;}adde[i][j]=cid(v,3);}}
