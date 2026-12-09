// Complete residual finite check after the dense-anchor interval-partition lemma.
// A is a t-subset of [0,N-1], C fills its holes and l+r=k exterior points.
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
using U=uint64_t;
using V=vector<int>;
U restricted(U x){U z=0;for(int a=0;x>>a;a++)if(x>>a&1)for(int b=a+1;x>>b;b++)if(x>>b&1)z|=U(1)<<(a+b);return z;}
V unpack(U x){V v;while(x){int i=__builtin_ctzll(x);v.push_back(i);x&=x-1;}return v;}
struct Stats{long long A=0,pal=0,inner=0,exterior=0;};
void combinations(const V&v,int n,const function<void(const V&)>&f){V x;auto dfs=[&](auto&&self,int i,int need)->void{if(!need){f(x);return;}for(;i+need<=(int)v.size();i++){x.push_back(v[i]);self(self,i+1,need-1);x.pop_back();}};dfs(dfs,0,n);}
Stats profile(int t,int k,int l,int r){
 int N=2*t-k;assert(N<=24&&l+r==k&&l>=1&&r>=1&&l<=2&&r<=2);
 U full=(U(1)<<N)-1, fixed=(U(1)<<(l+1))-1;fixed|=((U(1)<<(r+1))-1)<<(N-r-1);
 V free=unpack(full^fixed);Stats st;
 combinations(free,t-__builtin_popcountll(fixed),[&](const V&v){
  U a=fixed;for(int i:v)a|=U(1)<<i;st.A++;
  U pa=restricted(a);if(__builtin_popcountll(pa)!=3*t-k-3)return;st.pal++;
  U c=full^a;if(restricted(c)&~pa)return;st.inner++;
  V cv=unpack(c),L,R;set<int> P;for(int i:unpack(pa))P.insert(i);
  auto compatible=[&](int x){for(int y:cv)if(!P.count(x+y))return false;return true;};
  for(int x=1-cv.front();x<0;x++)if(compatible(x))L.push_back(x);
  for(int x=N;x<=2*N-3-cv.back();x++)if(compatible(x))R.push_back(x);
  combinations(L,l,[&](const V&left){combinations(R,r,[&](const V&right){
   for(int x:left)for(int y:right)if(!P.count(x+y))return;
   set<int> Q=P;if(l==2)Q.insert(left[0]+left[1]);if(r==2)Q.insert(right[0]+right[1]);assert((int)Q.size()==3*t-5);st.exterior++;
   cout<<"WITNESS t="<<t<<" k="<<k<<" A:";for(int x:unpack(a))cout<<' '<<x;cout<<" C:";for(int x:left)cout<<' '<<x;for(int x:cv)cout<<' '<<x;for(int x:right)cout<<' '<<x;cout<<'\n';
  });});
 });return st;
}
int main(){long long total=0;cout<<"t k l r A palette inner exterior\n";for(int k=2;k<=4;k++)for(int t=11;t<=(k==3?13:12);t++){
 int l=k==4?2:1,r=k-l;Stats s=profile(t,k,l,r);cout<<t<<' '<<k<<' '<<l<<' '<<r<<' '<<s.A<<' '<<s.pal<<' '<<s.inner<<' '<<s.exterior<<'\n';total+=s.exterior;
 }cout<<"TOTAL survivors "<<total<<'\n';return total?1:0;}
