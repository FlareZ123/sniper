// Exact infinite-row certificate; see ../im-results/omission-bound-and-tail-agent95.md.
#include <algorithm>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <set>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using namespace std;
using I=int64_t;
I T(I n){return n*(n+1)/2;}
I fl(I x){I n=sqrtl(2.L*x+0.25L)-0.5L; while(T(n)>x)--n;while(T(n+1)<=x)++n;return n;}
struct Cover {
 unordered_set<I> pre;
 unordered_map<I,I> off; // offset -> first index of certified triangular tail
 I mx=0;
 bool has(I x) const {
  if(pre.count(x))return true;
  for(I t=fl(x-1)+1;T(t)<=x+mx;++t){
   auto z=off.find(T(t)-x);if(z!=off.end()&&z->second<=t)return true;
  }
  return false;
 }
 void tail(I c,I t){assert(!off.count(c));off.emplace(c,t);mx=max(mx,c);}
};
int main(int argc,char**argv){
 int N=argc>1?atoi(argv[1]):200;
 if(N<1||N>1000)return 2;
 Cover F;F.tail(0,1);I mex=1;cout<<"1 1 0 1\n";
 for(int i=2;i<=N;++i){
  while(F.has(mex))++mex;
  I m=mex;
  if(m>10000000)return 2; // explicit overflow guard
  set<I> unused;for(I a=1;a<m;++a)unused.insert(a);
  I s=m;vector<I> p={s};I omission=(i==3?2:m-1);
  while(unused.size()>1){
   auto z=unused.begin();while(z!=unused.end()&&F.has(s+*z))++z;
   if(z==unused.end()||*z==omission){
    cerr<<"FAILED i="<<i<<" m="<<m<<" holes=";
    for(auto a:unused)cerr<<a<<",";
    cerr<<" s="<<s<<" next="<<(z==unused.end()?-1:*z)<<"\n";
    return 1;
   }
   s+=*z;unused.erase(z);p.push_back(s);
  }
  assert(unused.size()==1&&*unused.begin()==omission&&s==T(m)-omission);
  assert(omission>F.mx);assert(!F.has(s));
  for(I x:p)if(x!=s){assert(!F.has(x));F.pre.insert(x);}
  F.tail(omission,m);
  cout<<i<<" "<<m<<" "<<omission<<" "<<s<<"\n";
  if(i%100==0)cerr<<"row "<<i<<" m="<<m<<" prefix points="<<F.pre.size()<<"\n";
 }
}
