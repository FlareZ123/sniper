#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <functional>
#include <vector>
using U=uint64_t;
using M=std::array<int,8>;
struct Hier {M code;std::array<M,3>A;int m;};
std::vector<M> matchings(int m){
 std::vector<M> v; M a; a.fill(-1);
 std::function<void()> rec=[&]{int x=0;while(x<m&&a[x]>=0)++x;if(x==m){v.push_back(a);return;}
  for(int y=x+1;y<m;++y)if(a[y]<0){a[x]=y;a[y]=x;rec();a[x]=a[y]=-1;}};
 rec();return v;
}
std::vector<Hier> hierarchies(){
 std::vector<Hier> v;
 Hier h; h.m=4;h.code={0,3,5,6,0,0,0,0};
 for(int i=0;i<3;i++){h.A[i].fill(-1);for(int s=0;s<4;s++){int t=h.code[s]^(7^(1<<i));for(int j=0;j<4;j++)if(h.code[j]==t)h.A[i][s]=j;assert(h.A[i][s]>=0);}}
 v.push_back(h);
 h.m=8;for(int s=0;s<8;s++)h.code[s]=s;
 for(int i=0;i<3;i++)for(int s=0;s<8;s++)h.A[i][s]=s^(7^(1<<i));
 v.push_back(h);
 h.code={0,0,3,3,5,5,6,6};
 std::array<std::vector<M>,3> choices;
 for(int i=0;i<3;i++)for(const M&a:matchings(8)){
  bool ok=true;for(int s=0;s<8;s++)if((h.code[s]^h.code[a[s]])!=(7^(1<<i)))ok=false;
  if(ok)choices[i].push_back(a);
 }
 assert(choices[0].size()==4&&choices[1].size()==4&&choices[2].size()==4);
 for(auto&a:choices[0])for(auto&b:choices[1])for(auto&c:choices[2]){h.A={a,b,c};v.push_back(h);}
 return v;
}
struct Graph{
 int n=0,m=0;std::array<U,64> e{},base{};int Z[3][8]{};int S[8]{};std::vector<int> order;
 int add(){assert(n<64);return n++;}
 void edge(int a,int b){assert(a!=b&&!(e[a]>>b&1));e[a]|=U(1)<<b;e[b]|=U(1)<<a;}
 void horizontal(int i,const M& B){for(int s=0;s<m;s++){int x=Z[i][s];e[x]=base[x]|(U(1)<<Z[i][B[s]]);}}
 bool source(int r)const{U all=(U(1)<<n)-1,vis=U(1)<<r,f=vis;
  for(int d=0;d<5&&f;d++){
   U nxt=0;while(f){int u=__builtin_ctzll(f);f&=f-1;U a=e[u]&~vis;
    if(nxt&a)return false;
    nxt|=a;
   }vis|=nxt;f=nxt;
  }return vis==all;
 }
 bool check()const{for(int r:order)if(!source(r))return false;return true;}
};
Graph make(const Hier&h){
 Graph g;int m=g.m=h.m;int T[3];
 for(int i=0;i<3;i++)T[i]=g.add();
 g.edge(T[0],T[1]);g.edge(T[1],T[2]);g.edge(T[2],T[0]);
 for(int s=0;s<m;s++){g.S[s]=g.add();g.order.push_back(g.S[s]);}
 for(int i=0;i<3;i++){
  int a=g.add();g.edge(T[i],a);int p[2]={g.add(),g.add()};g.edge(a,p[0]);g.edge(a,p[1]);
  if(m==4)g.edge(p[0],p[1]);
  for(int s=0;s<m;s++)if(s<h.A[i][s]){
   int t=h.A[i][s];assert(((h.code[s]^h.code[t])&(1<<i))==0);
   int x=g.add();g.edge(p[(h.code[s]>>i)&1],x);g.Z[i][s]=g.add();g.Z[i][t]=g.add();
   g.edge(x,g.Z[i][s]);g.edge(x,g.Z[i][t]);g.edge(g.Z[i][s],g.S[s]);g.edge(g.Z[i][t],g.S[t]);
  }
 }
 for(int i=0;i<3;i++)for(int s=0;s<m;s++)g.order.push_back(g.Z[i][s]);
 for(int r=0;r<g.n;r++)if(std::find(g.order.begin(),g.order.end(),r)==g.order.end())g.order.push_back(r);
 assert(g.n==(m==4?34:56));g.base=g.e;return g;
}
int main(){auto hs=hierarchies();uint64_t raw4=0,raw8=0,valid=0;int idx=0;
 for(const auto&h:hs){int m=h.m;auto ms=matchings(m);Graph g=make(h);uint64_t checked=0;
  for(const auto&b:ms){g.horizontal(0,b);for(const auto&d:ms){g.horizontal(1,d);for(const auto&f:ms){g.horizontal(2,f);++checked;
   if(g.check()){
    ++valid;printf("VALID m=%d hierarchy=%d\n",m,idx);for(int i=0;i<g.n;i++)printf("%d %llx\n",i,(unsigned long long)g.e[i]);fflush(stdout);
   }
  }}}
  assert(checked==uint64_t(ms.size())*ms.size()*ms.size());(m==4?raw4:raw8)+=checked;
  printf("hierarchy %d m=%d checked=%llu\n",idx++,m,(unsigned long long)checked);fflush(stdout);
 }
 printf("TOTAL hierarchies=%zu checked4=%llu checked8=%llu valid=%llu\n",hs.size(),(unsigned long long)raw4,(unsigned long long)raw8,(unsigned long long)valid);
 assert(hs.size()==66&&raw4==27&&raw8==75245625);
}
