// Independent exact all-rank classification for joins of cluster graphs.
// g++ -O3 -std=c++17 cluster.cpp -o cluster; ./cluster 16
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using Parts=vector<int>;using Graph=vector<Parts>;
struct Spectrum {int longest; vector<int> bad;};
Spectrum classify(const Graph&G){int n=0;for(auto&h:G)n+=accumulate(h.begin(),h.end(),0);int L=n;vector<int>d(n+2);for(auto h:G){sort(h.begin(),h.end(),greater<int>());int p=h.size(),N=accumulate(h.begin(),h.end(),0),m=n-N;vector<int>C(p+1);for(int i=0;i<p;i++)C[i+1]=C[i]+h[i];L=min(L,m+C[min(p,m+1)]);
 auto add=[&](int a,int b){a=max(a,2);b=min(b,n);if(a<=b)d[a]++,d[b+1]--;};
 for(int j=2;j<=min(p,m+1);j++)add(2*j-1,C[j-1]+j-2);
 for(int j=1;j<=min(p-1,m+1);j++){int best=-1;for(int e=0;e<p;e++)if(h[e]>=2){int sum=(e<j?C[j+1]-h[e]:C[j]),smallest=h[e<j?j:j-1];int A=sum-max({int(j==m+1),smallest-h[e]+1,0});best=max(best,A);}if(best>=j)add(2*j,j+best);}
 }for(int i=1;i<=n;i++)d[i]+=d[i-1];d.resize(n+1);for(int i=0;i<=n;i++)d[i]=(i&&i<=L)?(d[i]?-1:1):0;return {L,d};}
using Mask=uint32_t;
vector<int> brute(const Graph&G,uint64_t &sets,uint64_t &queries){int n=0;for(auto&h:G)n+=accumulate(h.begin(),h.end(),0);vector<int>g,c;int ci=0;for(int i=0;i<(int)G.size();i++)for(int s:G[i]){for(int j=0;j<s;j++)g.push_back(i),c.push_back(ci);ci++;}assert((int)g.size()==n);Mask lim=Mask(1)<<n;vector<Mask>adj(n),end(lim);for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(i!=j&&(g[i]!=g[j]||c[i]==c[j]))adj[i]|=Mask(1)<<j;for(int i=0;i<n;i++)end[Mask(1)<<i]=Mask(1)<<i;vector<vector<Mask>>bases(n+1);for(Mask m=1;m<lim;m++){sets++;if(!end[m])continue;bases[__builtin_popcount(m)].push_back(m);for(Mask e=end[m];e;e&=e-1){int v=__builtin_ctz(e);for(Mask a=adj[v]&~m;a;a&=a-1)end[m|(a&-a)]|=a&-a;}}
 vector<int>res(n+1);for(int t=1;t<=n;t++)if(!bases[t].empty()){res[t]=1;vector<char>sup(lim);for(Mask b:bases[t])sup[b]=1;for(int i=0;i<n;i++)for(Mask m=0;m<lim;m++)if(m&(Mask(1)<<i))sup[m]|=sup[m^(Mask(1)<<i)];for(Mask a:bases[t]){for(Mask x=a;x;x&=x-1){queries++;Mask S=a^(x&-x),bad=0;for(Mask y=(lim-1)^a;y;y&=y-1)if(!end[S|(y&-y)])bad|=y&-y;if(sup[S|bad]){res[t]=-1;break;}}if(res[t]<0)break;}}
 return res;}
vector<Graph> graphs(int n){vector<Parts> f;Parts h;function<void(int,int)>pt=[&](int left,int lo){if(!left){if(h.size()>=2||h==Parts{1})f.push_back(h);return;}for(int i=lo;i<=left;i++){h.push_back(i);pt(left-i,i);h.pop_back();}};for(int k=1;k<=n;k++)pt(k,1);vector<Graph>all;Graph G;function<void(int,int)>go=[&](int left,int lo){if(!left){if(G.size()>=2||n==1)all.push_back(G);return;}for(int i=lo;i<(int)f.size();i++){int k=accumulate(f[i].begin(),f[i].end(),0);if(k>left)continue;G.push_back(f[i]);go(left-k,i);G.pop_back();}};go(n,0);return all;}
int main(int argc,char**argv){int N=argc>1?stoi(argv[1]):14;uint64_t total=0,ranks=0,sets=0,queries=0;for(int n=1;n<=N;n++){auto all=graphs(n);for(auto &G:all){auto a=classify(G);auto b=brute(G,sets,queries);if(a.bad!=b){cerr<<"FAIL n="<<n<<" G=";for(auto &h:G){cerr<<"(";for(int k:h)cerr<<k<<",";cerr<<")";}cerr<<" got ";for(int k:a.bad)cerr<<k+1;cerr<<" want ";for(int k:b)cerr<<k+1;cerr<<endl;return 1;}bool even=false,odd=false;for(int t=2;t<=n;t++){if(even)assert(b[t]!=-1);if(odd&&t%2)assert(b[t]!=-1);if(t%2==0&&b[t]==1)even=true;if(t>=5&&t%2&&b[t]==1)odd=true;}total++;ranks+=n;}cout<<"n="<<n<<" graphs="<<all.size()<<" total="<<total<<" ranks="<<ranks<<" subsets="<<sets<<" queries="<<queries<<" PASS"<<endl;}}
