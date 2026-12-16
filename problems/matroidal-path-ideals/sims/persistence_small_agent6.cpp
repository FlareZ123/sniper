// g++ -O3 -std=c++17 persistence_small_agent6.cpp -o check && ./check 8
// Optional: ./check 9 start stop, checking only that half-open interval of
// canonical 8-vertex parents at order nine (all smaller orders still tested).
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <set>
#include <stdexcept>
#include <vector>
using namespace std;using U=uint32_t;using V=uint64_t;
int pc(U x){return __builtin_popcount(x);}int pos(U x){return __builtin_ctz(x);}void req(bool v){if(!v)throw runtime_error("certificate mismatch");}
int ix(int i,int j){if(i>j)swap(i,j);return j*(j-1)/2+i;}
vector<U> graph(int n,V code){vector<U>a(n);for(int j=1;j<n;j++)for(int i=0;i<j;i++)if(code>>ix(i,j)&1)a[i]|=1u<<j,a[j]|=1u<<i;return a;}
// Canonical code under all degree-sorted relabelings. Isomorphic graphs
// have identical such codes, and equality of codes gives an isomorphism.
V canonical(int n,V code){auto a=graph(n,code);vector<vector<int>>groups(n);for(int i=0;i<n;i++)groups[pc(a[i])].push_back(i);vector<int> p(n);V best=~V(0);
 auto dfs=[&](auto&&self,int d,int j,V c)->void{while(d<n&&groups[d].empty())d++;if(d==n){best=min(best,c);return;}auto&g=groups[d];do{V z=c;for(int u:g){for(int i=0;i<j;i++)if(a[p[i]]>>u&1)z|=V(1)<<ix(i,j);p[j++]=u;}self(self,d+1,j,z);j-=g.size();}while(next_permutation(g.begin(),g.end()));};dfs(dfs,0,0,0);return best;}
vector<V> children(int n,const vector<V>&parents){set<V> codes;int shift=(n-1)*(n-2)/2;for(V c:parents)for(U s=0;s<(1u<<(n-1));s++)codes.insert(canonical(n,c|(V(s)<<shift)));return vector<V>(codes.begin(),codes.end());}
struct R{U nonempty=0,bad=0;};uint64_t states=0,queries=0;
R spectrum(int n,V code){auto a=graph(n,code);int N=1<<n;array<U,512>ep{};array<uint8_t,512>mx{};R r;for(U S=1;S<(U)N;S++){int k=pc(S);if(k==1)ep[S]=S;else for(U u=S;u;u&=u-1){U x=u&-u;if(ep[S^x]&a[pos(x)])ep[S]|=x;}if(ep[S]){r.nonempty|=1u<<k;mx[S]=k;}else for(U u=S;u;u&=u-1){mx[S]=max(mx[S],mx[S^(u&-u)]);if(mx[S]==k-1)break;}++states;}
 for(U S=1;S<(U)N;S++){int t=pc(S)+1;if(t<3||t>n-2||(r.bad>>t&1)||!(r.nonempty>>t&1))continue;U E=0;for(U u=(N-1)^S;u;u&=u-1){U x=u&-u;if(ep[S|x])E|=x;}++queries;if(E&&mx[(N-1)^E]>=t)r.bad|=1u<<t;}
 return r;}
int main(int argc,char**argv){int maxn=argc>1?atoi(argv[1]):8,start=argc>2?atoi(argv[2]):0,stop=argc>3?atoi(argv[3]):12346;req(maxn>=1&&maxn<=9);vector<V>parents={0};uint64_t even=0,two=0;set<V> uniqueEven,uniqueTwo;array<int,9>counts={0,1,2,4,11,34,156,1044,12346};
 for(int n=1;n<=maxn;n++){uint64_t tested=0;int shift=(n-1)*(n-2)/2;auto visit=[&](V code){R r=spectrum(n,code);bool e=false,p=false;for(int t=3;t<=n-2;t++)if((r.nonempty>>t&1)&&!(r.bad>>t&1)&&(r.bad>>(t+1))){e|=t%2==0;p|=(r.nonempty>>(t+1)&1)&&!(r.bad>>(t+1)&1);}if(e){++even;uniqueEven.insert(canonical(n,code));}if(p){++two;uniqueTwo.insert(canonical(n,code));}if(n<=8)req(!e&&!p);++tested;};
  if(n==1)visit(0);else{int lo=n==9?start:0,hi=n==9?min(stop,(int)parents.size()):parents.size();req(lo>=0&&lo<=hi);for(int i=lo;i<hi;i++)for(U s=0;s<(1u<<(n-1));s++)visit(parents[i]|(V(s)<<shift));if(n<maxn){parents=children(n,parents);req(parents.size()==(size_t)counts[n]);}}
  cout<<"n="<<n<<" tested="<<tested<<" cumulative states="<<states<<" queries="<<queries<<" even="<<even<<" two="<<two<<"\n";
 }
 for(V c:uniqueEven)cout<<"even-counterexample code="<<c<<"\n";for(V c:uniqueTwo)cout<<"two-counterexample code="<<c<<"\n";cout<<"PASS (all orders through 8)\n";
}
