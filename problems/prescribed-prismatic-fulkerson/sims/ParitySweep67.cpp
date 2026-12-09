// Exact dynamic search for a parity-certified odd-prism support.
// g++ -O3 -std=c++17 ParitySweep67.cpp -o parity_sweep
// Input: odd n >= 5 followed by blue cyclic order of 0,...,n-1.
// Output: NONE, or CERT red-hole-label blue-hole-index |W| labels...
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <random>
#include <stdexcept>
#include <utility>
#include <vector>
using namespace std;
constexpr int INF=1000000000;
struct Result { int a=-1,b=-1; vector<int> w; explicit operator bool()const{return a>=0;} };
struct Meta {int r,l,h,id;}; // red minimum stamp, blue min/max, excluded red edge
struct Dominance {
 struct Node { int l=0,r=0; pair<int,int> mn={INF,0},mx={-1,0}; };
 int base=1,m; vector<int> roots; vector<Node> t;
 explicit Dominance(int n):m(n/2){while(base<2*n)base*=2;roots.resize(2*base);t.emplace_back();}
 int update(int x,int lo,int hi,int p,int value,int id){
  if(!x){assert(id);x=(int)t.size();t.emplace_back();}
  if(lo==hi){t[x].mn=id?make_pair(value,id):make_pair(INF,0);t[x].mx=id?make_pair(value,id):make_pair(-1,0);return x;}
  int mid=(lo+hi)/2;
  if(p<=mid){int y=update(t[x].l,lo,mid,p,value,id);t[x].l=y;}
  else{int y=update(t[x].r,mid+1,hi,p,value,id);t[x].r=y;}
  t[x].mn=min(t[t[x].l].mn,t[t[x].r].mn);t[x].mx=max(t[t[x].l].mx,t[t[x].r].mx);return x;
 }
 void put(Meta c,bool add){for(int x=base+c.r;x;x/=2)roots[x]=update(roots[x],0,m-1,c.l,c.h,add?c.id:0);}
 pair<int,int> extreme(int x,int lo,int hi,int p,bool prefix){
  if(!x)return prefix?make_pair(INF,0):make_pair(-1,0);
  if(prefix){if(lo>p)return {INF,0};if(hi<=p)return t[x].mn;}
  else{if(hi<p)return {-1,0};if(lo>=p)return t[x].mx;}
  int mid=(lo+hi)/2;
  auto u=extreme(t[x].l,lo,mid,p,prefix),v=extreme(t[x].r,mid+1,hi,p,prefix);
  return prefix?min(u,v):max(u,v);
 }
 int partner(Meta c){
  auto test=[&](int x){auto u=extreme(roots[x],0,m-1,c.l-1,true);if(u.first<c.h)return u.second;auto v=extreme(roots[x],0,m-1,c.l+1,false);return v.first>c.h?v.second:0;};
  for(int l=base,r=base+c.r;l<r;l/=2,r/=2){if(l&1){if(int z=test(l++))return z;}if(r&1){if(int z=test(--r))return z;}}
  return 0;
 }
};
struct Sweep {
 struct Node {int l=0,r=0,p=0,sz=1,extra=0,stamp=INF,blue=-1,mr=0,mb=0,xb=0,u=-1,v=-1; uint64_t priority=0;bool rev=false;};
 int n,m,b,a=0; const vector<int>& B; vector<Node> t; Dominance dom; Result result;
 Sweep(const vector<int>& blue,int hole,uint64_t seed):n((int)blue.size()),m(n/2),b(hole),B(blue),t(2*n+m+1),dom(n){
  mt19937_64 rng(seed);t[0].sz=0;
  for(int i=1;i<(int)t.size();++i)t[i].priority=rng();
  for(int i=0;i<n;++i){int e=red(i);t[e].u=i;t[e].v=(i+1)%n;}
  for(int j=0;j<m;++j){int e=2*n+1+j;t[e].u=B[(b+1+2*j)%n];t[e].v=B[(b+2+2*j)%n];t[e].blue=j;pull(e);joinEdge(e);}
 }
 int red(int i)const{return n+1+i;}
 int sz(int x)const{return t[x].sz;}
 int rs(int x)const{return x?t[x].stamp:INF;}
 int bl(int x)const{return x?t[x].blue:INF;}
 int bh(int x)const{return x?t[x].blue:-1;}
 int minR(int x,int y)const{return rs(x)<rs(y)?x:y;}
 int minB(int x,int y)const{return bl(x)<bl(y)?x:y;}
 int maxB(int x,int y)const{return bh(x)>bh(y)?x:y;}
 void pull(int x){if(!x)return;Node &q=t[x];q.sz=1+sz(q.l)+sz(q.r);if(q.l)t[q.l].p=x;if(q.r)t[q.r].p=x;
  q.mr=minR(q.stamp<INF?x:0,minR(t[q.l].mr,t[q.r].mr));
  q.mb=minB(q.blue>=0?x:0,minB(t[q.l].mb,t[q.r].mb));
  q.xb=maxB(q.blue>=0?x:0,maxB(t[q.l].xb,t[q.r].xb));
 }
 void flip(int x){if(x){swap(t[x].l,t[x].r);t[x].rev=!t[x].rev;}}
 void push(int x){if(x&&t[x].rev){flip(t[x].l);flip(t[x].r);t[x].rev=false;}}
 int root(int x)const{while(t[x].p)x=t[x].p;return x;}
 int pos(int x){vector<int> p;for(int y=x;y;y=t[y].p)p.push_back(y);for(auto it=p.rbegin();it!=p.rend();++it)push(*it);
  int z=sz(t[x].l);while(t[x].p){int y=t[x].p;if(t[y].r==x)z+=sz(t[y].l)+1;x=y;}return z;
 }
 int merge(int x,int y){if(!x||!y){int z=x?x:y;if(z)t[z].p=0;return z;}
  if(t[x].priority>t[y].priority){push(x);t[x].r=merge(t[x].r,y);pull(x);t[x].p=0;return x;}
  push(y);t[y].l=merge(x,t[y].l);pull(y);t[y].p=0;return y;
 }
 pair<int,int> split(int x,int k){if(!x)return {0,0};push(x);
  if(k<=sz(t[x].l)){auto [u,v]=split(t[x].l,k);t[x].l=v;pull(x);t[x].p=0;if(u)t[u].p=0;return {u,x};}
  auto [u,v]=split(t[x].r,k-sz(t[x].l)-1);t[x].r=u;pull(x);t[x].p=0;if(v)t[v].p=0;return {x,v};
 }
 Meta meta(int r)const{int e=t[r].extra;assert(e&&t[r].mb&&t[r].xb);return {min(t[e].stamp,rs(t[r].mr)),bl(t[r].mb),bh(t[r].xb),e};}
 void collect(int x,vector<int>& out){if(!x)return;push(x);collect(t[x].l,out);if(x<=n)out.push_back(x-1);collect(t[x].r,out);}
 void witness(int r,int other=0){result.a=a;result.b=b;collect(r,result.w);if(other)collect(root(t[other].u+1),result.w);sort(result.w.begin(),result.w.end());}
 void closeCycle(int r,int e){assert(!t[r].extra&&t[e].stamp<INF);t[r].extra=e;Meta c=meta(r);
  if(t[r].mr){int p=pos(t[r].mr);if((pos(t[r].mb)<p)!=(pos(t[r].xb)<p)){witness(r);return;}}
  if(int d=dom.partner(c)){witness(r,d);return;}dom.put(c,true);
 }
 void joinEdge(int e){int u=t[e].u+1,v=t[e].v+1,x=root(u),y=root(v);assert(!t[x].extra&&!t[y].extra);
  if(x==y){assert((pos(u)==0&&pos(v)==sz(x)-1)||(pos(v)==0&&pos(u)==sz(x)-1));closeCycle(x,e);return;}
  if(pos(u)==0)flip(x);else assert(pos(u)==sz(x)-1);
  if(pos(v)!=0){assert(pos(v)==sz(y)-1);flip(y);}merge(merge(x,e),y);
 }
 void cutEdge(int e){int r=root(t[e].u+1),extra=t[r].extra;
  if(extra){dom.put(meta(r),false);t[r].extra=0;if(extra==e)return;}
  auto [x,z]=split(r,pos(e));auto [removed,y]=split(z,1);assert(removed==e&&sz(e)==1);
  if(extra)merge(merge(y,extra),x);
 }
 void addRed(int i,int stamp){int e=red(i);assert(sz(e)==1&&!t[e].p);t[e].stamp=stamp;pull(e);joinEdge(e);}
 Result run(){for(int j=0;j<m&&!result;++j)addRed(1+2*j,j);
  if(result)return result;
  for(int k=0;k<n-1;++k){cutEdge(red((a+1)%n));int old=a;a=(a+2)%n;addRed(old,m+k);if(result)return result;}
  return result;
 }
};
// Initial partial matching cycles already persist after the remaining initial
// red edges are added, so early witnesses during initialization are valid.
Result solve(const vector<int>& B,uint64_t seed=67){int n=B.size();if(n<5||n%2==0)throw invalid_argument("odd n >= 5 required");vector<int> c=B;sort(c.begin(),c.end());for(int i=0;i<n;++i)if(c[i]!=i)throw invalid_argument("not a permutation");
 for(int b=0;b<n;++b){auto r=Sweep(B,b,seed+(uint64_t)b).run();if(r)return r;}return {};
}
#ifndef PARITY_SWEEP_LIBRARY
int main(){ios::sync_with_stdio(false);cin.tie(nullptr);int n;if(!(cin>>n))return 1;vector<int>B(n);for(int&v:B)if(!(cin>>v))return 1;
 auto r=solve(B);if(!r){cout<<"NONE\n";return 0;}cout<<"CERT "<<r.a<<' '<<r.b<<' '<<r.w.size();for(int v:r.w)cout<<' '<<v;cout<<'\n';}
#endif
