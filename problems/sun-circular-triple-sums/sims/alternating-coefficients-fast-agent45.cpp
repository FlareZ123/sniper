// Exact reflection-paired integer coefficient evaluator, n=14 or 15.
// g++ -O3 -std=c++17 alternating-coefficients-fast-agent45.cpp -o check
// ./check 14 ; ./check 15  (n=15 requires about 3 GB memory)
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <unordered_map>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std; using boost::multiprecision::cpp_int;
using U=uint64_t; using I=int64_t;
int n,L; int a[24]; int divv[48]; I good=0,nodes=0;
unordered_map<U,array<I,2>> totals;
void rec(int i,unsigned used,U mask,int par){
 ++nodes;
 if(i==n){
   int u=a[n-2]+a[n-1],v=a[n-1]+a[1];
   if(u==v||(mask>>u&1)||(mask>>v&1))return;
   if(a[1]>a[n-1])return;
   par^=__builtin_popcountll(mask>>u)&1;mask|=1ull<<u;
   par^=__builtin_popcountll(mask>>v)&1;mask|=1ull<<v;
   ++good;
   I t1=0,t2=0;
   for(int k=0;k<n;k++){
     int d=a[(k+3)%n]-a[k],h=divv[d+n];
     t1+=(a[(k+1)%n]-a[k])*h;
     t2+=(a[(k+2)%n]-a[k])*h;
   }
   auto& z=totals[mask];
   I m1=n*(I)L+t1-t2,m2=n*(I)L+t2-t1;
   assert((__int128)good*n*L*(2*n-1)<INT64_MAX);
   z[0]+=par?-m1:m1;z[1]+=par?-m2:m2;
   return;
 }
 unsigned rem=((1u<<n)-1)^used;
 if(i==n-1)rem &= ~((1u<<(a[1]+1))-1);
 while(rem){
   int x=__builtin_ctz(rem);rem&=rem-1;
   U m=mask;int p=par^(__builtin_popcount(used>>x)&1);
   if(i>=2){int z=a[i-2]+a[i-1]+x;if(m>>z&1)continue;p^=__builtin_popcountll(m>>z)&1;m|=1ull<<z;}
   a[i]=x;rec(i+1,used|(1u<<x),m,p);
 }
}
int main(int argc,char**argv){
 n=argc>1?atoi(argv[1]):14;assert(n==14||n==15);
 L=1;cpp_int base=1;for(int i=1;i<n;i++)L=lcm(L,i);
 for(int i=1;i<n;i++){divv[n+i]=L/i;divv[n-i]=-L/i;}
 for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)base*=j-i;
 a[0]=0;totals.reserve(1000000);rec(1,1,0,0);
 cout<<"n="<<n<<" good half="<<good<<" nodes="<<nodes<<" L="<<L<<" masks="<<totals.size()<<endl;
 cpp_int c1=0,c2=0;
 for(auto &entry:totals){
   U m=entry.first;auto t=entry.second;if(!t[0]&&!t[1])continue;
   cpp_int p=1;int s[24],l=0;
   while(m){s[l++]=__builtin_ctzll(m);m&=m-1;}assert(l==n);
   for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)p*=s[j]-s[i];
   c1+=p*t[0];c2+=p*t[1];
 }
 assert(c1%(base*L)==0&&c2%(base*L)==0);
 cout<<"1 "<<c1/(base*L)<<" rem="<<c1%(base*L)<<endl<<"2 "<<c2/(base*L)<<" rem="<<c2%(base*L)<<endl;
}
