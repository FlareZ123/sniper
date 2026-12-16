#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
// Test the bound a <= 177/392 L^2, allowing equality only at [82,95].
constexpr int MAXL=8191;
static int ub(int l){return (354LL*l*l+392LL*(l-1))/(2*392);}
int main(){
 const int M=ub(MAXL);vector<int> lpf(M+1),pi(MAXL+1);lpf[1]=1;
 for(int p=2;p<=M;++p)if(!lpf[p]){if(p<=MAXL)pi[p]=1;for(int n=p;n<=M;n+=p)lpf[n]=p;}
 for(int l=1;l<=MAXL;++l)pi[l]+=pi[l-1];
 int exceptions=0;
 auto check=[&](int l,int high,bool full){
  int need=pi[high]-1, end=ub(high), count=0,mincount=l;uint64_t tested=0;
  for(int b=1;b<=end;++b){count+=(lpf[b]<=l);if(b>l)count-=(lpf[b-l]<=l);if(b>=l){++tested;mincount=min(mincount,count);if(count<need){if(!full)return false;++exceptions;cout<<"violation L="<<l<<" ["<<b-l+1<<","<<b<<"] omega="<<l+pi[l]-count<<"\n";assert(l==14&&b==95&&count==pi[l]-2);}}}
  if(high>l)cout<<"block "<<l<<".."<<high<<" smooth-min="<<mincount<<" need="<<need<<" windows="<<tested<<"\n";
  return true;
 };
 int blocks=0,singles=0;
 for(int l=1;l<=MAXL;){int hi=min(MAXL,l+max(1,l/8));while(hi>l&&!check(l,hi,false))hi=l+(hi-l)/2;if(hi==l){check(l,l,true);++singles;}else ++blocks;l=hi+1;}
 assert(exceptions==1);
 cout<<"PASS singles="<<singles<<" blocks="<<blocks<<" through "<<MAXL<<"\n";
}
