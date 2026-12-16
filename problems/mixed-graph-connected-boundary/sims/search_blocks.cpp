#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <random>
#include <vector>
using namespace std;
using Mask=unsigned;
int pc(Mask x){return __builtin_popcount(x);}
using Graph=vector<Mask>;
bool conn(const Graph& g,Mask s){if(!s)return false;Mask c=s&-s,t=c;while(t){int i=__builtin_ctz(t);t&=t-1;Mask a=g[i]&s&~c;c|=a;t|=a;}return c==s;}
int boundary(const Graph& g,Mask s){Mask r=0;for(Mask t=s;t;t&=t-1)r|=g[__builtin_ctz(t)];return pc(r&~s);}
int optimum(const Graph&g,const Graph&h){int n=g.size(),best=0;for(Mask t=0;t<(1u<<(n-2));++t){Mask s=3|(t<<2);if(n-pc(s)<=best)continue;if(conn(h,s))best=max(best,boundary(g,s));}return best;}
void add(Graph &g,int i,int j){g[i]|=1u<<j;g[j]|=1u<<i;}
void rem(Graph &g,int i,int j){g[i]&=~(1u<<j);g[j]&=~(1u<<i);}
int mindeg(int v,int d){return d-(v<2);}
bool minok(const Graph&g,int d){for(int i=0;i<(int)g.size();++i)if(pc(g[i])<mindeg(i,d))return false;return true;}
void dump(const Graph&g,const Graph&h,int best){cout<<"n="<<g.size()<<" optimum="<<best<<" G=";for(int i=0;i<(int)g.size();++i)for(int j=i+1;j<(int)g.size();++j)if(g[i]>>j&1)cout<<i<<"-"<<j<<",";cout<<" H=";for(int i=0;i<(int)h.size();++i)for(int j=i+1;j<(int)h.size();++j)if(h[i]>>j&1)cout<<i<<"-"<<j<<",";cout<<endl;}
int main(int argc,char**argv){mt19937_64 rng(20261206);int nmin=argc>1?atoi(argv[1]):5,nmax=argc>2?atoi(argv[2]):12, reps=argc>3?atoi(argv[3]):50000;for(int n=nmin;n<=nmax;++n){int best=n;for(int rep=0;rep<reps;++rep){Graph g(n),h(n);vector<pair<int,int>> pairs;for(int i=0;i<n;++i)for(int j=i+1;j<n;++j)pairs.push_back({i,j});shuffle(pairs.begin(),pairs.end(),rng);
for(auto [i,j]:pairs){if(pc(g[i])<mindeg(i,2)||pc(g[j])<mindeg(j,2))add(g,i,j);}if(!minok(g,2))abort();for(auto [i,j]:pairs){if(conn(g,(1u<<n)-1))break;add(g,i,j);}shuffle(pairs.begin(),pairs.end(),rng);for(auto [i,j]:pairs)if((g[i]>>j&1)&&pc(g[i])>mindeg(i,2)&&pc(g[j])>mindeg(j,2)){rem(g,i,j);if(!conn(g,(1u<<n)-1))add(g,i,j);}h=g;shuffle(pairs.begin(),pairs.end(),rng);for(auto [i,j]:pairs)if(pc(h[i])<mindeg(i,4)||pc(h[j])<mindeg(j,4))add(h,i,j);shuffle(pairs.begin(),pairs.end(),rng);for(auto [i,j]:pairs)if((h[i]>>j&1)&&!(g[i]>>j&1)&&pc(h[i])>mindeg(i,4)&&pc(h[j])>mindeg(j,4))rem(h,i,j);assert(minok(h,4));int b=optimum(g,h);if(b<best){best=b;dump(g,h,b);}}cout<<"DONE n="<<n<<" best="<<best<<" samples="<<reps<<endl;}}
