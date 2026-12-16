// Search exact first-moment collisions at equal nontrivial mass and odd parity.
// A 61-bit prime residue rejects unequal rational moments; a modular hit
// is independently checked with arbitrary-precision integer numerators.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using boost::multiprecision::cpp_int;
using U=uint64_t;using I=__int128_t;using U128=__uint128_t;
constexpr U P=(U(1)<<61)-1;
U mul(U a,U b){return U(U128(a)*b%P);}
U mix(U x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}
struct Search{
 int n; vector<U> w,keys; vector<uint32_t> ids; vector<int64_t> c; vector<int> ls,previous; vector<pair<U,uint32_t>> additional;
 U mask;uint32_t count=0,target=0,visited=0;uint64_t hits=0;bool found=false;
 Search(int n,U estimate):n(n),w(n/2+1),c(n+1){U len=1;while(len<2*estimate)len*=2;mask=len-1;keys.resize(len);ids.resize(len);vector<U> f(n+1,1);for(int i=1;i<=n;++i)f[i]=mul(f[i-1],i);for(int i=0;i<=n/2;++i)w[i]=mul(mul(f[i],f[n-i]),n-2*i);c[0]=1;}
 U value()const{I x=0;for(int i=0;i<=n/2;++i)x+=I(c[i])*w[i];x%=P;if(x<0)x+=P;return U(x);}
 void reconstruct(int rem,int lo,bool odd){if(!rem){if(odd&&visited++==target)previous=ls;return;}if(!previous.empty())return;for(int l=lo;l<=rem;++l){if(rem!=l&&rem-l<l){l=rem-1;continue;}ls.push_back(l);reconstruct(rem-l,l,odd^(l%2==0));ls.pop_back();if(!previous.empty())return;}}
 cpp_int exact(const vector<int>& a)const{vector<cpp_int> p(n+1);p[0]=1;int d=0;for(int l:a){for(int i=d;i>=0;--i)p[i+l]+=(l%2?1:-1)*p[i];d+=l;}vector<cpp_int> f(n+1,1);for(int i=1;i<=n;++i)f[i]=f[i-1]*i;cpp_int x=0;for(int i=0;i<=n/2;++i)x+=p[i]*f[i]*f[n-i]*(n-2*i);return x;}
 void compare(uint32_t id,U key){auto cur=ls;ls.clear();previous.clear();target=id;visited=0;reconstruct(n,2,false);ls=cur;assert(!previous.empty());++hits;if(exact(previous)==exact(cur)){cout<<"EXACT COLLISION mass="<<n<<" A:";for(int x:previous)cout<<' '<<x;cout<<" B:";for(int x:cur)cout<<' '<<x;cout<<"\n"<<flush;found=true;}else{cout<<"false modular hit n="<<n<<" key="<<key<<"\n"<<flush;}}
 void rec(int rem,int lo,bool odd){if(found)return;if(!rem){if(!odd)return;U key=value()+1,i=mix(key)&mask;while(keys[i]&&keys[i]!=key)i=(i+1)&mask;if(keys[i]){compare(ids[i],key);for(auto p:additional)if(p.first==key&&!found)compare(p.second,key);additional.emplace_back(key,count);}else{keys[i]=key;ids[i]=count;}++count;return;}
 int used=n-rem;for(int l=lo;l<=rem;++l){if(rem!=l&&rem-l<l){l=rem-1;continue;}int s=l%2?1:-1;for(int j=used;j>=0;--j)c[j+l]+=s*c[j];ls.push_back(l);rec(rem-l,l,odd^(s==-1));ls.pop_back();for(int j=0;j<=used;++j)c[j+l]-=s*c[j];if(found)return;}}
};
int main(int argc,char**argv){int lo=argc>1?stoi(argv[1]):66,hi=argc>2?stoi(argv[2]):100;assert(hi<=120);vector<U> even(hi+1),odd(hi+1);even[0]=1;for(int k=2;k<=hi;++k)for(int n=k;n<=hi;++n){if(k%2){even[n]+=even[n-k];odd[n]+=odd[n-k];}else{even[n]+=odd[n-k];odd[n]+=even[n-k];}}U total=0;for(int n=lo;n<=hi;++n){assert(odd[n]<uint64_t(1)<<32);Search s(n,odd[n]);s.rec(n,2,false);if(s.found)return 0;assert(s.count==odd[n]);total+=s.count;cout<<"mass "<<n<<" odd "<<s.count<<" false modular hits "<<s.hits<<" cumulative "<<total<<"\n"<<flush;}cout<<"No exact collision in searched equal-mass range.\n";}
