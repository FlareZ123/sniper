// Exact slice test, including all 560 triples of nonaxis clean directions.
// Compile g++ -O3 -std=c++17 -fopenmp ...; stdin from DirtyCycleTablesAgent28.py.
#include <bits/stdc++.h>
using namespace std;using W=uint64_t;int bc[18][18];
using Triple=array<int,3>;using Slice=vector<int>;using Marg=array<int,17>;
struct Solver{
 int cap[5][17]{},pr[289][5]{};Slice chosen;vector<Slice>solutions;W nodes=0;bool first;
 Solver(Triple d,const Marg&y,const Marg&z,bool stop):first(stop){
  for(int u=0;u<17;u++){cap[0][u]=y[u];cap[1][u]=z[u];for(int j=2;j<5;j++)cap[j][u]=1;}
  for(int p=0;p<289;p++){int y=p/17,z=p%17;pr[p][0]=y;pr[p][1]=z;for(int j=2;j<5;j++)pr[p][j]=(y+d[j-2]*z)%17;}
 }
 bool dfs(int left){nodes++;if(!left){for(auto&r:cap)for(int v:r)assert(!v);auto a=chosen;sort(a.begin(),a.end());assert(a.size()==17&&adjacent_find(a.begin(),a.end())==a.end());solutions.push_back(a);return first;}
  int avail[5][17][17],sz[5][17]{};
  for(int p=0;p<289;p++){bool ok=true;for(int j=0;j<5;j++)if(!cap[j][pr[p][j]])ok=false;if(ok)for(int j=0;j<5;j++){int u=pr[p][j];avail[j][u][sz[j][u]++]=p;}}
  int bj=-1,bv=-1,best=INT_MAX;
  for(int j=0;j<5;j++)for(int v=0;v<17;v++)if(cap[j][v]){int k=cap[j][v],l=sz[j][v];assert(l<=17);if(l<k)return false;if(bc[l][k]<best){best=bc[l][k];bj=j;bv=v;}}assert(bj>=0);
  int k=cap[bj][bv],s=sz[bj][bv];auto*cells=avail[bj][bv];
  auto rec=[&](auto&&self,int at,int need)->bool{
   if(!need)return dfs(left-k);
   for(int i=at;i+need<=s;i++){int p=cells[i];bool ok=true;for(int j=0;j<5;j++)if(!cap[j][pr[p][j]])ok=false;if(!ok)continue;
    for(int j=0;j<5;j++)cap[j][pr[p][j]]--;chosen.push_back(p);bool done=self(self,i+1,need-1);chosen.pop_back();for(int j=0;j<5;j++)cap[j][pr[p][j]]++;if(done)return true;}
   return false;};return rec(rec,0,k);
 }
};
void init(){for(int i=0;i<18;i++)for(int j=0;j<=i;j++)bc[i][j]=(j==0?1:bc[i-1][j-1]+bc[i-1][j]);}
#ifndef DIRTY_SLICE_LIBRARY
int main(){init();int n;cin>>n;assert(n==13);vector<Triple>ds;for(int i=1;i<17;i++)for(int j=i+1;j<17;j++)for(int k=j+1;k<17;k++)ds.push_back({i,j,k});
 for(int ci=0;ci<n;ci++){int b,c;cin>>b>>c;array<Marg,13>Y,Z;array<int,13>X;
  for(int i=0;i<13;i++){cin>>X[i];for(int&v:Y[i])cin>>v;for(int&v:Z[i])cin>>v;assert(accumulate(Y[i].begin(),Y[i].end(),0)==17);assert(accumulate(Z[i].begin(),Z[i].end(),0)==17);}
  vector<int>ord(13);iota(ord.begin(),ord.end(),0);
  auto score=[&](int i){int z=0;for(int v:Y[i])z+=v*v;for(int v:Z[i])z+=v*v;return z;};sort(ord.begin(),ord.end(),[&](int i,int j){return score(i)>score(j);});
  W nodes=0;int good=0;
  #pragma omp parallel for schedule(dynamic) reduction(+:nodes,good)
  for(int j=0;j<(int)ds.size();j++){bool ok=true;for(int i:ord){Solver s(ds[j],Y[i],Z[i],true);s.dfs(17);nodes+=s.nodes;if(s.solutions.empty()){ok=false;break;}}good+=ok;}
  cout<<"CASE "<<ci<<" "<<b<<" "<<c<<" good "<<good<<" nodes "<<nodes<<endl;assert(!good);
 }
}
#endif
