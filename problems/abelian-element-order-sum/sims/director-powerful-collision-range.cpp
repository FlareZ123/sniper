#include <algorithm>
#include <cstdint>
#include <iostream>
#include <map>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
using u64=uint64_t; using u128=__uint128_t;
struct Hash { size_t operator()(u128 x) const {u64 a=x,b=x>>64; a^=b+0x9e3779b97f4a7c15ULL+(a<<6)+(a>>2);a^=a>>30;a*=0xbf58476d1ce4e5b9ULL;a^=a>>27;a*=0x94d049bb133111ebULL;return a^(a>>31);} };
string decimal(u128 x){if(!x)return "0";string s;while(x){s+=char('0'+x%10);x/=10;}reverse(s.begin(),s.end());return s;}
u64 lo,hi,counts[4]={}; vector<u64> primes; using Part=vector<int>; map<int,vector<Part>> pc; map<pair<u64,int>,vector<u128>> cache;
void partition(int n,int cap,Part& a,vector<Part>& out){if(!n){out.push_back(a);return;}for(int k=min(n,cap);k>=1;--k){a.push_back(k);partition(n-k,k,a,out);a.pop_back();}}
const vector<Part>& parts(int n){auto it=pc.find(n);if(it!=pc.end())return it->second;Part a;vector<Part> out;partition(n,n,a,out);return pc.emplace(n,move(out)).first->second;}
const vector<u128>& local(u64 p,int n){auto key=make_pair(p,n);auto it=cache.find(key);if(it!=cache.end())return it->second;vector<u128> out;vector<u128> powers(n+1,1);for(int k=1;k<=n;k++)powers[k]=powers[k-1]*p;for(auto& a:parts(n)){int s=0;u128 prev=1,psi=1;for(int j=1;j<=a[0];j++){for(int k:a)s+=k>=j;auto z=powers[s];psi+=powers[j]*(z-prev);prev=z;}out.push_back(psi);}return cache.emplace(key,move(out)).first->second;}
vector<pair<u64,int>> factors;
void printshape(size_t idx){vector<size_t> indices;for(auto it=factors.rbegin();it!=factors.rend();it++){size_t m=parts(it->second).size();indices.push_back(idx%m);idx/=m;}reverse(indices.begin(),indices.end());for(size_t i=0;i<factors.size();i++){cout<<factors[i].first<<"^(";for(int t:parts(factors[i].second)[indices[i]])cout<<t<<",";cout<<") ";}}
void visit(size_t start,u64 n,const vector<u128>& states){for(size_t i=start;i<primes.size();i++){u64 p=primes[i];if(p*p>hi/n)break;u64 pa=p*p;for(int a=2;pa<=hi/n;a++){u64 nn=n*pa;factors.emplace_back(p,a);auto& l=local(p,a);bool extend=i+1<primes.size() && primes[i+1]*primes[i+1]<=hi/nn;
if(nn>lo || extend){vector<u128> next;next.reserve(states.size()*l.size());for(auto v:states)for(auto u:l)next.push_back(v*u);if(nn>lo){auto off=factors.size()==1?0:2;counts[off]++;counts[off+1]+=next.size();unordered_map<u128,size_t,Hash> seen;seen.reserve(next.size());for(size_t j=0;j<next.size();j++){auto [it,ok]=seen.emplace(next[j],j);if(!ok){cout<<"COLLISION "<<nn<<" psi="<<decimal(next[j])<<" ";printshape(it->second);cout<<" vs ";printshape(j);cout<<endl;}}}if(extend)visit(i+1,nn,next);}factors.pop_back();if(pa>hi/p)break;pa*=p;}}}
int main(int argc,char** argv){lo=argc>1?stoull(argv[1]):105345515520ULL;hi=argc>2?stoull(argv[2]):1000000000000ULL;if(hi<=lo || hi>1000000000000ULL)return 2;u64 s=0;while((s+1)*(s+1)<=hi)++s;vector<bool> sieve(s+1,true);sieve[0]=sieve[1]=false;for(u64 p=2;p*p<=s;p++)if(sieve[p])for(u64 j=p*p;j<=s;j+=p)sieve[j]=false;for(u64 p=2;p<=s;p++)if(sieve[p])primes.push_back(p);visit(0,1,{1});cout<<"RANGE "<<lo<<" "<<hi<<" counts";for(auto c:counts)cout<<" "<<c;cout<<endl;}
