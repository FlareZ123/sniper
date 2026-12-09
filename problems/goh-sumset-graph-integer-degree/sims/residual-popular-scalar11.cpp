// Exact bounded scalar certificate for M(G)<37N/500 in residual orders.
#include <cstdio>
#include <algorithm>
#include <array>
#include <cassert>
#include <vector>
using namespace std; using I=long long;
int pbound(int q,int c,int u,int jmax,bool prime){
 int a=2*c-u;
 if(prime){int k=min(c,max(1,(a+1)/2)),k2=min(c,max(1,2*c-q));return max({0,k*(min(q,2*c-k)-u),k2*(min(q,2*c-k2)-u)});}
 if(c<2)return 0;int m=min(a-jmax,(q%2==0?q/2:q)-u);if(m<=0)return 0;
 // Only valid tested k are needed; maximizing the bound is not necessary.
 int k0=max(2,min(c,(3*a+2)/8));int k1=max(2,min(c,(3*(a-m)+2)/4));int res=0;
 for(int k: {2,c,k0,min(c,k0+1),k1,min(c,k1+1)}){int f=(6*k*c-4*k*k+2*k+2)/3-k*u;res=max(res,min(f,k*m));}return res;
}
int main(){unsigned long long count=0,pre=0;vector<array<int,7>> actual;
for(int q=3;q<2000;q++){if(q%3==0||q%5==0||q%7==0||q%4==0)continue;vector<int> div;int p=0;for(int j=1;j<=q;j++)if(q%j==0){div.push_back(j);if(j>2&&!p&&j%2)p=j;}assert(p>0);bool prime=div.size()==2;int jmax=q/p;
for(int c=1;c<=q-2;c++){int L=q;for(int j:div)L=min(L,(2*((c+j-1)/j)-1)*j);for(int b=1;2*b+c-1<q;b++){++count;int s=2*b+c-1,u=q-s,t=min(c,u);if(L>u)t=min(t,c-1);if(L>1)t=min(t,(u+c*(c-1)/(L-1))/2);if((I)500*b*t<(I)37*s*q)continue;++pre;int P=pbound(q,c,u,jmax,prime);t=min(t,c-(P+c-1)/c);if((I)500*b*t>=(I)37*s*q){actual.push_back({q,b,c,s,t,L,P});}}}}
const vector<array<int,7>> expected={
{11,3,2,7,2,3,0},{11,2,3,6,3,5,0},{11,2,4,7,3,7,4},
{13,2,3,6,3,5,0},{13,3,3,8,3,5,0},{13,3,4,9,3,7,4},
{17,3,4,9,4,7,0},{19,4,4,11,4,7,0},{19,3,5,10,5,9,0},
{22,4,5,12,5,9,0},{22,3,6,11,6,10,0},{22,5,6,15,5,10,6},
{23,5,5,14,5,9,0},{23,4,7,14,6,13,6},{26,5,6,15,6,10,0},
{29,5,7,16,7,13,0},{31,6,7,18,7,13,0},{34,6,8,19,8,14,0},
{34,7,9,22,8,17,8},{37,7,10,23,9,19,9},{46,9,12,29,11,22,11}};
assert(actual==expected);assert(count==228509173);assert(pre==555163);
for(auto a:actual){for(int i:a)printf("%d ",i);puts("");}
printf("count=%llu before=%llu survivors=%zu\n",count,pre,actual.size());}
