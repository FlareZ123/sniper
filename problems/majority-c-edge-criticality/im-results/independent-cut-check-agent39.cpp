// Independent exact majority C-coloring solver: bounded-degree cut subsets.
#include <algorithm>
#include <bit>
#include <cassert>
#include <iostream>
#include <map>
#include <numeric>
#include <utility>
#include <vector>
using namespace std;
using E=pair<int,int>;
struct Graph{int n=0;vector<E> es;int vertex(){return n++;}void edge(int u,int v){assert(u!=v);es.push_back({u,v});}void leaf(int u){edge(u,vertex());}};
struct Solver{
 int n,m,best=0,base=0;vector<int> cap;vector<unsigned> mandatory;vector<E> cand;
 Solver(const Graph&g,int skip=-1,int root=-1,int same=-1):n(g.n),cap(n),mandatory(n){
  assert(n<=31);
  for(int i=0;i<(int)g.es.size();i++)if(i!=skip){auto[u,v]=g.es[i];cap[u]++;cap[v]++;}
  int rootdeg=root<0?0:cap[root];
  for(int&d:cap)d/=2;
  if(root>=0){assert(same==0||same==1);cap[root]=rootdeg-(rootdeg+2)/2+same;}
  for(int i=0;i<(int)g.es.size();i++)if(i!=skip){auto[u,v]=g.es[i];if(cap[u]>0&&cap[v]>0)cand.push_back({u,v});else{mandatory[u]|=1u<<v;mandatory[v]|=1u<<u;}}
  m=cand.size();assert(m<=31);
 }
 int components(unsigned removed){auto adj=mandatory;for(int i=0;i<m;i++)if(!(removed>>i&1)){auto[u,v]=cand[i];adj[u]|=1u<<v;adj[v]|=1u<<u;}unsigned todo=(1u<<n)-1;int comp=0;while(todo){comp++;unsigned reach=todo&-todo,fr=reach;while(fr){int u=countr_zero(fr);fr&=fr-1;unsigned a=adj[u]&todo&~reach;fr|=a;reach|=a;}todo&=~reach;}return comp;}
 void rec(int k,int cuts,unsigned mask){
  int s=accumulate(cap.begin(),cap.end(),0);
  // Removing one additional edge increases component count by at most one.
  if(base+cuts+min(m-k,s/2)<=best)return;
  if(k==m){best=max(best,components(mask));return;}
  auto[u,v]=cand[k];if(cap[u]>0&&cap[v]>0){cap[u]--;cap[v]--;rec(k+1,cuts+1,mask|(1u<<k));cap[u]++;cap[v]++;}rec(k+1,cuts,mask);
 }
 int solve(){if(*min_element(cap.begin(),cap.end())<0)return -1;base=best=components(0);rec(0,0,0);return best;}
};
Graph construction(bool ports,bool bridge=false,bool evenleaf=false){
 Graph g;int h=bridge?2:3;for(int i=0;i<h;i++)g.vertex();g.edge(0,1);if(!bridge){g.edge(1,2);g.edge(2,0);}int H=g.es.size();int L=ports?(bridge?5:9):(bridge?3:7);vector<int> hub;for(int i=0;i<L;i++)hub.push_back(g.vertex());for(int i=0;i<L;i++)g.edge(hub[i],hub[(i+1)%L]);int next=0;
 for(int v=0;v<h;v++){int d=bridge?1:2;int a=d+(evenleaf&&v==0);if(a>d)g.leaf(v);for(int j=0;j<a;j++){int x=hub[next++];if(ports){int p=g.vertex();g.edge(v,p);g.edge(p,x);g.leaf(p);}else{g.edge(v,x);g.leaf(x);g.leaf(x);}}}
 while(next<L)g.leaf(hub[next++]);return g;
}
void check_graph(const Graph&g,int H,int M,int deltaH){assert(Solver(g).solve()==M);map<int,int> ds;for(int i=0;i<(int)g.es.size();i++){int d=Solver(g,i).solve()-M;assert(d==(i<H?deltaH:1));ds[d]++;}cout<<"n="<<g.n<<" m="<<g.es.size()<<" M="<<M;for(auto[d,c]:ds)cout<<" delta "<<d<<": "<<c;cout<<"\n";}
Graph gadget(){Graph g;int x=g.vertex();for(int i=0;i<2;i++){int u=g.vertex(),v=g.vertex(),y=g.vertex(),p=g.vertex(),q=g.vertex();for(int a:{u,v})for(int b:{y,p,q})g.edge(a,b);g.edge(x,y);}return g;}
int main(){check_graph(construction(false),3,4,-1);check_graph(construction(true),3,5,-1);check_graph(construction(true,true),1,3,0);check_graph(construction(true,true,true),1,3,0);Graph g=gadget();assert(Solver(g,-1,0,0).solve()==1);assert(Solver(g,-1,0,1).solve()==2);for(int i=0;i<(int)g.es.size();i++)assert(Solver(g,i,0,1).solve()==3);cout<<"gadget n="<<g.n<<" m="<<g.es.size()<<" A=1 B=2 all B_f=3\n";}
