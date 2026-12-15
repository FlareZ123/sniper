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
 int W,N,M,Rcap; vector<Mask> rows;
 uint64_t nodes=0,transitions=0;
 set<vector<V>> results;
 bool budget(int r01,int r02,int r12,int b,int n){
  int a=2+max(2,r01)+max(2,r02);
  return r01<=Rcap && r02<=Rcap && r12<=2 && n<=N && 2*a+max(2,b)<=W && 2*n<=3*W-4*a;
 }
 void finish(int r01,int r02,int r12,int b,int n,bool j0,bool k0){
  int a=r12+r01+r02;
  if(!j0||!k0||r12!=2||r01<2||r02<2||b<2||n<=a+b||2*n>2*a+3*b)return;
  vector<V> U;
  for(int t=0;t<(int)rows.size();++t)for(int j=0;j<=M-t;++j)if(rows[t]>>j&1)U.push_back({t,j,M-t-j});
  assert((int)U.size()==n);
  // Retain connected normalized classes only. Disconnected possibilities remain relaxed.
  set<V> seen{U[0]}; vector<V> queue{U[0]}; set<V> all(U.begin(),U.end());
  for(size_t i=0;i<queue.size();++i)for(int j=0;j<3;++j)for(int k=0;k<3;++k)if(j!=k){V v=queue[i];++v[j];--v[k];if(all.count(v)&&seen.insert(v).second)queue.push_back(v);}
  if((int)seen.size()!=n)return;
  array<int,3> p={0,1,2};
  do{vector<V>A;for(auto u:U)A.push_back({u[p[0]],u[p[1]],u[p[2]]});sort(A.begin(),A.end());results.insert(A);}while(next_permutation(p.begin(),p.end()));
 }
 void row(int t,Mask old,Mask priv,int r01,int r02,int r12,int b,int n,bool j0,bool k0){
  ++nodes; assert(old&&t==(int)rows.size()-1);
  int w=M-t;
  if(!budget(r01,r02,r12,b,n))return;
  Mask cand=(old|(old>>1))&((Mask(1)<<w)-1);
  // If the extra same-pair right is still available, new vertices outside
  // the successor set must belong to its single adjacent pair. Enumerate
  // the base successor set and each possible such pair.
  vector<Mask> cs{cand};
  if(r12==1)for(int j=0;j+1<w;++j){Mask z=cand|(Mask(3)<<j);if(z!=cand)cs.push_back(z);}
  sort(cs.begin(),cs.end());cs.erase(unique(cs.begin(),cs.end()),cs.end());
  set<Mask> used;
  for(Mask z:cs)step(t,0,w,old,priv,z,0,0,r01,r02,r12,b,n,j0,k0,used);
 }
 void step(int t,int pos,int w,Mask old,Mask priv,Mask cand,Mask nxt,Mask npriv,int r01,int r02,int r12,int b,int n,bool j0,bool k0,set<Mask>& used){
  ++transitions;
  if(!budget(r01,r02,r12,b,n+__builtin_popcountll(nxt)))return;
  if(pos>w){
   if(!used.insert(nxt).second)return;
   if(!nxt){finish(r01,r02,r12,b,n,j0,k0);return;}
   rows.push_back(nxt);
   row(t+1,nxt,npriv,r01,r02,r12,b,n+__builtin_popcountll(nxt),j0||bool(nxt&1),k0||bool(nxt>>(w-1)&1));
   rows.pop_back();return;
  }
  bool p=old>>pos&1,l=pos>0&&(nxt>>(pos-1)&1);
  int maxr=pos<w&&(cand>>pos&1);
  for(int r=0;r<=maxr;++r){
   int extra=!p&&l&&r;
   if(r12+extra>2)continue;
   int deg=int(p)+int(l)+r;
   if(deg==1&&p&&(priv>>pos&1))continue;
   Mask q=npriv;
   if(deg==1&&l){Mask bit=Mask(1)<<(pos-1);if(q&bit)continue;q|=bit;}
   if(deg==1&&r)q|=Mask(1)<<pos;
   step(t,pos+1,w,old,priv,cand,nxt|(Mask(r)<<pos),q,r01+int(deg==2&&p&&l),r02+int(deg==2&&p&&r),r12+extra,b+int(deg==3),n,j0,k0,used);
  }
 }
 void run(){
  assert(N-1<63);
  for(M=1;M<=N-1;++M){
   for(int a=0;a<M;++a){Mask s=Mask(3)<<a;rows={s};row(0,s,s,0,0,1,0,2,a==0,a+1==M);}
   for(int a=0;a+1<M;++a){Mask s=Mask(7)<<a;rows={s};row(0,s,Mask(5)<<a,0,0,2,0,3,a==0,a+2==M);}
   for(int a=0;a<M;++a)for(int b=a+3;b<M;++b){Mask s=(Mask(3)<<a)|(Mask(3)<<b);rows={s};row(0,s,s,0,0,2,0,4,a==0,b+1==M);}
   cerr<<"M "<<M<<" nodes "<<nodes<<" transitions "<<transitions<<" records "<<results.size()<<'\n';
  }
  map<tuple<int,int,int,int,int>,int> hist;
  for(const auto& U:results){
   map<V,int> rights; int n=U.size(),r[3]={},b=0;map<V,int> privateN;
   for(auto u:U)for(int j=0;j<3;++j){auto v=u;++v[j];rights[v]|=1<<j;}
   for(auto [v,mask]:rights){int d=__builtin_popcount((unsigned)mask);if(d==1){V u=v;--u[__builtin_ctz((unsigned)mask)];++privateN[u];}else if(d==2)++r[mask==3?0:mask==5?1:2];else ++b;}
   for(auto [u,k]:privateN)assert(k<=1);
   assert(min({r[0],r[1],r[2]})==2&&max({r[0],r[1],r[2]})<=Rcap&&r[0]+r[1]+r[2]+b<n&&2*(r[0]+r[1]+r[2])+b<=W);
   cout<<n<<' '<<r[0]<<' '<<r[1]<<' '<<r[2]<<' '<<b;for(auto v:U)for(int a:v)cout<<' '<<a;cout<<'\n';
   sort(r,r+3);hist[{n,r[0],r[1],r[2],b}]++;
  }
  for(auto [k,v]:hist){auto [n,a,b,c,d]=k;cerr<<"profile "<<n<<' '<<a<<' '<<b<<' '<<c<<' '<<d<<": "<<v<<'\n';}
 }
};
int main(int argc,char**argv){Search s;s.W=argc>1?atoi(argv[1]):22;s.N=argc>2?atoi(argv[2]):13;s.Rcap=argc>3?atoi(argv[3]):5;s.run();}
