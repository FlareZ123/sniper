// Exact all-group cube count by 2^24 mixed zero/comparison subsets.
// Compile g++ -O3 -std=c++17 (without NDEBUG); output is free, coefficient,
// followed by the prime-power torsion factors in the monomial.
#include <bits/stdc++.h>
using namespace std;using ll=long long;
constexpr int M=12;
struct Mat{int r,c;array<array<int,M>,M>a;};
map<pair<int,vector<int>>,ll> hist;
array<array<int,M>,M> forms{};
void init(){vector<pair<int,int>>edges;for(int u=0;u<8;++u)for(int z:{1,2,4})if(u<(u^z))edges.push_back({u,u^z});assert(edges.size()==M);for(int i=0;i<M;++i){auto[u,v]=edges[i];for(int j=0;j<M;++j){auto[x,y]=edges[j];forms[i][j]=(x==u||y==u)-(x==v||y==v);}}}
void handle(int Z,int T){Mat A;A.r=__builtin_popcount((unsigned)T);A.c=M-__builtin_popcount((unsigned)Z);int cols[M],nc=0;for(int j=0;j<M;++j)if(!(Z>>j&1))cols[nc++]=j;int nr=0;for(int t=T;t;t&=t-1){int i=__builtin_ctz(t);for(int j=0;j<nc;++j)A.a[nr][j]=forms[i][cols[j]];++nr;}
 vector<int>nonunit;int rank=0;
 while(rank<A.r&&rank<A.c){int pi=-1,pj=-1,best=INT_MAX;for(int i=rank;i<A.r&&best>1;++i)for(int j=rank;j<A.c;++j)if(A.a[i][j]&&abs(A.a[i][j])<best){best=abs(A.a[i][j]);pi=i;pj=j;if(best==1)break;}if(pi<0)break;
  if(pi!=rank)swap(A.a[pi],A.a[rank]);if(pj!=rank)for(int i=rank;i<A.r;++i)swap(A.a[i][pj],A.a[i][rank]);
  while(true){int p=A.a[rank][rank];bool again=false;
   for(int i=rank+1;i<A.r;++i)if(A.a[i][rank]){int q=A.a[i][rank]/p;for(int j=rank;j<A.c;++j){ll z=(ll)A.a[i][j]-(ll)q*A.a[rank][j];assert(abs(z)<100000000);A.a[i][j]=z;}if(A.a[i][rank]){swap(A.a[i],A.a[rank]);again=true;break;}}
   if(again)continue;
   for(int j=rank+1;j<A.c;++j)if(A.a[rank][j]){int q=A.a[rank][j]/p;for(int i=rank;i<A.r;++i){ll z=(ll)A.a[i][j]-(ll)q*A.a[i][rank];assert(abs(z)<100000000);A.a[i][j]=z;}if(A.a[rank][j]){for(int i=rank;i<A.r;++i)swap(A.a[i][j],A.a[i][rank]);again=true;break;}}
   if(!again)break;
  }
  int p=abs(A.a[rank][rank]);if(p!=1)nonunit.push_back(p);++rank;
 }
 vector<int>out;for(int d:nonunit){for(int p=2;p*p<=d;++p)if(d%p==0){int k=1;do{k*=p;d/=p;}while(d%p==0);out.push_back(k);}if(d>1)out.push_back(d);}sort(out.begin(),out.end());
 int sign=(__builtin_popcount((unsigned)(Z))+__builtin_popcount((unsigned)(T)))%2?-1:1;
 hist[{A.c-rank,out}]+=sign;
}
int main(){init();for(int z=0;z<(1<<M);++z){for(int t=0;t<(1<<M);++t)handle(z,t);}for(auto&[k,v]:hist)if(v){cout<<k.first<<" "<<v;for(int d:k.second)cout<<" "<<d;cout<<"\n";}}
