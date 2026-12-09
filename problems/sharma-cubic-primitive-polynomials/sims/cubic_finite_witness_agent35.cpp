#include <array>
#include <vector>
#include <algorithm>
#include <cstdint>
#include <cassert>
#include <iostream>
using namespace std;using u64=uint64_t;
vector<u64> factors(u64 n){vector<u64>a;for(u64 d=2;d*d<=n;d+=(d==2?1:2))if(n%d==0){a.push_back(d);while(n%d==0)n/=d;}if(n>1)a.push_back(n);return a;}
struct Field{
 int p,e,q;vector<int> mod;
 Field(int p_,int q_):p(p_),e(0),q(q_){int t=q;while(t%p==0){t/=p;e++;}assert(t==1&&e>0&&e<=32);if(e==1)return;auto fs=factors(q-1);for(int c=1;c<q;c++){if(c%p==0)continue;mod=digits(c);if(power(p,q-1)!=1)continue;bool good=true;for(u64 l:fs)if(power(p,(q-1)/l)==1){good=false;break;}if(good)return;}assert(false);}
 vector<int> digits(int a)const{vector<int>v(e);for(int i=0;i<e;i++){v[i]=a%p;a/=p;}return v;}
 int add(int a,int b)const{if(e==1)return (a+b)%p;int v=0,t=1;for(int i=0;i<e;i++){v+=((a%p+b%p)%p)*t;t*=p;a/=p;b/=p;}return v;}
 int neg(int a)const{if(e==1)return a? p-a:0;int v=0,t=1;for(int i=0;i<e;i++){int b=a%p;v+=(b?p-b:0)*t;a/=p;t*=p;}return v;}
 int mul(int a,int b)const{if(e==1)return (u64)a*b%p;int A[32]={},B[32]={};long long c[64]={};for(int i=0;i<e;i++){A[i]=a%p;a/=p;B[i]=b%p;b/=p;}for(int i=0;i<e;i++)for(int j=0;j<e;j++)c[i+j]+=(long long)A[i]*B[j];for(int j=2*e-2;j>=e;j--){long long z=(c[j]%p+p)%p;for(int i=0;i<e;i++)c[j-e+i]-=z*mod[i];}int v=0;for(int i=e-1;i>=0;i--)v=v*p+(c[i]%p+p)%p;return v;}
 int power(int a,u64 k)const{int b=1;while(k){if(k&1)b=mul(a,b);k>>=1;if(k)a=mul(a,a);}return b;}
};
using A=array<int,3>;
A mul3(A a,A b,int l,const Field&F){array<int,5> c{};for(int i=0;i<3;i++)for(int j=0;j<3;j++)c[i+j]=F.add(c[i+j],F.mul(a[i],b[j]));for(int j=4;j>=3;j--){int z=F.neg(c[j]);c[j-1]=F.add(c[j-1],z);c[j-2]=F.add(c[j-2],z);c[j-3]=F.add(c[j-3],F.mul(z,l));}return {c[0],c[1],c[2]};}
A power3(A a,u64 k,int l,const Field&F){A b{1,0,0};while(k){if(k&1)b=mul3(a,b,l,F);k>>=1;if(k)a=mul3(a,a,l,F);}return b;}
int solve(int q,int p){Field F(p,q);u64 M=(u64)q*q*q-1;auto fs=factors(q-1),Q=factors((u64)q*q+q+1);fs.insert(fs.end(),Q.begin(),Q.end());sort(fs.begin(),fs.end());fs.erase(unique(fs.begin(),fs.end()),fs.end());u64 rem=M;for(u64 l:fs){assert(rem%l==0);while(rem%l==0)rem/=l;}assert(rem==1);auto bs=factors(q-1);const A X{0,1,0},ONE{1,0,0};for(int l=1;l<q;l++){bool good=true;for(u64 v:bs)if(F.power(l,(q-1)/v)==1){good=false;break;}if(!good)continue;if(power3(X,M,l,F)!=ONE)continue;for(u64 v:fs)if(power3(X,M/v,l,F)==ONE){good=false;break;}if(good)return l;}return 0;}
int main(){int q,p;int count=0,maxl=0;while(cin>>q>>p){int l=solve(q,p);if(!l){cerr<<"FAIL "<<q<<" "<<p<<"\n";return 1;}count++;maxl=max(maxl,l);cout<<q<<" "<<p<<" "<<l<<"\n";}cerr<<"PASS "<<count<<" witnesses; maximum encoded lambda "<<maxl<<"\n";}
