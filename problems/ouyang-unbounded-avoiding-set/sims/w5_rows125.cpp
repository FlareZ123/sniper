#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <set>
#include <tuple>
#include <vector>
using namespace std;
using Mask=uint64_t;
using V=array<int,3>;
struct Search{
 int W, N, M;
 vector<Mask> rows;
 uint64_t nodes=0, transitions=0;
 map<tuple<int,int,int>,uint64_t> hist;
 set<vector<V>> results;
 int minbit(Mask v){return __builtin_ctzll(v);}
 int maxbit(Mask v){return 63-__builtin_clzll(v);}
 bool budget(int r01,int r02,int b,int n){
  int a=1+max(1,r01)+max(1,r02);
  return 2*a+max(2,b)<=W && 2*n<=3*W-4*a;
 }
 void finish(int r01,int r02,int b,int n,bool j0,bool k0){
  int a=1+r01+r02;
  if(!j0||!k0||r01<1||r02<1||b<2||n<=a+b||2*n>2*a+3*b)return;
  vector<V> U;
  for(int t=0;t<(int)rows.size();++t)for(int j=0;j<=M-t;++j)if(rows[t]>>j&1)U.push_back({t,j,M-t-j});
  assert((int)U.size()==n);
  // The chosen distinguished pair is {1,2}; emit all coordinate permutations.
  array<int,3> p={0,1,2};
  do{vector<V> A;for(auto u:U)A.push_back({u[p[0]],u[p[1]],u[p[2]]});sort(A.begin(),A.end());results.insert(A);}while(next_permutation(p.begin(),p.end()));
  ++hist[{a,b,n}];
 }
 void row(int t,Mask old,Mask priv,int r01,int r02,int b,int n,bool j0,bool k0){
  ++nodes;
  assert(old && t==(int)rows.size()-1);
  int w=M-t;
  if(!budget(r01,r02,b,n))return;
  int left=minbit(old),right=maxbit(old);
  int extra=max(j0?0:left,k0?0:w-right);
  int amin=1+max(1,r01)+max(1,r02);
  if(2*(n+extra)>3*W-4*amin)return;
  // A nonempty next row lies in the successor set of the old row.
  Mask cand=(old|(old>>1))&((Mask(1)<<w)-1);
  step(t,0,w,old,priv,cand,0,0,r01,r02,b,n,j0,k0);
 }
 void step(int t,int pos,int w,Mask old,Mask priv,Mask cand,Mask nxt,Mask npriv,int r01,int r02,int b,int n,bool j0,bool k0){
  ++transitions;
  if(!budget(r01,r02,b,n+__builtin_popcountll(nxt)))return;
  if(pos>w){
   if(!nxt){finish(r01,r02,b,n,j0,k0);return;}
   rows.push_back(nxt);
   row(t+1,nxt,npriv,r01,r02,b,n+__builtin_popcountll(nxt),j0||bool(nxt&1),k0||bool(nxt>>(w-1)&1));
   rows.pop_back();return;
  }
  bool p=old>>pos&1, l=pos>0&&(nxt>>(pos-1)&1);
  int maxr=pos<w && (cand>>pos&1);
  for(int r=0;r<=maxr;++r){
   if(!p && l && r)continue; // no extra {1,2} pair right
   int deg=int(p)+int(l)+r;
   if(deg==1&&p&&(priv>>pos&1))continue;
   Mask q=npriv;
   if(deg==1&&l){Mask bit=Mask(1)<<(pos-1);if(q&bit)continue;q|=bit;}
   if(deg==1&&r)q|=Mask(1)<<pos;
   step(t,pos+1,w,old,priv,cand,nxt|(Mask(r)<<pos),q,r01+int(deg==2&&p&&l),r02+int(deg==2&&p&&r),b+int(deg==3),n,j0,k0);
  }
 }
 void run(){
  N=(3*W-12)/2;
  assert(N-1<63);
  for(M=1;M<=N-1;++M){
   for(int a=0;a<M;++a){Mask s=Mask(3)<<a;rows={s};row(0,s,s,0,0,0,2,a==0,a+1==M);}
   cerr<<"M "<<M<<" nodes "<<nodes<<" transitions "<<transitions<<" records "<<results.size()<<'\n';
  }
  for(const auto& U:results){
   map<V,int> rights;
   int n=U.size(),r[3]={},b=0;map<V,int> privateN;
   for(auto u:U)for(int j=0;j<3;++j){auto v=u;++v[j];rights[v]|=1<<j;}
   for(auto [v,mask]:rights){int d=__builtin_popcount((unsigned)mask);if(d==1){V u=v;--u[__builtin_ctz((unsigned)mask)];++privateN[u];}else if(d==2)++r[mask==3?0:mask==5?1:2];else ++b;}
   for(auto [u,k]:privateN)assert(k<=1);
   assert(min({r[0],r[1],r[2]})==1&&r[0]+r[1]+r[2]+b<n&&2*(r[0]+r[1]+r[2])+b<=W);
   cout<<n<<' '<<r[0]<<' '<<r[1]<<' '<<r[2]<<' '<<b;for(auto v:U)for(int a:v)cout<<' '<<a;cout<<'\n';
  }
  for(auto [k,v]:hist){auto [a,b,n]=k;cerr<<"profile "<<a<<' '<<b<<' '<<n<<": "<<v<<'\n';}
 }
};
int main(int argc,char**argv){Search s;s.W=argc>1?atoi(argv[1]):14;s.run();}
