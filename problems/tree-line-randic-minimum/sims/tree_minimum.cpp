// Exact finite certificate for the corrected Zhang--Wu tree-line minimum.
// C++17, GNU/Clang __int128; no floating-point arithmetic or external data.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <queue>
#include <stdexcept>
#include <utility>
#include <vector>
using I=std::int64_t;
using W=__int128_t;
constexpr I S=1000000000000LL, INF=std::numeric_limits<I>::max()/4;
void require(bool b,const char* why){if(!b)throw std::runtime_error(why);}
// All inputs are positive. Exact lower numerator for 1/sqrt(k).
I invlo(I k){require(k>0,"nonpositive radicand"); W z=(W)S*S/k; I l=0,h=S+1;while(h-l>1){I m=(l+h)/2;if((W)m*m<=z)l=m;else h=m;}require((W)l*l*k<=(W)S*S && (W)(l+1)*(l+1)*k>(W)S*S,"sqrt certificate");return l;}
I ceildiv(I a,I b){require(a>=0&&b>0,"ceildiv domain");return a/b+(a%b!=0);}
I ratioLo(I num,I den){require(num>=0&&den>0,"ratio domain");return (I)((W)S*num/den);}
I ratioHi(I num,I den){W x=(W)S*num;return (I)(x/den+(x%den!=0));}
I deltaLo(int x,int y){require(x>0&&x<=y,"delta domain");return std::max<I>(0,invlo((I)x*y)-ceildiv(S,y));}
I star(int p,int u,bool upper){int d=p+u;require(d>=2,"star degree");I a=(I)p*(p-1)/2,b=(I)u*(u-1)/2;return (upper?ratioHi(a,d):ratioLo(a,d))+(upper?ratioHi(b,d-1):ratioLo(b,d-1))+(I)p*u*(invlo((I)d*(d-1))+(upper?1:0))+(I)p*(invlo(d)+(upper?1:0));}
I target(int n){int p=(n-1)/2,u=(n-1)%2;return star(p,u,true);}
// Multi-vertex kernel: weighted rooted branch DP, with one external parent.
// L[k][m] lower-bounds the optimal local contribution at a vertex with k
// children, mass m=1+2p+u, degree d=p+u+k+1. C[k][w] is the optimal
// sum for k child branches of total mass w. B[s] is the optimal branch.
void block(int lo,int N){require(8<=lo&&lo<=N&&N<=2000,"block limits");int K=N/3;std::vector<std::vector<I>> L(K+1,std::vector<I>(N+1,INF)),C=L;
 std::vector<I> G(N+2),Q(N+2),V(N+2),B(N+1,INF);
 for(int d=2;d<=N+1;++d){G[d]=deltaLo(1,d);Q[d]=deltaLo(d-1,d);V[d]=std::min(Q[d],deltaLo(d-1,std::max(d,N-2)));}
 for(int k=0;k<=K;++k)for(int m=1;m<=N-3*k;++m)for(int p=0;2*p<m;++p){int u=m-1-2*p,d=p+u+k+1,t=k+1,h=d-u;if(d<2||(d==2&&u>0))continue;
  I e=(I)(u-1)*(S/4)+ratioLo((I)h*(h-1),2LL*d*(d-1))+(I)p*G[d]+(I)u*p*Q[d]+(I)u*t*V[d];
  L[k][m]=std::min(L[k][m],e);
 }
 C[0][0]=0;
 for(int s=1;s<=N;++s){
  for(int m=1;m<=s;++m)for(int k=0;k<=(s-m)/3;++k)if(L[k][m]!=INF&&C[k][s-m]!=INF)B[s]=std::min(B[s],L[k][m]+C[k][s-m]);
  for(int k=1;k<=s/3;++k)for(int b=3;b<=s-3*(k-1);++b)if(B[b]!=INF&&C[k-1][s-b]!=INF)C[k][s]=std::min(C[k][s],B[b]+C[k-1][s-b]);
 }
 require(B[1]==INF&&B[2]==INF&&B[3]!=INF,"branch mass invariant");
 I minGap=INF;int at=-1;
 for(int n=lo;n<=N;++n){I e=INF;for(int s=3;s<=n/2;++s)if(B[s]!=INF&&B[n-s]!=INF)e=std::min(e,B[s]+B[n-s]);require(e!=INF,"no feasible split");I gap=e+(I)n*(S/4)-target(n);if(gap<minGap)minGap=gap,at=n;require(gap>0,"multi-kernel bound not strict");}
 std::cout<<"kernel block "<<lo<<".."<<N<<" PASS; minimum integer gap "<<minGap<<" / "<<S<<" at "<<at<<'\n';
}
void single(){I minGap=INF;int at=-1;for(int n=6;n<=1999;++n){int best=(n-1)/2;for(int p=0;p<best;++p){int u=n-1-2*p;I gap=star(p,u,false)-target(n);if(gap<minGap)minGap=gap,at=n;require(gap>0,"single-kernel bound not strict");}}std::cout<<"single kernel n=6..1999 PASS; minimum integer gap "<<minGap<<" / "<<S<<" at "<<at<<'\n';}
// Independent exhaustive small-order check: every labelled tree has a unique
// Pruefer word. Count candidate-shaped trees and strictly bound all others.
void small(int n){I words=1;for(int j=0;j<n-2;++j)words*=n;I cand=0,other=0,minGap=INF;std::vector<I> root((n-1)*(n-1)+1);for(int k=1;k<(int)root.size();++k)root[k]=invlo(k);
 for(I code=0;code<words;++code){I x=code;std::vector<int> seq(n-2),d(n,1);for(int&v:seq){v=x%n;x/=n;++d[v];}std::vector<int> rem=d;std::vector<std::pair<int,int>>edges;for(int v:seq){int leaf=0;while(rem[leaf]!=1)++leaf;edges.emplace_back(leaf,v);--rem[leaf];--rem[v];}int a=-1,b=-1;for(int v=0;v<n;++v)if(rem[v]==1){if(a==-1)a=v;else b=v;}require(a>=0&&b>=0,"Pruefer end");edges.emplace_back(a,b);std::vector<std::vector<int>>adj(n);for(auto [v,w]:edges){adj[v].push_back(w);adj[w].push_back(v);}bool is=false;
  for(int v=0;v<n;++v)if(d[v]==n/2){int p=0,u=0;bool ok=true;for(int w:adj[v]){if(d[w]==1)++u;else if(d[w]==2){int z=adj[w][0]==v?adj[w][1]:adj[w][0];if(d[z]!=1)ok=false;++p;}else ok=false;}if(ok&&p==(n-1)/2&&u==(n-1)%2)is=true;}
  if(is){++cand;continue;}++other;I low=0;for(int v=0;v<n;++v)for(int i=0;i<(int)adj[v].size();++i)for(int j=0;j<i;++j){int k=(d[v]+d[adj[v][i]]-2)*(d[v]+d[adj[v][j]]-2);require(k>0&&k<(int)root.size(),"line degree product");low+=root[k];}I gap=low-target(n);require(gap>0,"small tree counterexample");minGap=std::min(minGap,gap);
 }
 require(cand>0&&cand+other==words,"Pruefer census");std::cout<<"Pruefer n="<<n<<" PASS; words "<<words<<", extremal "<<cand<<", other "<<other<<", gap "<<minGap<<" / "<<S<<'\n';
}
int main(){small(6);small(7);single();for(int n=8;n<=17;++n)block(n,n);block(18,100);block(101,300);block(301,600);block(601,1200);block(1201,1999);std::cout<<"ALL EXACT FINITE CHECKS PASS\n";}
