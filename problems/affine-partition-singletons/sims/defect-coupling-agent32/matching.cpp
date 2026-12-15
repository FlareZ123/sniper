// Exact three-marginal affine defect recovery. DEFECT=8 or 10.
#include <array>
#include <vector>
#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cassert>
#include <chrono>
using C=std::array<int,17>;
using U=uint32_t;
#ifndef DEFECT
#define DEFECT 10
#endif
const int E=DEFECT, P=17, NT=15;
const U ALL=(1u<<NT)-1;
U val[17][17][NT];
long long nodes=0;
struct Match{
 C A,B,Cc; int aa[E],n; U found=0; std::array<U,17> initB{};
 Match(const C&a,const C&b,const C&c):A(a),B(b),Cc(c){
  std::vector<std::pair<int,int>> order;
  for(int x=0;x<P;x++)if(A[x]){
   U m=0;for(int y=0;y<P;y++)if(B[y]&&Cc[(x+y)%P])m|=1u<<y;
   initB[x]=m;order.push_back({__builtin_popcount(m)-A[x],x});
  }
  std::sort(order.begin(),order.end());n=0;
  for(auto [q,x]:order)for(int j=0;j<A[x];j++)aa[n++]=x;
  assert(n==E);
 }
 void dfs(int i,int last,U alive,const std::array<U,NT>&used){
  ++nodes;alive&=~found;if(!alive)return;
  if(i==E){found|=alive;return;}
  int x=aa[i];U m=initB[x];
  if(i&&aa[i-1]==x)m&=~((1u<<(last+1))-1);
  int rem=1;while(i+rem<E&&aa[i+rem]==x)++rem;
  U options=0;for(U r=m;r;r&=r-1){int y=__builtin_ctz(r);if(B[y]&&Cc[(x+y)%P])options|=1u<<y;}
  if(__builtin_popcount(options)<rem)return;
  for(U r=options;r;r&=r-1){
   if(__builtin_popcount(r)<rem)break;
   int y=__builtin_ctz(r),z=(x+y)%P;
   std::array<U,NT> next=used;U a2=alive;
   for(U q=alive;q;q&=q-1){int t=__builtin_ctz(q);U u=next[t]|val[x][y][t];if(__builtin_popcount(u)>4)a2&=~(1u<<t);else next[t]=u;}
   if(a2){--B[y];--Cc[z];dfs(i+1,y,a2,next);++B[y];++Cc[z];}
   alive&=~found;if(!alive)return;
  }
 }
 U run(){std::array<U,NT>u{};dfs(0,-1,ALL,u);return found;}
};
struct VData{
 int v; std::vector<C>A,B,Cc; std::vector<int> ia,ib,ic;
 std::vector<uint16_t> memo;
 VData(int n0,int n1,int n2){assert(scanf("%d",&v)==1);read(n0,A,ia);read(n1,B,ib);read(n2,Cc,ic);memo.assign(A.size()*B.size()*Cc.size(),65535);}
 void read(int n,std::vector<C>&S,std::vector<int>&I){for(int i=0;i<n;i++){C a;int total=0;for(auto&x:a){assert(scanf("%d",&x)==1);assert(x>=0);total+=x;}assert(total==E);auto it=std::find(S.begin(),S.end(),a);if(it==S.end()){I.push_back(S.size());S.push_back(a);}else I.push_back(it-S.begin());}}
 U get(int a,int b,int c){int i=ia[a],j=ib[b],k=ic[c];size_t pos=(size_t(i)*B.size()+j)*Cc.size()+k;auto &r=memo[pos];if(r==65535){Match m(A[i],B[j],Cc[k]);r=m.run();}return r;}
};
bool augment(int i,const std::vector<U>&m,std::array<int,NT>&owner,U&seen){for(U q=m[i]&~seen;q;q&=q-1){int t=__builtin_ctz(q);if(seen>>t&1)continue;seen|=1u<<t;if(owner[t]<0||augment(owner[t],m,owner,seen)){owner[t]=i;return true;}}return false;}
int main(int argc,char**argv){for(int a=0;a<P;a++)for(int b=0;b<P;b++)for(int t=0;t<NT;t++)val[a][b][t]=1u<<((a+(t+2)*b)%P);
 int n0,n1,n2,nv;assert(scanf("%d%d%d%d",&n0,&n1,&n2,&nv)==4);std::vector<VData> V;for(int i=0;i<nv;i++)V.emplace_back(n0,n1,n2);
 int start=argc>1?atoi(argv[1]):0,end=argc>2?atoi(argv[2]):n0;std::array<long long,19>pass{};long long candidates=0;auto begin=std::chrono::steady_clock::now();
 for(int a=start;a<end;a++){
  long long apass=0;
  for(int b=0;b<n1;b++)for(int c=0;c<n2;c++){
   ++pass[0];std::vector<U> masks;std::array<int,NT>owner;owner.fill(-1);bool ok=true;
   for(auto &v:V){U m=v.get(a,b,c);if(!m){ok=false;break;}masks.push_back(m);U seen=0;if(!augment(masks.size()-1,masks,owner,seen)){ok=false;break;}++pass[masks.size()];}
   if(ok){++candidates;++apass;printf("WITNESS %d %d %d masks",a,b,c);for(auto m:masks)printf(" %x",m);puts("");}
  }
  printf("a %d pass %lld nodes %lld sec %.3f\n",a,apass,nodes,std::chrono::duration<double>(std::chrono::steady_clock::now()-begin).count());fflush(stdout);
 }
 printf("FINAL %d %d candidates %lld nodes %lld pass",start,end,candidates,nodes);for(int i=0;i<=nv;i++)printf(" %lld",pass[i]);puts("");
}
