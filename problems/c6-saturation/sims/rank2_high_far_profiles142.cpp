#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
#include <map>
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
// Enumerate every labeled profile clique, not only a maximal example.
void cliques(const vector<vector<char>>&a,const vector<int>&cand,int need,vector<int>&out,vector<vector<int>>& all){
 if(need==0){all.push_back(out);return;}
 for(int i=0;i+need<=(int)cand.size();i++){int v=cand[i];vector<int> next;
 for(int j=i+1;j<(int)cand.size();j++)if(a[v][cand[j]])next.push_back(cand[j]);
 out.push_back(v);cliques(a,next,need-1,out,all);out.pop_back();}
}
int main(int argc,char**argv){
 assert(argc==2);int f=atoi(argv[1]);assert(f>=5&&f<=7);
 const int cap=16; map<string,long long> totals,types;long long count=0;
 auto inspect=[&](string t,const Graph&g,array<int,3> lens){
  auto a=profile(g);vector<int>cand(a.size());iota(cand.begin(),cand.end(),0);
  vector<int>w;vector<vector<int>>all;cliques(a,cand,f,w,all);
  if(all.empty())return;
  assert(*max_element(lens.begin(),lens.end())<cap);
  totals[t]+=all.size();types[t]++;count+=all.size();
  for(auto &p:all){cout<<t<<" "<<lens[0]<<" "<<lens[1]<<" "<<lens[2];for(int v:p)cout<<" "<<v/5<<":"<<v%5;cout<<"\n";}
 };
 for(int p=3;p<=cap;p++)if(p!=6)for(int q=p;q<=cap;q++)if(q!=6&&(p%2||q%2)){
  Graph g(1);chain(g,0,0,p);chain(g,0,0,q);inspect("fig",g,{p,q,0});
  for(int l=1;l<=cap;l++){Graph h(2);chain(h,0,0,p);chain(h,1,1,q);chain(h,0,1,l);inspect("dumb",h,{p,q,l});}}
 for(int p=1;p<=cap;p++)for(int q=max(p,2);q<=cap;q++)for(int s=q;s<=cap;s++){
  if(p+q==6||p+s==6||q+s==6)continue;
  if(p%2==q%2&&q%2==s%2)continue;
  Graph g(2);chain(g,0,1,p);chain(g,0,1,q);chain(g,0,1,s);inspect("theta",g,{p,q,s});}
 for(auto&[k,v]:totals)cerr<<k<<" "<<types[k]<<" "<<v<<"\n";
 assert(count==(f==5?939:f==6?70:1));
 if(f==5)assert(totals["fig"]==312&&totals["dumb"]==235&&totals["theta"]==392);
 if(f==6)assert(totals["fig"]==19&&totals["dumb"]==17&&totals["theta"]==34);
 if(f==7)assert(totals["theta"]==1);
}
