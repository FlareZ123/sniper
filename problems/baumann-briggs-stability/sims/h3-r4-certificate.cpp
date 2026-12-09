#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
using namespace std;
using A4=array<int,4>;using A6=array<int,6>;
struct Row{A4 d{};A6 m{};int deg=0,score=0;};
long long roots=0,nodes=0,leaves=0,prune=0,fail=0;int worst=-100000;
struct Solver{
 int b,s,p,N,ee,T,kind,dist,cmax,Pbase,Pcap,npair;string g6;A4 w{};vector<int>adj;vector<pair<int,int>>edges,pairs;vector<array<int,3>>tri;vector<Row>rows;vector<int>sel;int bestscore;vector<pair<int,int>>merges;
 Solver(vector<int>a,string g,int S,A4 W,int K,int D):b(a.size()),s(S),p(accumulate(W.begin(),W.end(),0)),N(p+b),kind(K),dist(D),w(W),adj(move(a)),g6(g),sel(b,-1){ee=0;for(int x=0;x<b;++x)for(int y=x+1;y<b;++y)if(adj[x]>>y&1){edges.push_back({x,y});ee++;}for(int x=0;x<b;++x)for(int y=x+1;y<b;++y)for(int z=y+1;z<b;++z)if((adj[x]>>y&1)&&(adj[x]>>z&1)&&(adj[y]>>z&1))tri.push_back({x,y,z});T=N*N/3;Pbase=0;int m=100000;for(int i=0;i<s;++i)for(int j=i+1;j<s;++j){bool allowed=kind==0||(kind==1&&(i==dist||j==dist))||(kind==2&&i!=dist&&j!=dist);if(allowed){pairs.push_back({i,j});Pbase+=w[i]*w[j];}else{merges.push_back({i,j});m=min(m,min(w[i],w[j]));}}npair=pairs.size();Pcap=kind==2?min(Pbase,(p-w[dist])*(p-w[dist])/4):Pbase;cmax=s<4?ee:m+ee;if(s==2)cmax=min(cmax,2);if(s<2)cmax=0;
  A4 d{};function<void(int)>rec=[&](int i){if(i==s){Row z;z.d=d;z.deg=accumulate(d.begin(),d.end(),0);int nonzero=0;for(int j=0;j<s;++j)nonzero+=d[j]>0;int sum=0;if(nonzero>=3)for(int k=0;k<npair;++k){auto [u,v]=pairs[k];z.m[k]=d[u]*d[v];sum+=z.m[k];}z.score=b*z.deg-sum;rows.push_back(z);return;}for(d[i]=0;d[i]<=w[i];++d[i])rec(i+1);d[i]=0;};rec(0);sort(rows.begin(),rows.end(),[](auto&a,auto&b){return a.score>b.score;});bestscore=rows.front().score;
 }
 bool compatible(int depth,const Row&z){for(int j=0;j<depth;++j)if(adj[depth]>>j&1){int overlap=0;for(int i=0;i<s;++i)overlap+=z.d[i]+rows[sel[j]].d[i]>w[i];if(overlap>1)return false;}for(auto [x,y,t]:tri)if(t==depth){for(int i=0;i<s;++i)if(z.d[i]+rows[sel[x]].d[i]+rows[sel[y]].d[i]>2*w[i])return false;}return true;}
 int colorcost(int k,int a=-1,int dst=-1){ // move all private label a into dst, if specified. a becomes unused; if k=3 and a>=0, omit a from palette.
  int best=100000;vector<int>c(b);function<void(int,int)>rec=[&](int i,int cost){if(cost>=best)return;if(i==b){best=cost;return;}auto d=rows[sel[i]].d;if(a>=0){d[dst]+=d[a];d[a]=0;}for(int x=0;x<4;++x){if(k==3&&x==(a>=0?a:3))continue;int z=d[x];for(int j=0;j<i;++j)if(c[j]==x&&(adj[i]>>j&1))z++;c[i]=x;rec(i+1,cost+z);}};rec(0,0);return best;
 }
 int boundcost(){int best=colorcost(4);if(s<=3)best=min(best,6-b+colorcost(3));else for(auto [a,dst]:merges){best=min(best,w[a]+colorcost(4,a,dst));best=min(best,w[dst]+colorcost(4,dst,a));best=min(best,6-b+colorcost(3,a,dst));}return best;}
 void print(int d,int cost){cout<<"FAIL "<<g6<<" b="<<b<<" s="<<s<<" kind="<<kind<<" dist="<<dist<<" w=";for(int i=0;i<s;++i)cout<<w[i]<<",";cout<<" delta="<<d<<" c="<<cost<<" rows=";for(int i=0;i<b;++i){for(int j=0;j<s;++j)cout<<rows[sel[i]].d[j]<<",";cout<<";";}cout<<"\n"<<flush;}
 bool dfs(int depth,int sum,int score,A6 missing){++nodes;int k=b-depth;int M=accumulate(missing.begin(),missing.end(),0);int eupper=min(Pcap,Pbase-M)+sum+k*p+ee;
  if(eupper+cmax<=T||b*(Pbase+ee+cmax-T)+score+k*bestscore<=0){++prune;return true;}
  if(depth==b){++leaves;int cost=boundcost();if(eupper+cost>T){++fail;print(T-eupper,cost);return false;}return true;}
  // bound remaining rows by allowed edges to previously assigned rows and shared missing-pair cost.
  vector<int>candidates;int total=0; // max over future rows of k*degree - additional missing
  for(int j=depth;j<b;++j){int mx=-100000;for(int t=0;t<(int)rows.size();++t){auto &z=rows[t];bool ok=true;for(int l=0;l<depth&&ok;++l)if(adj[j]>>l&1){int overlap=0;for(int i=0;i<s;++i)overlap+=z.d[i]+rows[sel[l]].d[i]>w[i];if(overlap>1)ok=false;}if(!ok)continue;for(auto [x,y,v]:tri)if(v==j&&y<depth){for(int i=0;i<s;++i)if(z.d[i]+rows[sel[x]].d[i]+rows[sel[y]].d[i]>2*w[i])ok=false;}if(!ok)continue;int extra=0;for(int i=0;i<npair;++i)extra+=max(0,z.m[i]-missing[i]);mx=max(mx,k*z.deg-extra);if(j==depth)candidates.push_back(t);}if(mx<0)mx=0;total+=mx;}
  if(k*(Pbase-M+sum+ee+cmax-T)+total<=0){++prune;return true;}
  // each row score can also rule out all later sorted rows
  for(int t:candidates){auto &z=rows[t];if(b*(Pbase+ee+cmax-T)+score+z.score+(k-1)*bestscore<=0)break;if(depth&&adj[depth]==adj[depth-1]&&sel[depth-1]>t)continue;A6 next=missing;for(int i=0;i<npair;++i)next[i]=max(next[i],z.m[i]);sel[depth]=t;if(!dfs(depth+1,sum+z.deg,score+z.score,next))return false;}
  return true;
 }
 bool run(){++roots;if(cmax==0)return true;if(Pcap+b*p+ee+cmax<=T)return true;return dfs(0,0,0,{});}
};
vector<int> readG6(string g){int n=g[0]-63;vector<int>a(n);int k=0;for(int j=1;j<n;++j)for(int i=0;i<j;++i,++k)if((g[1+k/6]-63)>>(5-k%6)&1){a[i]|=1<<j;a[j]|=1<<i;} // reorder high degree first to prune
 vector<int>ord(n),inv(n),res(n);iota(ord.begin(),ord.end(),0);sort(ord.begin(),ord.end(),[&](int i,int j){return __builtin_popcount(a[i])>__builtin_popcount(a[j]);});for(int i=0;i<n;++i)inv[ord[i]]=i;for(int i=0;i<n;++i)for(int j=0;j<n;++j)if(a[ord[i]]>>j&1)res[i]|=1<<inv[j];return res;
}
int main(int argc,char**argv){string g;int S=argc>1?stoi(argv[1]):3;int maxfail=argc>2?stoi(argv[2]):1;while(cin>>g){auto a=readG6(g);int b=a.size(),e=0;for(int x:a)e+=__builtin_popcount(x);e/=2;long long start=nodes,stroot=roots;int maxp=S==4?27:(S==3?max(0,3*e+2-b):8-b);if(S==3&&e==0)continue;maxp=max(maxp,6-b);A4 w{};bool stop=false;function<void(int,int,int)>rec=[&](int i,int left,int minw){if(stop)return;if(i==S){if(left)return;int p=accumulate(w.begin(),w.end(),0);if(p+b<=4)return;if(S<4){Solver sol(a,g,S,w,0,0);if(!sol.run()&&fail>=maxfail)stop=true;}else{for(int j=0;j<S;++j)if(j==0||w[j]!=w[j-1])for(int kind=1;kind<=2;++kind){Solver sol(a,g,S,w,kind,j);if(!sol.run()&&fail>=maxfail){stop=true;return;}}}return;}for(w[i]=minw;w[i]*(S-i)<=left;++w[i])rec(i+1,left-w[i],w[i]);w[i]=0;};
 for(int p=S;p<=maxp&&!stop;++p)rec(0,p,1);cout<<"DONE "<<g<<" s="<<S<<" b="<<b<<" e="<<e<<" roots="<<roots-stroot<<" nodes="<<nodes-start<<" cumulative="<<nodes<<" fail="<<fail<<" leaves="<<leaves<<"\n"<<flush;if(stop)return 0;}
 cout<<"FINISHED roots="<<roots<<" nodes="<<nodes<<" leaves="<<leaves<<" fails="<<fail<<"\n";
}
