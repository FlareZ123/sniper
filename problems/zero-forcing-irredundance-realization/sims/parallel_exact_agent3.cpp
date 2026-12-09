// Exact small-order diagnostic for the analytic parallel-hub parameter table.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std; using M=uint64_t;
static int pop(M x){return __builtin_popcountll(x);}
static int bit(M x){return __builtin_ctzll(x);}
struct Graph{
 vector<M>a; int v(){a.push_back(0);return a.size()-1;}
 void edge(int x,int y){a[x]|=M(1)<<y;a[y]|=M(1)<<x;}
 M close(M s){M active=s;while(active){int x=bit(active);active&=active-1;M w=a[x]&~s;if(w&&!(w&(w-1))){s|=w;active|=(a[bit(w)]&s)|w;}}return s;}
};
static array<int,3> formula(int p,int q,int L,int R,int e){
 int m=p+q;
 if(R>=2){int z=m+L+R-2;return {z,z,z};}
 if(R==1&&L>=2){int z=m+L-1,d=(p<=1&&!(m==1&&p==1&&!e));return {z,z+d,z+d};}
 if(R==1&&L==1)return {m+(m==1&&e),m+1,m+1};
 if(R==0&&L>=2){int z=m+L-2;return {z,z+(p<=1),z+(p==0?2:p<=2?1:0)};}
 return {m,m,m+(p==0)};
}
int main(){uint64_t graphs=0,subsets=0;int maxn=0;
 for(int L=0;L<=5;L++)for(int R=0;R<=L;R++)for(int e=0;e<=1;e++)for(int m=1;m<=6;m++)for(int p=0;p<=m;p++){
  if(m+R<2)continue;int q=m-p,n=2+p+2*q+L+R;if(n>20)continue;
  Graph g;g.v();g.v();if(e)g.edge(0,1);
  for(int i=0;i<p;i++){int v=g.v();g.edge(0,v);g.edge(1,v);}
  for(int i=0;i<q;i++){int v=g.v(),w=g.v();g.edge(0,v);g.edge(v,w);g.edge(w,1);}
  for(int i=0;i<L;i++)g.edge(0,g.v());for(int i=0;i<R;i++)g.edge(1,g.v());
  M N=M(1)<<n;vector<M> cl(N);for(M s=0;s<N;s++)cl[s]=g.close(s);
  assert(cl[3]==3);for(int i=2;i<n;i++)assert((cl[1|(M(1)<<i)]&2)||(cl[2|(M(1)<<i)]&1));
  int z=100,u=0,zir=0;for(M s=0;s<N;s++){bool ok=true;for(M t=s;t;t&=t-1){M v=t&-t;if(cl[s^v]&v){ok=false;break;}}if(!ok)continue;int k=pop(s);zir=max(zir,k);if(cl[s]==N-1){z=min(z,k);u=max(u,k);}}
  auto want=formula(p,q,L,R,e);if(want!=array<int,3>{z,u,zir}){cerr<<p<<' '<<q<<' '<<L<<' '<<R<<' '<<e<<" got "<<z<<' '<<u<<' '<<zir<<'\n';return 1;}
  graphs++;subsets+=N;maxn=max(maxn,n);
 }
 cout<<"PASS graphs="<<graphs<<" subsets="<<subsets<<" max_n="<<maxn<<'\n';
}
