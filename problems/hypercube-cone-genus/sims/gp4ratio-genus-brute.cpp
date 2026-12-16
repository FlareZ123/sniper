// Independent direct rotation and face-cover check for GP(4m,m), m=1,2,3.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using U=uint32_t;
// Exact bounded set-cover search, branching on an uncovered vertex.
bool cover(const vector<U>&f,U remaining,int budget){
 if(!remaining)return true;if(!budget)return false;
 int v=__builtin_ctz(remaining);for(U x:f)if(x>>v&1)if(cover(f,remaining&~x,budget-1))return true;
 return false;
}
void run(int m){
 int n=4*m,N=2*n,D=3*N;
 vector<array<int,3>> adj(N);
 for(int i=0;i<n;i++){adj[i]={(i+n-1)%n,(i+1)%n,n+i};adj[n+i]={n+(i+n-m)%n,n+(i+m)%n,i};}
 array<array<int,2>,72> next{};
 for(int v=0;v<N;v++)for(int t=0;t<3;t++)for(int z=0;z<2;z++){
  int w=adj[v][(t+1+z)%3],j=find(adj[w].begin(),adj[w].end(),v)-adj[w].begin();assert(j<3);next[3*v+t][z]=3*w+j;
 }
 int bestF=-1,bestS=-100;uint64_t total=0;U all=(1u<<N)-1;
 vector<U> f;f.reserve(N);
 // Reversing every rotation reverses all face walks and preserves cover number.
 for(U bits=0;bits<(1u<<(N-1));bits++){
  U z=bits<<1;array<uint8_t,72> seen{};f.clear();
  for(int x=0;x<D;x++)if(!seen[x]){U mask=0;int y=x;do{assert(!seen[y]);seen[y]=1;int v=y/3;mask|=1u<<v;y=next[y][z>>v&1];}while(y!=x);f.push_back(mask);}
  int F=f.size();bestF=max(bestF,F);
  for(int t=1;F-2*t>bestS;t++)if(cover(f,all,t)){bestS=F-2*t;break;}
  total++;
 }
 assert(bestF==(m==1?6:10)&&bestS==2*m);
 cout<<"m="<<m<<" checked="<<total<<" F="<<bestF<<" S="<<bestS<<"\n"<<flush;
}
int main(){for(int m=1;m<=3;m++)run(m);}
