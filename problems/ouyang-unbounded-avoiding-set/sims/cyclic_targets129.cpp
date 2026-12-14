#include <algorithm>
#include <array>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;

// Exhaustive target-only filter.  Does not search occupancy sets and is not
// itself a solution to dense matching avoidance.
int main(int argc,char**argv){
 int lo=argc>1?stoi(argv[1]):121, hi=argc>2?stoi(argv[2]):148;
 ofstream out(argc>3?argv[3]:"cyclic_targets_frontier129.jsonl");
 auto start=chrono::steady_clock::now();
 for(int n=lo;n<=hi;++n){
  vector<unsigned> mark(n,0);unsigned epoch=0;
  uint64_t assignments=0,sidon=0,passed=0;
  array<int,6>s;
  auto residue=[&](int x){x%=n;return x<0?x+n:x;};
  auto packing=[&](){
   ++epoch;
   if(epoch==0){fill(mark.begin(),mark.end(),0);epoch=1;}
   auto add=[&](int x){x=residue(x);if(mark[x]==epoch)return false;mark[x]=epoch;return true;};
   if(!add(0))return false;
   for(int i=0;i<6;++i)for(int j=0;j<6;++j)if(i!=j)
    if(!add(s[i]-s[j]))return false;
   ++sidon;
   for(int i=0;i<6;++i)for(int j=i+1;j<6;++j)
    for(int k=0;k<6;++k)if(k!=i&&k!=j)
     for(int l=k+1;l<6;++l)if(l!=i&&l!=j)
      if(!add(s[i]+s[j]-s[k]-s[l]))return false;
   return true;
  };
  // Every nonzero f is unit-equivalent to gcd(f,n); c is translated to 0.
  for(int g=1;g<n;++g)if(n%g==0){
   vector<int> ts;
   for(int t=0;t<n;++t)if(2*t%n==g)ts.push_back(t);
   for(int t:ts)
    for(int a=1;a<n;++a)if(a!=g)
     for(int b=a+1;b<n;++b)if(b!=g)
      for(int d=1;d<n;++d)if(d!=g&&d!=a&&d!=b){
       int e=residue(a+b-d-t);
       if(e<=d||e==g||e==a||e==b)continue;
       ++assignments;s={a,b,0,d,e,g};
       if(!packing())continue;
       ++passed;
       out<<"{\"n\":"<<n<<",\"labels\":[";
       for(int i=0;i<6;++i){if(i)out<<",";out<<s[i];}
       out<<"]}\n";
      }
  }
  out.flush();
  double sec=chrono::duration<double>(chrono::steady_clock::now()-start).count();
  cout<<"{\"n\":"<<n<<",\"assignments\":"<<assignments<<",\"sidon\":"<<sidon<<",\"passing\":"<<passed<<",\"elapsed_seconds\":"<<sec<<"}"<<endl;
 }
}
