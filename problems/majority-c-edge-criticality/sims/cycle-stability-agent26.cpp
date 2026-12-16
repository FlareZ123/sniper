// Exhaustive interval-certificate regression for C_n^k after a few deletions.
// C++17, no external dependencies. Optional args k, remainder, max n, max deletions.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using E=pair<int,int>;
struct Check {
 int k,h,r,n,t; vector<E> edges; vector<int> deg; vector<vector<char>> deleted;
 vector<vector<char>> valid; uint64_t count=0;
 Check(int k_,int r_,int n_):k(k_),h(k_+1),r(r_),n(n_),t(n/(k+1)),deg(n,2*k),deleted(n,vector<char>(n)),valid(n,vector<char>(r+1)){
  assert(n>=2*k+1 && n%h==r); for(int u=0;u<n;u++)for(int v=u+1;v<n;v++)if(dist(u,v)<=k)edges.emplace_back(u,v);
  assert((int)edges.size()==n*k);
 }
 int dist(int u,int v)const{int d=abs(u-v);return min(d,n-d);}
 bool interval(int a,int s) const {int L=h+s; if(L>n)return false;for(int x=0;x<L;x++){int u=(a+x)%n,c=0; for(int y=0;y<L;y++){int v=(a+y)%n;if(u!=v&&dist(u,v)<=k&&!deleted[u][v])++c;} if(2*c<deg[u])return false;}return true;}
 bool feasible(){
  for(int a=0;a<n;a++)for(int s=0;s<=r;s++)valid[a][s]=interval(a,s);
  vector<char> cur(r+1),nxt(r+1);
  for(int a=0;a<n;a++){
   fill(cur.begin(),cur.end(),0);cur[0]=1;
   for(int j=0;j<t;j++){
    fill(nxt.begin(),nxt.end(),0);
    for(int e=0;e<=r;e++)if(cur[e])for(int s=0;s+e<=r;s++)if(valid[(a+j*h+e)%n][s])nxt[e+s]=1;
    cur.swap(nxt);
   }
   if(cur[r])return true;
  }return false;
 }
 void put(int i,int s){auto[u,v]=edges[i];deleted[u][v]=deleted[v][u]=(s==1);deg[u]-=s;deg[v]-=s;}
 bool visit(vector<int>& chosen,int next,int left,bool touches0){
  if(left==0){if(!touches0)return true;++count;if(feasible())return true;cerr<<"FAIL k="<<k<<" r="<<r<<" n="<<n<<" D=";for(int i:chosen){auto[u,v]=edges[i];cerr<<" ("<<u<<","<<v<<")";}cerr<<'\n';return false;}
  for(int i=next;i+left<=(int)edges.size();i++){
   auto[u,v]=edges[i];if(!touches0&&u!=0)break;
   chosen.push_back(i);put(i,1);bool ok=visit(chosen,i+1,left-1,touches0||u==0);put(i,-1);chosen.pop_back();if(!ok)return false;
  }
  return true;
 }
};
int main(int argc,char**argv){int k=argc>1?atoi(argv[1]):2,r=argc>2?atoi(argv[2]):2,D=argc>4?atoi(argv[4]):r+1;int h=k+1,cap=argc>3?atoi(argv[3]):2*D*(2*h+r);uint64_t total=0;for(int n=2*k+1;n<=cap;n++)if(n%h==r){Check c(k,r,n); vector<int> chosen;assert(c.feasible());for(int d=1;d<=D;d++)if(!c.visit(chosen,0,d,false))return 1;total+=c.count;cout<<"n="<<n<<" instances="<<c.count<<endl;}cout<<"TOTAL "<<total<<endl;}
