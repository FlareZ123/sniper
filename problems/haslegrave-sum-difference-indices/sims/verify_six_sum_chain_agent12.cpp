// Exact symbolic certificate for the 16-vertex six-sum chain, assertions required.
#include <bits/stdc++.h>
using namespace std;
using ll=long long; using I=__int128_t;
const int D=7; using V=array<ll,D>;
V add(V a,const V&b,int s=1){for(int i=0;i<D;i++)a[i]+=s*b[i];return a;}
int piv(const V&a){for(int i=0;i<D;i++)if(a[i])return i;return D;}
I gg(I a,I b){if(a<0)a=-a;if(b<0)b=-b;while(b){I c=a%b;a=b;b=c;}return a;}
V elim(const V&a,const V&b,int j){
 array<I,D> c{};I g=0;
 for(int k=0;k<D;k++){
  assert(abs(a[k])<=1000000000&&abs(b[k])<=1000000000&&abs(a[j])<=1000000000&&abs(b[j])<=1000000000);
  c[k]=(I)a[k]*b[j]-(I)b[k]*a[j];g=gg(g,c[k]);
 }
 if(!g)return {};
 V z{};for(int k=0;k<D;k++){I x=c[k]/g;assert(x>=-1000000000&&x<=1000000000);z[k]=x;}return z;
}
struct R{
 array<V,D> b{};
 V red(V a)const{for(int j=0;j<D;j++)if(a[j]&&b[j][j])a=elim(a,b[j],j);return a;}
 bool has(V a)const{return piv(red(a))==D;}
 bool insert(V a){a=red(a);int j=piv(a);if(j==D)return false;ll g=0;for(ll x:a)g=std::gcd(g,abs(x));if(a[j]<0)g=-g;for(ll&x:a)x/=g;b[j]=a;return true;}
 int rank()const{int r=0;for(int j=0;j<D;j++)r+=b[j][j]!=0;return r;}
};
struct Solver{
 static constexpr int n=16,t=8;
 vector<int> side;vector<vector<int>> E;vector<vector<bool>> adj;vector<V> f;vector<int> ord;vector<bool> assigned;array<V,D+1>C{};
 ll states=0;int maxrank=0;
 Solver():side(n),E(n),adj(n,vector<bool>(n)),f(n),assigned(n){
  for(int i=7;i<n;i++)side[i]=1;
  for(int i=1;i<t;i++)C[i][i-1]=1;
  for(int i=0;i<7;i++)for(int j=0;j<9;j++)
   if((i<=3&&j<3)||(i>=3&&j>=3&&j<6)||(i==6&&j>=6)){
    E[i].push_back(j+7);E[j+7].push_back(i);adj[i][j+7]=adj[j+7][i]=true;
   }
 }
 bool valid(const R&r){
  for(int i=0;i<t;i++)for(int j=i+1;j<t;j++)if(r.has(add(C[i],C[j],-1)))return false;
  for(int i=0;i<(int)ord.size();i++)for(int j=i+1;j<(int)ord.size();j++){
   int u=ord[i],v=ord[j];
   if(side[u]==side[v]){if(r.has(add(f[u],f[v],-1)))return false;}
   else if(!adj[u][v]){V a=side[u]==0?add(f[u],f[v],-1):add(f[v],f[u],-1);for(int c=0;c<t;c++)if(r.has(add(a,C[c],-1)))return false;}
  }return true;
 }
 bool valid_new(const R&r,int v){
  for(int u:ord)if(u!=v){
   if(side[u]==side[v]){if(r.has(add(f[u],f[v],-1)))return false;}
   else if(!adj[u][v]){V a=side[u]==0?add(f[u],f[v],-1):add(f[v],f[u],-1);for(int c=0;c<t;c++)if(r.has(add(a,C[c],-1)))return false;}
  }return true;
 }
 bool dfs(R r,int used){
  ++states;maxrank=max(maxrank,r.rank());if((int)ord.size()==n)return true;
  int v=-1,score=-1;vector<int> nb;
  for(int u=0;u<n;u++)if(!assigned[u]){
   vector<int>a;for(int w:E[u])if(assigned[w])a.push_back(w);if(a.empty())continue;
   int s=100*a.size()+E[u].size();if(s>score){v=u;score=s;nb=a;}
  }
  assert(v>=0);int p=nb[0];assigned[v]=true;ord.push_back(v);
  for(int c=0;c<min(t,used+1);c++){
   f[v]=add(f[p],C[c],side[v]==0?1:-1);if(!valid_new(r,v))continue;
   if(extra(v,nb,1,r,max(used,c+1)))return true;
  }
  ord.pop_back();assigned[v]=false;return false;
 }
 bool extra(int v,const vector<int>&nb,int j,R r,int used){
  if(j==(int)nb.size())return dfs(r,used);
  int w=nb[j];V a=side[v]==0?add(f[v],f[w],-1):add(f[w],f[v],-1);
  for(int c=0;c<t;c++)if(r.has(add(a,C[c],-1)))return extra(v,nb,j+1,r,max(used,c+1));
  for(int c=0;c<min(t,used+1);c++){
   if(r.rank()>=6)continue;R s=r;bool inserted=s.insert(add(a,C[c],-1));assert(inserted);
   if(!valid(s))continue;if(extra(v,nb,j+1,s,max(used,c+1)))return true;
  }return false;
 }
 void run(){
  int v=max_element(E.begin(),E.end(),[](auto&a,auto&b){return a.size()<b.size();})-E.begin();
  assigned[v]=true;ord.push_back(v);bool ok=dfs(R{},0);
  assert(!ok&&states==39775&&maxrank==6);
  cout<<"n=16 t=8 states="<<states<<" rank="<<maxrank<<" NO\n";
  vector<int> U={-12,-10,-8,0,6,8,12},W={-16,-14,-12,0,-4,-2,5,10,12};
  set<int>A={0,2,4,6,7,8,10,12,14,16},used,ordinary;int count=0;
  assert(set<int>(U.begin(),U.end()).size()==7&&set<int>(W.begin(),W.end()).size()==9);
  for(int i=0;i<7;i++)for(int j=0;j<9;j++){
   assert((A.count(U[i]-W[j])!=0)==adj[i][j+7]);
   if(adj[i][j+7]){++count;used.insert(U[i]-W[j]);ordinary.insert(i-j);}
  }
  assert(count==27&&used==A&&ordinary==set<int>({-2,-1,0,1,2,3}));
  assert(E[3].size()==6&&E[6].size()==6);
  cout<<"27 edges; 63 cross pairs; 10-colour upper PASS\n";
 }
};
int main(){
#ifdef NDEBUG
#error Compile with assertions enabled
#endif
 Solver s;s.run();
}
