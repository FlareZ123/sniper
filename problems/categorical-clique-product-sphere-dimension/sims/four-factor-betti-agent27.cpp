// Exact signed independent-set evaluation for K_t x K_a x K_b x K_c.
#include <bits/stdc++.h>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;using U=__uint128_t;using Z=boost::multiprecision::cpp_int;
struct Hash{size_t operator()(U x)const{uint64_t a=x,b=x>>64;return a^(b+0x9e3779b97f4a7c15ULL+(a<<6)+(a>>2));}};
int bit(U x){uint64_t a=x;return a?__builtin_ctzll(a):64+__builtin_ctzll(uint64_t(x>>64));}
using Weights=unordered_map<U,Z,Hash>;
struct Solver{
 int n; vector<U> adj; vector<unordered_map<U,Z,Hash>> memo; uint64_t calls=0,trans=0,largest=0;
 Solver(int a,int b,int c,int t):n(a*b*c),adj(n),memo(t+1){assert(n<=125);vector<array<int,3>> v;for(int i=0;i<a;++i)for(int j=0;j<b;++j)for(int k=0;k<c;++k)v.push_back({i,j,k});for(int i=0;i<n;++i)for(int j=0;j<n;++j)if(v[i][0]!=v[j][0]&&v[i][1]!=v[j][1]&&v[i][2]!=v[j][2])adj[i]|=U(1)<<j;}
 bool iso(U C){for(U p=C;p;p&=p-1)if(!(adj[bit(p)]&C))return true;return false;}
 Weights weights(U C){Weights w;w[C]=1;unordered_set<U,Hash> seen;for(U p=C;p;p&=p-1){U a=adj[bit(p)]&C;if(!a)return {};if(!seen.insert(a).second)continue;auto next=w;for(auto const&[D,z]:w)next[D&~a]-=z;for(auto it=next.begin();it!=next.end();)if(it->second==0)it=next.erase(it);else ++it;w.swap(next);largest=max<uint64_t>(largest,w.size());if(w.size()>5000000)throw runtime_error("mask state cap");}return w;}
 Z solve(int t,U C){if(!C)return 1;if(t<=1||iso(C))return 0;auto found=memo[t].find(C);if(found!=memo[t].end())return found->second;++calls;
 U comp=C&-C,prev=0;while(comp!=prev){prev=comp;for(U p=comp;p;p&=p-1)comp|=adj[bit(p)]&C;}
 if(comp!=C){Z z=solve(t,comp)*solve(t,C^comp);memo[t][C]=z;return z;}
 auto w=weights(C);Z z=0;for(auto const&[D,k]:w){if(D==C)z+=k*solve(t-1,C);else if(!D||t>2){++trans;z+=k*solve(t-1,D);}}
 memo[t][C]=z;return z;
 }
};
int main(int argc,char**argv){if(argc!=5)return 2;int a=atoi(argv[1]),b=atoi(argv[2]),c=atoi(argv[3]),t=atoi(argv[4]);assert(a>0&&b>0&&c>0&&t>0);Solver s(a,b,c,t);U full=(U(1)<<s.n)-1;auto z=s.solve(t,full);cout<<a<<","<<b<<","<<c<<","<<t<<" signed="<<z<<" calls="<<s.calls<<" transitions="<<s.trans<<" largest="<<s.largest<<"\n";}
