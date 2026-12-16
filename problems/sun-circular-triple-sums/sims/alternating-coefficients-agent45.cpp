// Exact alternating coefficients for Sun's circular triple-sum conjecture.
// Build: g++ -O3 -std=c++17 alternating-coefficients-agent45.cpp -o alt
// Run: ./alt 10 1 2 4 5; ./alt 11 1 2 4 5; ./alt 12 1 2 4 5; ./alt 13 1 2 4 5
// For exceptional p=n prime: ./alt prime 11; ./alt prime 13
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using boost::multiprecision::cpp_int;
int n,L;
vector<int>a,s,bs,inv,vals;
vector<cpp_int> sums;
uint64_t good=0,nodes=0;
bool prime_mode=false;
void rec(int i,unsigned used,uint64_t mask,int par){
 ++nodes;
 if(i==n){
  int u=a[n-2]+a[n-1]+a[0],v=a[n-1]+a[0]+a[1];
  if(prime_mode){u%=n;v%=n;}
  if(u==v||(mask>>u&1)||(mask>>v&1))return;
  s[n-2]=u;s[n-1]=v;++good;
  if(prime_mode){
   // The s values are a permutation of F_n. V(s)/V(0,...,n-1)
   // equals their permutation sign. Group by translations with a[0]=0.
   int parity=par;
   for(int j=0;j<n;j++)for(int k=j+1;k<n;k++)parity^=s[j]>s[k];
   int c=parity?n-1:1;
   for(int j=0;j<n;j++){int t=(a[(j+3)%n]-a[j]+n)%n;assert(t&&inv[t]);c=c*inv[t]%n;}
   for(int j=1;j<n;j++)vals[j]=(vals[j]+c*a[j])%n;
  }else{
   cpp_int p=par?-1:1;
   for(int j=0;j<n;j++)for(int k=j+1;k<n;k++)p*=s[k]-s[j];
   // Sum all n cyclic rotations: the two Vandermonde signs cancel.
   for(size_t j=0;j<bs.size();j++){
    int b=bs[j];long long t=0;
    for(int k=0;k<n;k++){
     int den=a[(k+3)%n]-a[k];assert(den&&L%den==0);
     t+=(a[(k+b)%n]-a[k])*(L/den);
    }
    sums[j]+=p*t;
   }
  }
  return;
 }
 unsigned rem=((1u<<n)-1)^used;
 while(rem){
  int x=__builtin_ctz(rem);rem&=rem-1;uint64_t m=mask;
  if(i>=2){int z=a[i-2]+a[i-1]+x;if(prime_mode)z%=n;if(m>>z&1)continue;m|=1ULL<<z;s[i-2]=z;}
  a[i]=x;rec(i+1,used|(1u<<x),m,par^(__builtin_popcount(used>>x)&1));
 }
}
int main(int argc,char**argv){
 assert(argc>=2);
 prime_mode=string(argv[1])=="prime";
 n=stoi(argv[prime_mode?2:1]);
 assert(n>=4&&n<=16);
 a.resize(n);s.resize(n);a[0]=0;
 if(prime_mode){
  vals.resize(n);inv.resize(n);
  for(int x=1;x<n;x++)for(int y=1;y<n;y++)if(x*y%n==1)inv[x]=y;
  for(int x=1;x<n;x++)assert(inv[x]);
  rec(1,1,0,0);
  cout<<"p="<<n<<" good="<<good<<" nodes="<<nodes<<" vals:";
  for(int v:vals)cout<<" "<<v;
  cout<<"\n";
 }else{
  for(int j=2;j<argc;j++){int b=stoi(argv[j]);assert(b>=1&&b<n);bs.push_back(b);}
  if(bs.empty())bs={1,2,4,5};
  sums.resize(bs.size());L=1;cpp_int base=1;
  for(int i=1;i<n;i++)L=lcm(L,i);
  for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)base*=j-i;
  rec(1,1,0,0);
  cout<<"n="<<n<<" good="<<good<<" nodes="<<nodes<<" L="<<L<<"\n";
  for(size_t j=0;j<bs.size();j++){assert(sums[j]%(base*L)==0);cout<<bs[j]<<" "<<sums[j]/(base*L)<<"\n";}
 }
}
