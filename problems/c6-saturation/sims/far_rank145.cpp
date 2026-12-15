#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using Graph=vector<vector<int>>;
void edge(Graph&g,int u,int v){assert(u!=v);assert(find(g[u].begin(),g[u].end(),v)==g[u].end());g[u].push_back(v);g[v].push_back(u);}
void chain(Graph&g,int u,int v,int L){for(int i=1;i<L;i++){int w=g.size();g.emplace_back();edge(g,u,w);u=w;}edge(g,u,v);}
// All simple path lengths at most five, not walks.
void paths(const Graph&g,int u,int len,vector<char>&seen,vector<uint8_t>&mask){mask[u]|=1u<<len;if(len==5)return;for(int v:g[u])if(!seen[v]){seen[v]=1;paths(g,v,len+1,seen,mask);seen[v]=0;}}
bool odd_length(int l){return l==1||l==5;}
vector<vector<char>> profile(const Graph&g){int n=g.size(),N=5*n;vector<vector<char>> adj(N,vector<char>(N));for(int u=0;u<n;u++){
 vector<char> seen(n); vector<uint8_t> mask(n);seen[u]=1;paths(g,u,0,seen,mask);
 for(int v=u;v<n;v++)for(int h=0;h<5;h++)for(int k=0;k<5;k++){
  int x=5*u+h,y=5*v+k;if(x==y)continue;
  bool ok=false;if(u==v){for(int l:{1,5}) if(abs(h-k)<=l&&l<=h+k&&(h+k-l)%2==0)ok=true;}
  else for(int l=1;l<=5;l++)if((mask[v]&(1u<<l))&&odd_length(l+h+k))ok=true;
  adj[x][y]=adj[y][x]=ok;
 }
}return adj;}
// Exact clique decision, with increasing candidate order; no heuristic deletion.
bool clique(const vector<vector<char>>&adj,const vector<int>&cand,int need,vector<int>&out){if(need==0)return true;if((int)cand.size()<need)return false;for(int i=0;i+need<=(int)cand.size();i++){int v=cand[i];vector<int> next;for(int j=i+1;j<(int)cand.size();j++)if(adj[v][cand[j]])next.push_back(cand[j]);out.push_back(v);if(clique(adj,next,need-1,out))return true;out.pop_back();}return false;}
struct Stats{int count=0,best=2;array<int,3> shape{};vector<int>witness;};
void inspect(const Graph&g,Stats&s,array<int,3>lens){s.count++;auto a=profile(g);vector<int> cand(a.size());iota(cand.begin(),cand.end(),0);vector<int> w;while(clique(a,cand,s.best+1,w)){s.best++;s.shape=lens;s.witness=w;w.clear();}}
void report(const char*label,const Stats&s){cout<<label<<": cores="<<s.count<<" maximum="<<s.best<<" example="<<s.shape[0]<<","<<s.shape[1]<<","<<s.shape[2]<<" profiles=";for(int v:s.witness)cout<<v/5<<":"<<v%5<<",";cout<<"\n";}
int main(){Stats uni,fig,theta,dumb;for(int p=3;p<=15;p+=2){Graph g(1);chain(g,0,0,p);inspect(g,uni,{p,0,0});}report("unicyclic",uni);assert(uni.count==7&&uni.best==4);
 const int cap=16;
 for(int p=3;p<=cap;p++)if(p!=6)for(int q=p;q<=cap;q++)if(q!=6&&(p%2||q%2)){
 Graph g(1);chain(g,0,0,p);chain(g,0,0,q);inspect(g,fig,{p,q,0});
 for(int l=1;l<=cap;l++){Graph h(2);chain(h,0,0,p);chain(h,1,1,q);chain(h,0,1,l);inspect(h,dumb,{p,q,l});}}
 report("figure-eight",fig);report("dumbbell",dumb);
 assert(fig.count==70&&fig.best==6&&dumb.count==1120&&dumb.best==6);
 for(int p=1;p<=cap;p++)for(int q=max(p,2);q<=cap;q++)for(int r=q;r<=cap;r++){
 if(p+q==6||p+r==6||q+r==6)continue;
 if(p%2==q%2&&q%2==r%2)continue;
 Graph g(2);chain(g,0,1,p);chain(g,0,1,q);chain(g,0,1,r);inspect(g,theta,{p,q,r});}
 report("theta",theta);
 assert(theta.count==544&&theta.best==7);
}
