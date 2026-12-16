#include <algorithm>
#include <cassert>
#include <cstdint>
#include <chrono>
#include <iostream>
#include <vector>
#include <unordered_map>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std; using boost::multiprecision::cpp_int;
using U=uint64_t;using I=__int128_t;using UI=__uint128_t;
constexpr U P=(U(1)<<61)-1;
U add(U a,U b){U s=a+b;return s>=P?s-P:s;}
U sub(U a,U b){return a>=b?a-b:a+P-b;}
U mul(U a,U b){UI z=UI(a)*b;U v=U(z&P)+U(z>>61);return v>=P?v-P:v;}
U neg(U a){return a?P-a:0;}
struct Search{
 int n; vector<U> w; vector<vector<vector<U>>> ww; vector<U> keys; vector<int64_t> c; vector<int> ls; vector<U> collisions; unordered_map<U,vector<vector<int>>> first; bool found=false;uint64_t total=0;
 Search(int n,U estimate):n(n),w(n+1),ww(n/2+1),c(n+1){keys.reserve(estimate);vector<U> f(n+1,1);for(int i=1;i<=n;++i)f[i]=mul(f[i-1],i);for(int i=0;i<=n;++i)w[i]=mul(mul(f[i],f[n-i]),i*2<=n?U(n-2*i):P-U(2*i-n)); // full signed-subset weights (twice folded odd)
  // ww[a][b] is the dual functional for a 2-cycles and b 3-cycles.
  for(int a=0;a<=n/2;++a){ww[a].resize((n-2*a)/3+1);for(int b=0;b<(int)ww[a].size();++b){int d=n-2*a-3*b;auto &v=ww[a][b];v.resize(d+1);for(int i=0;i<=d;++i){if(a>0)v[i]=sub(ww[a-1][b][i],ww[a-1][b][i+2]);else if(b>0)v[i]=add(ww[a][b-1][i],ww[a][b-1][i+3]);else v[i]=w[i];}}}
  c[0]=1;
 }
 U value(int a,int b,int used) const {auto &v=ww[a][b];I x=0; // for n<=156, at most 39 long parts, each |c[i]|<=2^39; sum fits signed 128.
  for(int i=0;i<=used;++i)x+=I(c[i])*v[i];x%=P;if(x<0)x+=P;return U(x);
 }
 cpp_int exact(const vector<int>& a) const {vector<cpp_int> p(n+1);p[0]=1;int d=0;for(int l:a){for(int i=d;i>=0;--i)p[i+l]+=(l%2?1:-1)*p[i];d+=l;}vector<cpp_int> f(n+1,1);for(int i=1;i<=n;++i)f[i]=f[i-1]*i;cpp_int x=0;for(int i=0;i<=n;++i)x+=p[i]*f[i]*f[n-i]*(n-2*i);return x;}
 void hit(U val,int a,int b,bool check){if(!check){keys.push_back(val);++total;return;}if(!binary_search(collisions.begin(),collisions.end(),val))return;auto p=ls;p.insert(p.end(),a,2);p.insert(p.end(),b,3);sort(p.begin(),p.end());auto &prev=first[val];for(const auto &q:prev){if(exact(q)==exact(p)){cout<<"EXACT COLLISION mass="<<n<<" A:";for(int x:q)cout<<' '<<x;cout<<" B:";for(int x:p)cout<<' '<<x;cout<<"\n"<<flush;found=true;}else{cout<<"false modular hit n="<<n<<" key="<<val<<"\n"<<flush;}}prev.push_back(move(p));}

 void rec(int rem,int hi,bool odd,bool check){if(found)return;int used=n-rem;
  // fill residual exclusively with 2 and 3, unique by multiplicities; require odd parity
  for(int b=rem%2;b<=rem/3;b+=2){int a=(rem-3*b)/2;if((odd^(a%2))==1)hit(value(a,b,used),a,b,check);}
  for(int l=4;l<=min(hi,rem);++l){if(rem-l==1)continue;int s=l%2?1:-1;for(int j=used;j>=0;--j)c[j+l]+=s*c[j];ls.push_back(l);rec(rem-l,l,odd^(s==-1),check);ls.pop_back();for(int j=0;j<=used;++j)c[j+l]-=s*c[j];if(found)return;}
 }
};
// Exact duplicate handling for all pairs (not just one representative).
int main(int argc,char**argv){int lo=argc>1?stoi(argv[1]):106,hi=argc>2?stoi(argv[2]):130;assert(hi<=156);vector<U> even(hi+1),odd(hi+1);even[0]=1;for(int k=2;k<=hi;++k)for(int n=k;n<=hi;++n){if(k%2){even[n]+=even[n-k];odd[n]+=odd[n-k];}else{even[n]+=odd[n-k];odd[n]+=even[n-k];}}
 U total=0;for(int n=lo;n<=hi;++n){auto start=chrono::steady_clock::now();Search s(n,odd[n]);s.rec(n,n,false,false);assert(s.total==odd[n]&&s.keys.size()==odd[n]);auto mid=chrono::steady_clock::now();sort(s.keys.begin(),s.keys.end());uint64_t pairs=0;for(size_t i=1;i<s.keys.size();++i)if(s.keys[i]==s.keys[i-1]){if(i<2||s.keys[i]!=s.keys[i-2])s.collisions.push_back(s.keys[i]);++pairs;}
 if(pairs){s.keys.clear();s.keys.shrink_to_fit();s.rec(n,n,false,true);if(s.found)return 2;}
 total+=s.total;cout<<"mass "<<n<<" odd "<<s.total<<" modular pairs "<<pairs<<" cumulative "<<total<<" enum_s "<<chrono::duration<double>(mid-start).count()<<" full_s "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n"<<flush;}
 cout<<"No exact collision in searched equal-mass range.\n";
}
