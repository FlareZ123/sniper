// Residual Goh ratio: exact scalar enumeration with same-core popular-sum bound.
#include <cstdio>
#include <algorithm>
#include <array>
#include <cassert>
#include <vector>
#include <cstdlib>
using namespace std; using I=long long;
int pbound0(int q,int c,int u,int jmax,bool prime){
 int a=2*c-u;
 if(prime){int k=min(c,max(1,(a+1)/2)),k2=min(c,max(1,2*c-q));return max({0,k*(min(q,2*c-k)-u),k2*(min(q,2*c-k2)-u)});}
 if(c<2)return 0;int m=min(a-jmax,(q%2==0?q/2:q)-u);if(m<=0)return 0;
 int k0=max(2,min(c,(3*a+2)/8));int k1=max(2,min(c,(3*(a-m)+2)/4));int res=0;
 for(int k: {2,c,k0,min(c,k0+1),k1,min(c,k1+1)}){int f=(6*k*c-4*k*k+2*k+2)/3-k*u;res=max(res,min(f,k*m));}return res;
}
int coreloss(int q,int c,int u,int k,const vector<int>& div){
 int best=(6*k*c-4*k*k+2*k+2)/3-k*u;
 if(best<=0)return 0;
 for(int h:div){if(h<=k)continue;int lo=(c-(k-1)/2+h-1)/h,r=lo;if((2*r-1)*h>q)continue;
  int d=max(0,c-r*h),rho=2*(r*h-c+d);if(2*d>k-1||h-rho<=k)continue;
  int f=max(k*(2*c-u)-k*k-(k-2*d)*(h-rho-k),k*((2*r-1)*h-u));best=min(best,f);
 }
 return max(0,best);
}
int main(int argc,char**argv){I num=argc>1?atoll(argv[1]):73,den=argc>2?atoll(argv[2]):1000;int Q=argc>3?atoi(argv[3]):2000;assert(Q<=2000);unsigned long long count=0,pre=0,mid=0;vector<array<int,7>> actual;
for(int q=3;q<Q;q++){if(q%3==0||q%5==0||q%7==0||q%4==0)continue;vector<int> div;int p=0;for(int j=1;j<=q;j++)if(q%j==0){div.push_back(j);if(j>2&&!p&&j%2)p=j;}assert(p>0);bool prime=div.size()==2;int jmax=q/p;
for(int c=1;c<=q-2;c++){int L=q;for(int j:div)L=min(L,(2*((c+j-1)/j)-1)*j);for(int b=1;2*b+c-1<q;b++){++count;int s=2*b+c-1,u=q-s,t=min(c,u);if(L>u)t=min(t,c-1);if(L>1)t=min(t,(u+c*(c-1)/(L-1))/2);if(den*b*t<num*s*q)continue;++pre;int P=pbound0(q,c,u,jmax,prime);t=min(t,c-(P+c-1)/c);if(den*b*t<num*s*q)continue;++mid;
if(!prime){int kmax=min(c,max(1,(3*(2*c-u)+2)/4+2));for(int k=2;k<=kmax;k++){P=max(P,coreloss(q,c,u,k,div));t=min(t,c-(P+c-1)/c);if(den*b*t<num*s*q)break;}}
if(den*b*t>=num*s*q){actual.push_back({q,b,c,s,t,L,P});}}}}
if(num==73&&den==1000&&Q==2000){
 const vector<array<int,7>> expected={
 {11,3,2,7,2,3,0},{11,2,3,6,3,5,0},{11,2,4,7,3,7,4},
 {13,2,3,6,3,5,0},{13,3,3,8,3,5,0},{13,3,4,9,3,7,4},
 {17,5,3,12,3,5,0},{17,3,4,9,4,7,0},{17,2,5,8,5,9,0},
 {19,4,4,11,4,7,0},{19,3,5,10,5,9,0},
 {22,4,5,12,5,9,0},{22,3,6,11,6,10,0},{22,5,6,15,5,10,6},{22,3,8,13,7,11,8},
 {23,5,5,14,5,9,0},{23,4,7,14,6,13,6},{26,5,6,15,6,10,0},
 {29,6,6,17,6,11,0},{29,5,7,16,7,13,0},{31,6,7,18,7,13,0},
 {34,6,8,19,8,14,0},{34,7,9,22,8,17,8},{37,7,10,23,9,19,9},
 {38,8,8,23,8,14,0},{41,8,9,24,9,17,0},{41,9,10,27,9,19,9},
 {46,9,12,29,11,22,11},{53,11,13,34,12,25,12},{58,11,15,36,14,29,14},
 {61,11,16,37,15,31,16},{62,13,15,40,14,29,14},{74,15,18,47,17,34,18},
 {143,28,33,88,33,55,0},{169,33,39,104,39,65,0}};
 assert(actual==expected&&count==228509173&&pre==1344088&&mid==1503);
 for(auto a:actual)if(a[0]>=38){I q=a[0],b=a[1],s=a[3],t=a[4];assert(1000*b*t<73*(s+1)*q&&1000*b*(t-1)<73*s*q);}
}
for(auto a:actual){for(int i:a)printf("%d ",i);puts("");}
printf("count=%llu before=%llu mid=%llu survivors=%zu\n",count,pre,mid,actual.size());}
