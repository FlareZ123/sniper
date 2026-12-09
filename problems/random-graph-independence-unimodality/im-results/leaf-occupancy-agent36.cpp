// Exact directed-rounding PGW hard-core occupancy certificate.
// Input: N depth T_num T_den D S; then two lists of D+1 integer lower
// Poisson masses at the lower and upper endpoints. See companion Python.
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using U=uint64_t;
using V=std::vector<U>;
int main(){
 int N,depth,D; U tn,td,S;
 if(!(std::cin>>N>>depth>>tn>>td>>D>>S)) return 1;
 assert(N>=1 && N<=10000 && depth>=2 && depth%2==0 && D>=0);
 assert(S>0 && S<=1000000000ULL && tn>0 && td>0 && tn<=1000000 && td<=1000000);
 V mass[2]={V(D+1),V(D+1)};
 for(auto& row:mass){U sum=0; for(auto& x:row){std::cin>>x;assert(x<=S);sum+=x;}assert(sum<=S);}
 V dist(N+1);dist[0]=S;
 // Omitted mass is moved to the appropriate extreme, preserving
 // stochastic upper/lower domination. Product sums never exceed S^2.
 for(int it=0;it<depth;++it){
  bool lower=(it%2==1); int extreme=lower?0:N;
  V y(N+1),out(N+1); y[N]=S;
  std::vector<std::pair<int,U>> active;
  for(int j=0;j<=N;++j)if(dist[j])active.emplace_back(j,dist[j]);
  std::vector<int> dest(N+1);
  for(int i=0;i<=N;++i){U num=tn*U(i)*N,den=td*U(N)+tn*U(i);dest[i]=(num+(lower?0:den-1))/den;assert(dest[i]<=N);}
  for(int d=0;d<=D;++d){
   for(int i=0;i<=N;++i)out[dest[i]]+=mass[lower?1:0][d]*y[i];
   if(d==D)break;
   V next(N+1);
   for(int i=0;i<=N;++i) if(y[i]) for(auto [j,w]:active){
    int k=(i*(N-j)+(lower?0:N-1))/N;
    next[k]+=y[i]*w;
   }
   U sum=0;for(auto& x:next){x/=S;sum+=x;}assert(sum<=S);next[extreme]+=S-sum;y.swap(next);
  }
  U sum=0;for(auto& x:out){x/=S;sum+=x;}assert(sum<=S);out[extreme]+=S-sum;dist.swap(out);
 }
 U weighted=0;for(int i=0;i<=N;++i)weighted+=U(i)*dist[i];
 std::cout<<weighted<<" "<<U(N)*S<<"\n";
}
