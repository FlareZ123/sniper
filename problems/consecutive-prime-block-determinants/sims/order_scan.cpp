#include <algorithm>
#include <cstdint>
#include <iostream>
#include <vector>
#include <unordered_map>
#include <functional>
#include <cstdlib>
using namespace std;
using u32=uint32_t;using u64=uint64_t;
u32 powmod(u32 b,u32 e,u32 p){u64 a=1,inv=UINT64_MAX/p;auto mod=[&](u64 x){u64 q=(u64)(((__uint128_t)x*inv)>>64);u64 r=x-q*p;return (u32)(r>=p?r-p:r);};while(e){if(e&1)a=mod(a*b);b=mod(u64(b)*b);e>>=1;}return a;}
int main(int argc,char**argv){u32 maxp=argc>1?strtoul(argv[1],nullptr,10):300000000; int first=argc>2?atoi(argv[2]):3; vector<uint16_t> spf(maxp/2+1);for(u32 p=3;u64(p)*p<=maxp;p+=2)if(!spf[p/2])for(u64 q=u64(p)*p;q<=maxp;q+=2*p)if(!spf[q/2])spf[q/2]=p;cerr<<"sieve done\n";
 auto order=[&](u32 p,u32 w){u32 x=p-1,d=x,forced=1;u32 fs[16];int nf=0;while(x>1){u32 l;if(x%2==0)l=2;else{l=spf[x/2];if(!l)l=x;}fs[nf++]=l;while(x%l==0)x/=l;}for(int k=nf-1;k>=0;k--){u32 l=fs[k];while(d%l==0&&powmod(2,d/l,p)==1)d/=l;u32 y=d;while(y%l==0){forced*=l;y/=l;}if(forced>w)return u32(0);}return d;};
 vector<u32>b{2};int n=2;u64 targets=0,arcs=0;int last=0;u32 lastp=0;
 auto test=[&](){if(n<first)return false;u32 w=b.back()-b.front();vector<vector<int>> adj(n);unordered_map<u32,int> seen;for(int j=0;j<n;j++){u32 d=order(b[j],w);if(!d||d>w)continue;targets++;if(auto it=seen.find(d);it!=seen.end()){cout<<"DUPLICATE n="<<n<<" p="<<b[it->second]<<" q="<<b[j]<<" d="<<d<<" bounds="<<b.front()<<","<<b.back()<<"\n";return true;}seen[d]=j;for(u64 x=b[j];x>=b.front()+u64(d);){x-=d;auto it=lower_bound(b.begin(),b.end(),x);if(it!=b.end()&&*it==x){adj[it-b.begin()].push_back(j);arcs++;}}for(u64 x=u64(b[j])+d;x<=b.back();x+=d){auto it=lower_bound(b.begin(),b.end(),x);if(it!=b.end()&&*it==x){adj[it-b.begin()].push_back(j);arcs++;}}}
 vector<int> color(n),parent(n,-1);function<bool(int)>dfs=[&](int i){color[i]=1;for(int j:adj[i]){if(color[j]==1){cout<<"CYCLE n="<<n<<" p="<<b[j]<<" backwards=";for(int v=i;v!=j;v=parent[v])cout<<b[v]<<",";cout<<" bounds="<<b.front()<<","<<b.back()<<"\n";return true;}if(color[j]==0){parent[j]=i;if(dfs(j))return true;}}color[i]=2;return false;};for(int i=0;i<n;i++)if(!color[i]&&dfs(i))return true;return false;};
 for(u32 p=3;p<=maxp;p+=2)if(!spf[p/2]){b.push_back(p);if((int)b.size()==n){if(test())return 0;last=n;lastp=p;if(n%500==0)cerr<<"n="<<n<<" p="<<p<<" targets="<<targets<<" arcs="<<arcs<<"\n";n++;b.clear();}}cout<<"complete last="<<last<<" lastprime="<<lastp<<" targets="<<targets<<" arcs="<<arcs<<"\n";}
