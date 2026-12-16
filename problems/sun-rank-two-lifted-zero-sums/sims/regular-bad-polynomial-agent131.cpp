#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <cstdint>
using namespace std;
#ifndef PRIME
#define PRIME 13
#endif
constexpr int p=PRIME,N=3*p-1;int m[p]{};long long visits=0,leaves=0,pass=0;int mod(int x){x%=p;return x<0?x+p:x;}
void test(int s){++leaves;array<int,N+1> q{};q[0]=1;int deg=0;for(int r=0;r<p;r++)for(int j=0;j<m[r];j++){for(int k=deg+1;k>0;k--)q[k]=mod(q[k-1]-r*q[k]);q[0]=mod(-r*q[0]);++deg;}for(int r=0;r<p;r++)if(m[r]){for(int j=0;j<3;j++){int t=0;for(int k=p-1;k>=0;k--)t=mod(t*r+q[j*p+k]);if(t)return;}}++pass;for(int x:m)cout<<x<<',';cout<<'\n';}
void rec(int r,int n,int s,int rem,int cap,int u){++visits;if(!s){if(n==0)test(0);return;}if(p-r<s||n<s||n>s*cap||u>p+1)return;int lo=max(1,n-(s-1)*cap),hi=min(cap,n-(s-1));for(int x=lo;x<=hi;x++){m[r]=x;rec(r+1,n-x,s-1,rem,cap,u+(x>1));}m[r]=0;if(p-r>s)rec(r+1,n,s,rem,cap,u);}
int main(){for(int s=1;s<p;s++){int cap=p-s;if(s*cap<N)continue;long long old=leaves,b=pass;rec(0,N,s,s,cap,s);cerr<<"s "<<s<<" cap "<<cap<<" profiles "<<leaves-old<<" survivors "<<pass-b<<"\n";}cerr<<"visits "<<visits<<" profiles "<<leaves<<" survivors "<<pass<<"\n";}
