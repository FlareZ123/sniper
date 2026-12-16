#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
// Independent enumeration: multiset combinations via increasing indices,
// Gray-code subset walk, direct-address fiber accumulator.
int main(int argc,char**argv){
 int n=stoi(argv[1]), B=stoi(argv[2]);
 vector<int> w(n); for(int i=0;i<n;++i)w[i]=i+1;
 set<vector<uint64_t>> all; uint64_t visits=0;
 while(true){
   uint64_t counts[401]={}; int touched[32],ct=0,s=0,prev=0,k=0;
   for(int a=0;a<(1<<n);++a){
     int gray=a^(a>>1);
     if(a){int b=__builtin_ctz(gray^prev),x=w[b]-b;if(gray&(1<<b)){s+=x;++k;}else{s-=x;--k;}}
     if(!counts[s])touched[ct++]=s;
     counts[s]+=uint64_t(1)<<(6*k); prev=gray;
   }
   vector<uint64_t> p;for(int a=0;a<ct;++a)p.push_back(counts[touched[a]]);
   sort(p.begin(),p.end());all.insert(p);++visits;
   int i=n-1;while(i>=0&&w[i]==B+i)--i;if(i<0)break;
   ++w[i];for(int j=i+1;j<n;++j)w[j]=w[j-1]+1;
 }
 cerr<<visits<<" tuples, "<<all.size()<<" profiles\n";
 for(const auto&p:all){for(auto x:p)cout<<x<<' ';cout<<'\n';}
}
