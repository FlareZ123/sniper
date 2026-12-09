// Exact low-support lacunary census for PG(2,17) weighted double blocking.
// C++17, no external libraries. See accompanying mathematical reduction.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
constexpr int p=17, INF=17;
int inv[p], pw[p][17], mul[p][p];
using Perm = array<int,18>;
vector<Perm> perms;
void init(){
 for(int a=0;a<p;a++) for(int b=0;b<p;b++)mul[a][b]=a*b%p;
 for(int a=0;a<p;a++){pw[a][0]=1;for(int e=1;e<=16;e++)pw[a][e]=mul[a][pw[a][e-1]];if(a)inv[a]=pw[a][15];}
 for(int a=0;a<p;a++)for(int b=0;b<p;b++)for(int c=0;c<p;c++)for(int d=0;d<p;d++){
  if ((a?a:b?b:c?c:d)!=1 || (a*d-b*c)%p==0)continue;
  Perm t{};
  for(int x=0;x<=p;x++){
   int u=x==INF?a:(a*x+b)%p, v=x==INF?c:(c*x+d)%p;
   t[x]=v?mul[u][inv[v]]:INF;
  }
  perms.push_back(t);
 }
 assert(perms.size()==4896);
}
vector<uint32_t> representatives(int s){
 vector<bool> seen(1<<p);vector<uint32_t> reps;
 for(uint32_t M=0;M<(1u<<p);M++)if(__builtin_popcount(M)==s&&!seen[M]){
  reps.push_back(M);
  for(const auto&t:perms){uint32_t N=0;for(int x=0;x<p;x++)if(M>>x&1)N|=1u<<t[x];if(!(N>>INF&1))seen[N]=true;}
 }
 for(uint32_t M=0;M<(1u<<p);M++)if(__builtin_popcount(M)==s)assert(seen[M]);
 return reps;
}
struct Search{
 int s,d,l;vector<int>A,B;
 int factors[17][5][17]{};
 int L[17][17]{}, offset[17]{};
 array<int,17> e{};
 uint64_t leaves=0, survivors=0;
 Search(uint32_t M){
  for(int x=0;x<p;x++)(M>>x&1?A:B).push_back(x);
  s=A.size();l=B.size();d=12-s;assert(d>=0&&d<l);
  for(int i=0;i<s;i++)for(int a=0;a<5;a++)for(int j=0;j<l;j++)factors[i][a][j]=pw[(B[j]-A[i]+p)%p][a];
  // Monic R of degree d. R(X)-X^d interpolated on first d missing roots.
  for(int j=d;j<l;j++){
   int z=pw[B[j]][d];
   for(int i=0;i<d;i++){
    int v=1;for(int u=0;u<d;u++)if(u!=i)v=mul[v][mul[(B[j]-B[u]+p)%p][inv[(B[i]-B[u]+p)%p]]];
    L[j][i]=v; z=(z-mul[v][pw[B[i]][d]]+p)%p;
   }offset[j]=z;
  }
 }
 void visit(const array<int,17>& val){
  leaves++;
  for(int j=d;j<l;j++){
   int z=offset[j];for(int i=0;i<d;i++)z+=L[j][i]*val[i];
   if(z%p!=val[j])return;
  }
  survivors++;
  // Independent direct multiplication for every survivor.
  vector<int> F(1,1);array<int,6> hist{};
  for(int i=0;i<s;i++){
   int m=e[i]+1;hist[m]++;
   for(int a=0;a<m;a++){
    vector<int> G(F.size()+1);
    for(size_t j=0;j<F.size();j++){
     G[j]=(G[j]+(p-A[i])*F[j])%p;G[j+1]=(G[j+1]+F[j])%p;
    }F=G;
   }
  }
  assert(F.size()==29&&F.back()==1);
  for(int j=12;j<=16;j++)assert(F[j]==0);
  assert(s==9&&hist[3]==8&&hist[4]==1);
 }
 void dfs(int i,int remain,const array<int,17>&val){
  if(i==s){assert(remain==0);visit(val);return;}
  for(int a=max(0,remain-4*(s-i-1));a<=min(4,remain);a++){
   e[i]=a;array<int,17> next{};for(int j=0;j<l;j++)next[j]=mul[val[j]][factors[i][a][j]];
   dfs(i+1,remain-a,next);
  }
 }
};
int main(){
 init();for(int s=8;s<=9;s++){
  uint64_t leaves=0,survivors=0;auto reps=representatives(s);
  for(auto M:reps){Search x(M);array<int,17> v{};v.fill(1);x.dfs(0,28-s,v);leaves+=x.leaves;survivors+=x.survivors;}
  cout<<"s="<<s<<" orbits="<<reps.size()<<" tested="<<leaves<<" survivors="<<survivors<<endl;
  assert(reps.size()==17);
  if(s==8)assert(leaves==406980&&survivors==0);
  else assert(leaves==2987325&&survivors==9);
 }
}
