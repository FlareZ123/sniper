#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <queue>
#include <string>
#include <vector>
using namespace std;
using I=__int128_t;
I choose(int n,int k){if(k<0||n<k||n<0)return 0; k=min(k,n-k); I x=1;for(int j=1;j<=k;j++) x=x*(n-j+1)/j;return x;}
string show(I x){if(x==0)return "0";bool neg=x<0;if(neg)x=-x;string s;while(x){s.push_back('0'+int(x%10));x/=10;}if(neg)s+='-';reverse(s.begin(),s.end());return s;}
struct Edge{int to,rev;I rem,cap;};
struct Flow{
 vector<vector<Edge>> g;vector<int> lev,it;int s,t;
 Flow(int n):g(n+2),lev(n+2),it(n+2),s(n),t(n+1){}
 void add(int u,int v,I c){g[u].push_back({v,(int)g[v].size(),c,c});g[v].push_back({u,(int)g[u].size()-1,0,0});}
 bool bfs(){fill(lev.begin(),lev.end(),-1);vector<int> q{s};lev[s]=0;for(size_t i=0;i<q.size();i++){int u=q[i];for(auto &e:g[u])if(e.rem>0&&lev[e.to]<0){lev[e.to]=lev[u]+1;q.push_back(e.to);}}return lev[t]>=0;}
 I dfs(int u,I lim){if(u==t)return lim;for(int &j=it[u];j<(int)g[u].size();j++){auto &e=g[u][j];if(e.rem>0&&lev[e.to]==lev[u]+1){I d=dfs(e.to,min(lim,e.rem));if(d){e.rem-=d;g[e.to][e.rev].rem+=d;return d;}}}return 0;}
 I maxflow(I limit){I f=0;while(f<limit&&bfs()){fill(it.begin(),it.end(),0);I d;while(f<limit&&(d=dfs(s,limit-f)))f+=d;}return f;}
 void check(I f)const{vector<I> balance(g.size());for(int u=0;u<(int)g.size();u++)for(auto &e:g[u])if(e.cap>0){assert(e.rem>=0&&e.rem<=e.cap);I x=e.cap-e.rem;assert(g[e.to][e.rev].rem==x);balance[u]-=x;balance[e.to]+=x;}for(int u=0;u<(int)g.size();u++)assert(balance[u]==(u==s?-f:u==t?f:0));}
};
struct Solver{
 int m,t,D,full,V;vector<int> masks,index,comp;vector<vector<int>> down,up;vector<vector<pair<int,int>>> boxes;vector<I> w;long long calls,leaves;int maxdepth;I beta;bool trace=false;
 Solver(int mm,int tt):m(mm),t(tt),D(2*m),full((1<<D)-1),index(1<<D,-1),boxes(m*m),beta(choose(2*m,m)/2){
  for(int s=0;s<=full;s++)if(__builtin_popcount((unsigned)s)==m){int p=0;bool valid=false;for(int j=0;j<D;j++){p+=(s>>j&1)?1:-1;valid|=p>0;}if(valid){index[s]=masks.size();masks.push_back(s);}}
  V=masks.size();down.resize(V);up.resize(V);comp.resize(V);w.resize(V);
  for(int i=0;i<V;i++){int s=masks[i];comp[i]=index[full^s];int rank=0;for(int j=0;j<D;j++)if(s>>j&1){if(j>0&&!(s>>(j-1)&1)){int v=index[s^(1<<j)^(1<<(j-1))];assert(v>=0);down[i].push_back(v);up[v].push_back(i);int row=m-1-rank,col=j-rank-1;assert(row>=0&&row<m&&col>=0&&col<m);boxes[row*m+col].push_back({v,i});}rank++;}}
 }
 void weight(int r,int h){I a=choose(h+2*m-1,m-1-r);for(int i=0;i<V;i++){int s=masks[i],z=0;while(s>>(D-1-z)&1)z++;int b=__builtin_ctz((unsigned)s);w[i]=beta*choose(b+t-1,t-1)*choose(h+z,z-r)-a;}}
 vector<char> forbid(const vector<char>& a,int root){vector<char> b=a;vector<int> q{root};assert(b[root]);b[root]=0;for(size_t j=0;j<q.size();j++)for(int x:up[q[j]])if(b[x]){b[x]=0;q.push_back(x);}return b;}
 bool go(const vector<char>& allowed,int depth){calls++;maxdepth=max(maxdepth,depth);I pos=0;for(int i=0;i<V;i++)if(allowed[i]&&w[i]>0)pos+=w[i];if(!pos){leaves++;return true;}
  vector<char> selected(V);I value;
  {Flow g(V);for(int i=0;i<V;i++)if(allowed[i]){if(w[i]>0)g.add(g.s,i,w[i]);else if(w[i]<0)g.add(i,g.t,-w[i]);for(int j:down[i]){assert(allowed[j]);g.add(i,j,pos+1);}}
   I f=g.maxflow(pos);g.check(f);value=pos-f;if(value==0){leaves++;return true;}assert(!g.bfs());I sum=0;for(int i=0;i<V;i++)if(g.lev[i]>=0){assert(allowed[i]);selected[i]=1;sum+=w[i];}assert(sum==value);for(int i=0;i<V;i++)if(selected[i])for(int j:down[i])assert(selected[j]);}
  vector<I> z(V);vector<int> count(V);for(int i=0;i<V;i++)if(selected[i]){z[i]=w[i];count[i]=1;}
  // Zeta transform over ideals of the m x m box poset; heuristic only.
  for(int box=m*m-1;box>=0;box--)for(auto [lo,hi]:boxes[box]){z[lo]+=z[hi];count[lo]+=count[hi];}
  int a=-1,b=-1;I bestlo=0,besthi=0;int bestcount=0;
  for(int i=0;i<V;i++)if(selected[i]&&comp[i]>i&&selected[comp[i]]){int j=comp[i];I lo=min(z[i],z[j]),hi=max(z[i],z[j]);int c=min(count[i],count[j]);if(a<0||lo>bestlo||(lo==bestlo&&(hi>besthi||(hi==besthi&&c>bestcount)))){a=i;b=j;bestlo=lo;besthi=hi;bestcount=c;}}
  if(a<0){cout<<"COUNTEREXAMPLE value="<<show(value)<<" masks=";for(int i=0;i<V;i++)if(selected[i])cout<<masks[i]<<",";cout<<endl;return false;}
  if(trace)cout<<"branch depth="<<depth<<" value="<<show(value)<<" masks="<<masks[a]<<","<<masks[b]<<endl;
  if(count[a]<count[b])swap(a,b);return go(forbid(allowed,a),depth+1)&&go(forbid(allowed,b),depth+1);
 }
 bool solve(int r,int h){weight(r,h);calls=leaves=maxdepth=0;bool ok=go(vector<char>(V,1),0);cout<<"m="<<m<<" t="<<t<<" h="<<h<<" coeff="<<r<<" V="<<V<<" calls="<<calls<<" leaves="<<leaves<<" depth="<<maxdepth<<" result="<<(ok?"CERTIFIED":"FAIL")<<endl;return ok;}
};
int main(int argc,char**argv){if(argc<3||argc>4){cerr<<"usage: weighted_exact m t [coefficient]\n";return 2;}int m=stoi(argv[1]),t=stoi(argv[2]);if(m<2||m>11||t<2||t>20){cerr<<"supported: 2<=m<=11, 2<=t<=20 (128-bit arithmetic)\n";return 2;}Solver s(m,t);int h=(t-1)*(m-1);if(argc==4){int r=stoi(argv[3]);if(r<0||r>=m)return 2;return !s.solve(r,h);}for(int r=0;r<m;r++)if(!s.solve(r,h))return 1;return 0;}
