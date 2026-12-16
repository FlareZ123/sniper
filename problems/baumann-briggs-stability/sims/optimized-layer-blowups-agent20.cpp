#include <algorithm>
#include <array>
#include <cstdint>
#include <functional>
#include <iostream>
#include <limits>
#include <set>
#include <string>
#include <vector>
using namespace std;
int main(int argc,char**argv){int W=argc>1?stoi(argv[1]):6;int p,r,m;string g6;long long checked=0;double worst=0;while(cin>>p>>r>>m>>g6){vector<pair<int,int>>edges(m);int adj[8]={};for(auto &[a,b]:edges){cin>>a>>b;adj[a]|=1<<b;adj[b]|=1<<a;}const int S=1<<p;vector<int>base(p);base[0]=1;for(int i=1;i<p;++i)base[i]=base[i-1]*(W+1);int states=base[p-1]*(W+1);vector<int>off(S),pop(S),omega(S);vector<char>iscl(S);iscl[0]=1;vector<vector<int>>steps(S);for(int x=1;x<S;++x){int i=__builtin_ctz(x),y=x&(x-1);off[x]=off[y]+base[i];pop[x]=pop[y]+1;iscl[x]=iscl[y]&&!(y&~adj[i]);for(int y=x;y;y=(y-1)&x){if(iscl[y]&&pop[y]>omega[x]){omega[x]=pop[y];steps[x].clear();}if(iscl[y]&&pop[y]==omega[x])steps[x].push_back(off[y]);}}
set<uint64_t> masks;int color[8]={};function<void(int,int)> rec=[&](int i,int used){if(i==p){uint64_t mask=0;for(int j=0;j<m;++j)if(color[edges[j].first]==color[edges[j].second])mask|=1ull<<j;masks.insert(mask);return;}for(int c=0;c<min(r,used+1);++c){color[i]=c;rec(i+1,max(used,c+1));}};rec(0,0);vector<uint64_t> mm;for(auto a:masks){bool minimal=true;for(auto b:masks)if(a!=b&&(a&b)==b){minimal=false;break;}if(minimal)mm.push_back(a);}
vector<uint16_t>dp(states);int w[8]={},ew[32];long long local=0;for(int code=1;code<states;++code){int v=code,support=0,n=0;for(int i=0;i<p;++i){w[i]=v%(W+1);v/=W+1;n+=w[i];if(w[i])support|=1<<i;}int best=100000;for(int step:steps[support])best=min(best,(int)dp[code-step]);dp[code]=n-omega[support]+best;if(support!=S-1)continue;int e=0;for(int j=0;j<m;++j){ew[j]=w[edges[j].first]*w[edges[j].second];e+=ew[j];}int C=100000;for(auto mask:mm){int z=0;while(mask){int i=__builtin_ctzll(mask);mask&=mask-1;z+=ew[i];}C=min(C,z);}int slack=n*(n-1)/2-dp[code]-e;++local;++checked;double ratio=slack?double(C)/slack:(C?1e20:0);if(ratio>worst){worst=ratio;cout<<"WORST "<<g6<<" n="<<n<<" r="<<r<<" C="<<C<<" slack="<<slack<<" weights=";for(int i=0;i<p;++i)cout<<w[i]<<",";cout<<" ratio="<<ratio<<"\n"<<flush;}if(C>slack){cout<<"COUNTER "<<g6<<" n="<<n<<" r="<<r<<" C="<<C<<" slack="<<slack<<" weights=";for(int i=0;i<p;++i)cout<<w[i]<<",";cout<<"\n"<<flush;return 0;}}
cout<<"done "<<g6<<" p="<<p<<" r="<<r<<" masks="<<mm.size()<<" checked="<<local<<" cumulative="<<checked<<"\n"<<flush;}
cout<<"FINISHED "<<checked<<" worst="<<worst<<"\n";
}
