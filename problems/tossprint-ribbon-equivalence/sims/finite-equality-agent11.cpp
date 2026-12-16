// Exact finite equality certificate; C++17, no probabilistic signature comparison.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
struct DSU{vector<int> p;DSU(int n):p(n){iota(p.begin(),p.end(),0);}int root(int x){while(x!=p[x]) x=p[x]=p[p[x]];return x;}void join(int a,int b){a=root(a);b=root(b);if(a!=b)p[b]=a;}};
int rev(int x,int len){int r=0;for(int i=0;i<len;i++){r=2*r+(x&1);x>>=1;}return r;}
int inter(int a,int d,int b,int e){int r=0;for(int j=0;j<e;j++){r|=a<<(j*d);if(j+1<e)r|=((b>>j)&1)<<(j*d+d-1);}return r;}
string sig(int x,int l){string s(l*(l+3)/2,'\0');int k=0;for(int d=1;d<=l;d++){int cnt=__builtin_popcount((unsigned)x&((1u<<d)-1));for(int i=0;i+d<=l;i++){s[k+cnt]++;if(i+d<l)cnt+=((x>>(i+d))&1)-((x>>i)&1);}k+=d+1;}assert(k==(int)s.size());return s;}
int main(){for(int n:{8,9,12,15,16,18,20,21}){int l=n-1,N=1<<l;DSU dsu(N);for(int x=0;x<N;x++){dsu.join(x,rev(x,l));for(int d=2;d<n;d++)if(n%d==0){int e=n/d,a=x&((1<<(d-1))-1),b=0;for(int j=0;j<e-1;j++)b|=((x>>(j*d+d-1))&1)<<j;if(inter(a,d,b,e)==x){dsu.join(x,inter(rev(a,d-1),d,b,e));dsu.join(x,inter(a,d,rev(b,e-1),e));}}}unordered_map<string,int> seen;int fail=0,components=0;for(int x=0;x<N;x++){int r=dsu.root(x);components+=r==x;auto [it,new_]=seen.emplace(sig(x,l),r);if(it->second!=r)fail++;}cout<<n<<" words="<<N<<" components="<<components<<" tossprints="<<seen.size()<<" cross="<<fail<<endl;assert(!fail);}}
