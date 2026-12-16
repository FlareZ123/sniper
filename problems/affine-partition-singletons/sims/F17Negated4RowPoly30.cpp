#include <array>
#include <iostream>
#include <map>
#include <set>
using namespace std;
int main(){for(int d:{1,2,3,4}){int n=1;for(int j=0;j<=d;j++)n*=17;map<int,set<int>> masses,zero0;array<int,9> s;for(int t=0;t<=8;t++)s[t]=t*t%17;for(int code=17;code<n;code++){int rem=code,c[5]{};for(int j=0;j<=d;j++)c[j]=rem%17,rem/=17;int sum=0,zeros=0;for(int t=0;t<=8;t++){int a=c[d];for(int j=d-1;j>=0;j--)a=(a*s[t]+c[j])%17;sum+=(t?2:1)*a;zeros+=(t?2:1)*(a==0);}masses[sum].insert(zeros);if(c[0]==0)zero0[sum].insert(zeros);}for(auto &[a,z]:masses)cout<<2*d<<","<<a<<","<<*z.rbegin()<<","<<(zero0[a].empty()?-1:*zero0[a].rbegin())<<endl;}}
