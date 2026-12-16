#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
constexpr int M=39, OFFSET=2*M, LEN=4*M+1;
struct DSU{
 array<int,LEN> p; DSU(){iota(p.begin(),p.end(),0);}
 int root(int i){while(i!=p[i])i=p[i]=p[p[i]];return i;}
 void join(int a,int b){a=root(a);b=root(b);if(a!=b)p[a]=b;}
};
struct V{int d,r,s,b;vector<pair<int,int>> eq;};
vector<V> vs; vector<vector<unsigned char>> edge; vector<int> sol,cur; long long nodes=0;
bool sf(DSU& d,int lo,int hi){
 for(int i=lo;i<hi;i++)for(int l=1;i+2*l<=hi;l++){
  bool same=true;for(int a=i;a<i+l;a++)if(d.root(a)!=d.root(a+l)){same=false;break;}if(same)return false;
 }return true;
}
bool minimal(DSU& d,const V& v,int lo,int hi){
 auto val=[&](int i){return d.root(i==v.b?OFFSET:i-(i>v.b));};
 for(int l=1;l<=v.d;l++)for(int i=max(lo,v.b-2*l+1);i<=min(v.b,hi+1-2*l);i++){
  if(l==v.d&&!(i>v.s&&v.b<i+l))continue;
  bool same=true;for(int a=i;a<i+l;a++)if(val(a)!=val(a+l)){same=false;break;}if(same)return false;
 }return true;
}
bool compatible(const V&a,const V&b){
 if(abs(a.d-b.d)<=1)return false;
 DSU d;for(auto [x,y]:a.eq)d.join(x,y);for(auto [x,y]:b.eq)d.join(x,y);
 int lo=min(a.s,b.s),hi=max(a.s+2*a.d-1,b.s+2*b.d-1);
 return sf(d,lo,hi)&&minimal(d,a,lo,hi)&&minimal(d,b,lo,hi);
}
// Greedy coloring bounds clique size, branch on reverse color order.
void expand(vector<int> p){
 nodes++;vector<int> order,colors;int nc=0;
 while(!p.empty()){
  nc++;vector<int> q,r;
  for(int v:p){bool ok=true;for(int u:q)if(edge[u][v]){ok=false;break;}
   if(ok){q.push_back(v);order.push_back(v);colors.push_back(nc);}else r.push_back(v);}
  p=move(r);
 }
 for(int i=(int)order.size()-1;i>=0;i--){
  if(cur.size()+colors[i]<=sol.size())return;
  int v=order[i];cur.push_back(v);vector<int> next;
  for(int j=0;j<i;j++)if(edge[v][order[j]])next.push_back(order[j]);
  if(next.empty()){if(cur.size()>sol.size())sol=cur;}else expand(move(next));
  cur.pop_back();
 }
}
int main(){
 for(int d=2;d<=M;d++)for(int r=0;r<=d-2;r++){
  int b=OFFSET-d+1,s=b-r;V v{d,r,s,b,{}};
  for(int i=s;i<s+d;i++){int j=i+d;if(i==b||j==b)continue;v.eq.emplace_back(i-(i>b),j-(j>b));}
  assert(b+d-1==OFFSET);vs.push_back(move(v));
 }
 int n=vs.size();edge.assign(n,vector<unsigned char>(n));long long ec=0;
 for(int i=0;i<n;i++)for(int j=0;j<i;j++){edge[i][j]=edge[j][i]=compatible(vs[i],vs[j]);ec+=edge[i][j];}
 cout<<"vertices "<<n<<" edges "<<ec<<endl;
 vector<int> p(n);iota(p.begin(),p.end(),0);
 sort(p.begin(),p.end(),[&](int a,int b){return accumulate(edge[a].begin(),edge[a].end(),0)>accumulate(edge[b].begin(),edge[b].end(),0);});
 expand(move(p));assert(n==741&&ec==56169&&sol.size()==6);
 cout<<"maximum "<<sol.size()<<" nodes "<<nodes<<endl;
 for(int x:sol){auto v=vs[x];cout<<"d="<<v.d<<" r="<<v.r<<" s="<<v.s-OFFSET<<" b="<<v.b-OFFSET<<endl;}
}
