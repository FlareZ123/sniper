#include <array>
#include <iostream>
#include <climits>
#include <cassert>
using namespace std;
int main(){int expected[]={0,102,85,68,51};for(int d=1;d<=4;d++){int N=16;for(int j=0;j<d;j++)N*=17;int mn=INT_MAX,count=0;array<int,5> best{};for(int c=0;c<N;c++){int n=c;array<int,5>a{};for(int j=0;j<d;j++){a[j]=n%17;n/=17;}a[d]=n+1;int sum=0,b14=0,b15=0,b16=0;for(int x=0;x<17;x++){int y=a[d];for(int j=d-1;j>=0;j--)y=(y*x+a[j])%17;sum+=y;b14+=y==14;b15+=y==15;b16+=y==16;}int r=min(3,b16);if(b15)r=max(r,1+min(1,b16));if(b14)r=max(r,1);sum-=17*r;if(sum<mn){mn=sum;count=1;best=a;}else if(sum==mn)count++;}cout<<d<<" min="<<mn<<" count="<<count<<" coeff=";for(int x:best)cout<<x<<",";cout<<"\n";assert(mn==expected[d]);}}
