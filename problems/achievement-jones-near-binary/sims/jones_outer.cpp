// Exact outer hull intervals for the first Jones series.
// Compile g++ -std=c++17 -O3 jones_outer.cpp -o jones_outer
// Run ./jones_outer 6 12 20 24 26 28 (n=28 requires substantial RAM).
#include <algorithm>
#include <iostream>
#include <string>
#include <vector>
using namespace std;
using I=__int128_t;
I ipow(I a,int n){I r=1;while(n--)r*=a;return r;}
string dec(I x){if(!x)return "0";string s;while(x){s.push_back('0'+x%10);x/=10;}reverse(s.begin(),s.end());return s;}
struct Interval{I lo,hi;};
int main(int argc,char**argv){for(int ai=1;ai<argc;ai++){int n=stoi(argv[ai]);if(n<1||n>40) return 2;I scale=4*ipow(6,n), r=4*ipow(3,n)+(n%2?1:-1)*ipow(2,n);vector<Interval> a{{0,r}};for(int k=n;k>=1;k--){I x=scale/ipow(2,k)+(k%2?-1:1)*scale/ipow(3,k);vector<Interval> b;b.reserve(2*a.size());size_t i=0,j=0;while(i<a.size()||j<a.size()){Interval z;if(j==a.size()||(i<a.size()&&a[i].lo<=a[j].lo+x))z=a[i++];else{z={a[j].lo+x,a[j].hi+x};j++;}if(b.empty()||b.back().hi<z.lo)b.push_back(z);else b.back().hi=max(b.back().hi,z.hi);}a.swap(b);}I measure=0,longest=0;for(auto z:a){measure+=z.hi-z.lo;longest=max(longest,z.hi-z.lo);} // future gap loss
I loss=(n%2?3:2)*ipow(4,n);cout<<"n="<<n<<" components="<<a.size()<<" scale="<<dec(scale)<<" hull_measure_numerator="<<dec(measure)<<" lower_measure_numerator="<<dec(measure-loss)<<" max_component_numerator="<<dec(longest)<<"\n";}}
