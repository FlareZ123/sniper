// Exact closure min-cut oracle, int64 capacities, checked flow and cut.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <fstream>
#include <iostream>
#include <limits>
#include <vector>
using namespace std;using I=int64_t;using W=__int128_t;
struct Edge{int v,next;I cap,orig;};
struct Flow{
 int n,s,t;vector<Edge>a;vector<int>head,level,it,q;
 Flow(int n_,int s_,int t_,size_t reserve):n(n_),s(s_),t(t_),head(n,-1),level(n),q(n){a.reserve(reserve);}
 void add(int u,int v,I c){assert(c>=0);int k=a.size();a.push_back({v,head[u],c,c});head[u]=k;a.push_back({u,head[v],0,0});head[v]=k+1;}
 bool bfs(){fill(level.begin(),level.end(),-1);int l=0,h=1;q[0]=s;level[s]=0;while(l<h){int u=q[l++];for(int k=head[u];k>=0;k=a[k].next){int v=a[k].v;if(a[k].cap&&level[v]<0){level[v]=level[u]+1;q[h++]=v;}}}return level[t]>=0;}
 I dfs(int u,I lim){if(u==t)return lim;I z=0;for(int &k=it[u];k>=0&&z<lim;k=a[k].next){auto&e=a[k];if(e.cap&&level[e.v]==level[u]+1){I d=dfs(e.v,min(lim-z,e.cap));e.cap-=d;a[k^1].cap+=d;z+=d;}}if(!z)level[u]=-1;return z;}
 I run(I B){I f=0;while(f<B&&bfs()){it=head;I d;while(f<B&&(d=dfs(s,B-f)))f+=d;}assert(!bfs());return f;}
};
int main(int argc,char**argv){assert(argc==2);ifstream in(argv[1],ios::binary);assert(in);int V;I N;in.read((char*)&V,4);in.read((char*)&N,8);assert(V>0&&N>=0&&N<100000000);vector<pair<int,int>>arcs(N);static_assert(sizeof(pair<int,int>)==8);in.read((char*)arcs.data(),8*N);assert(in&&in.peek()==EOF);for(auto [u,v]:arcs)assert(0<=u&&u<V&&0<=v&&v<V&&u!=v);
 vector<I>b(V);while(cin.read((char*)b.data(),8LL*V)){
  W B0=0,P0=0;for(I z:b){if(z<0)B0-=W(z);else P0+=z;}assert(B0< (W(1)<<60)&&P0<(W(1)<<60));I B=B0,inf=B+1;
  int S=V,T=V+1;Flow f(V+2,S,T,2*(N+V));for(auto [u,v]:arcs)f.add(u,v,inf);for(int i=0;i<V;i++){if(b[i]<0)f.add(S,i,-b[i]);else if(b[i]>0)f.add(i,T,b[i]);}
  I value=f.run(B);vector<unsigned char>cut(V);W sum=0;for(int i=0;i<V;i++)if(f.level[i]>=0){cut[i]=1;sum+=b[i];}
  for(auto [u,v]:arcs)assert(!cut[u]||cut[v]);assert(sum==W(value)-B);
  vector<W>bal(V+2);W cc=0;for(size_t k=0;k<f.a.size();k+=2){auto x=f.a[k],y=f.a[k^1];assert(x.cap>=0&&y.cap>=0&&x.cap+y.cap==x.orig&&y.orig==0);bal[y.v]-=y.cap;bal[x.v]+=y.cap;if(f.level[y.v]>=0&&f.level[x.v]<0)cc+=x.orig;}
  assert(cc==value);for(int i=0;i<V+2;i++)assert(bal[i]==(i==S?-W(value):i==T?W(value):0));
  I out[3]={B-value,value,B};cout.write((char*)out,24);cout.write((char*)cut.data(),V);cout.flush();
 }
 assert(cin.eof());return 0;
}
