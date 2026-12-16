// Exact projected-cubic and signed-profile certificate for the GF(11) residue-three obstruction.
// Build: g++ -O3 -std=c++17 residue_three83.cpp -o residue_three83 && ./residue_three83
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdio>
#include <set>
#include <vector>
using namespace std;
constexpr int p=11, N2=1331, N3=14641;
int m(int x){ x%=p;return x<0?x+p:x; }
using F=array<int,p>;
struct Profile { F f{}; array<int,3> hi{}; int pairs=0; };
int powers[p][11];
F vals[N3];
Profile profile(F f){Profile r;r.f=f;for(int x=0;x<p;x++){r.pairs+=f[x]*(f[x]-1)/2;for(int j=0;j<3;j++)r.hi[j]=m(r.hi[j]+f[x]*powers[x][7+j]);}return r;}
int id(F c,int d){int r=0;for(int i=d;i>=0;i--)r=p*r+m(c[i]);return r;}
int main(){
 for(int x=0;x<p;x++){powers[x][0]=1;for(int j=1;j<=10;j++)powers[x][j]=m(powers[x][j-1]*x);}
 for(int i=0;i<N3;i++)for(int t=0;t<p;t++) vals[i][t]=m(i%p+(i/p%p)*t+(i/121%p)*t*t+(i/1331)*t*t*t);
 // Signed mass 11k, range [-3,7], total negative magnitude at most three.
 for(auto [b,k]:vector<pair<int,int>>{{1,4},{2,1},{2,2},{3,1},{4,1}}){int n=1;for(int j=0;j<b;j++)n*=p;int count=0;
  for(int i=0;i<n;i++){int sum=0,neg=0;for(int f:vals[i]){if(f>7)f-=11;sum+=f;neg+=max(0,-f);}if(sum==11*k&&neg<=3){assert(i==k);count++;}}
  assert(count==1);}
 puts("signed profiles: unique constant in all five required cases");
 bool split[p][p]={};Profile roots[p][p];
 for(int x=0;x<p;x++)for(int y=x;y<p;y++){int z=m(-x-y);if(z<y)continue;int B=m(x*y+x*z+y*z),C=m(-x*y*z);F f{};f[x]++;f[y]++;f[z]++;assert(!split[B][C]||roots[B][C].f==f);split[B][C]=1;roots[B][C]=profile(f);}
 // Every triple of affine functions with zero sum gives a depressed cubic;
 // record their polynomial coefficient IDs (not just evaluation multisets).
 set<pair<int,int>> affine;
 for(int ai=0;ai<121;ai++)for(int bi=0;bi<121;bi++){
  F a{},b{},c{},B{},C{};a[0]=ai%p;a[1]=ai/p;b[0]=bi%p;b[1]=bi/p;for(int j=0;j<2;j++)c[j]=m(-a[j]-b[j]);
  for(int i=0;i<2;i++)for(int j=0;j<2;j++){B[i+j]+=a[i]*b[j]+a[i]*c[j]+b[i]*c[j];for(int k=0;k<2;k++)C[i+j+k]-=a[i]*b[j]*c[k];}
  affine.emplace(id(B,2),id(C,3));
 }
 assert(affine.size()==2501);
 // For each field depressed cubic, all mass-14 profiles whose moments
 // through degree six equal its three formal roots (in a splitting field).
 vector<Profile> rich[p][p];int localCount=0;
 for(int B=0;B<p;B++)for(int C=0;C<p;C++){
  int S[7]={3,0,m(-2*B),m(-3*C)};for(int j=4;j<=6;j++)S[j]=m(-B*S[j-2]-C*S[j-3]);
  F high{};for(int x=0;x<p;x++){for(int j=0;j<=6;j++)high[x]-=S[j]*powers[x][10-j];high[x]=m(high[x]);}
  for(int i=0;i<N3;i++){F f{};int mass=0;bool ok=true;for(int x=0;x<p;x++){f[x]=m(high[x]+vals[i][x]);if(f[x]>7){ok=false;break;}mass+=f[x];}if(!ok||mass!=14)continue;rich[B][C].push_back(profile(f));localCount++;}
 }
 printf("local moment profiles: %d\n",localCount);
 long long count[12]={},localFamilies=0,combos=0,survivors=0,counts44=0,counts52=0;
 for(int b=0;b<N2;b++)for(int c=0;c<N3;c++){
  int n=0,L=0;vector<int> lights,richs;for(int t=0;t<p;t++){int B=vals[b][t],C=vals[c][t];if(split[B][C]){n++;lights.push_back(t);L+=roots[B][C].pairs;}else richs.push_back(t);}
  count[n]++;if(n<7)continue;
  if(n==11){assert(affine.count({b,c}));continue;}
  assert(n==7);assert(!affine.count({b,c}));
  bool ok=true;for(int t:richs)if(rich[vals[b][t]][vals[c][t]].empty())ok=false;if(!ok)continue;localFamilies++;
  array<int,6> target{};for(int t:lights){int k=0;for(int j=0;j<3;j++)for(int a=0;a<3-j;a++)target[k++]-=powers[t][a]*roots[vals[b][t]][vals[c][t]].hi[j];}for(int &x:target)x=m(x);
  auto dfs=[&](auto&& self,int i,array<int,6> s,int R)->void{
   if(i==4){combos++;for(int &x:s)x=m(x);if(s!=target)return;survivors++;assert(L==7);assert(R==44||R==52);if(R==44)counts44++;else counts52++;return;}
   int t=richs[i];for(auto &f:rich[vals[b][t]][vals[c][t]]){auto z=s;int k=0;for(int j=0;j<3;j++)for(int a=0;a<3-j;a++)z[k++]+=powers[t][a]*f.hi[j];self(self,i+1,z,R+f.pairs);}
  };dfs(dfs,0,{},0);
 }
 long long expected[12]={1281595,4361665,5377350,4560050,2621850,990825,244310,47025,0,0,0,2501};
 for(int n=0;n<12;n++){assert(count[n]==expected[n]);printf("split fibers %d: %lld\n",n,count[n]);}
 assert(localFamilies==5225&&combos==6325&&survivors==2750&&counts44==550&&counts52==2200);
 printf("nonsplit families locally feasible %lld, global combinations %lld, survivors %lld (L=7, R=44: %lld, R=52: %lld)\n",localFamilies,combos,survivors,counts44,counts52);
 // Aggregate pair bound: m nonsplit directions, d identical pairs among
 // split affine trajectories. 7m+7d <= 21, R <= 52m+15(12-m)+3d.
 for(int m=0;m<=3;m++)for(int d=0;d<=3-m;d++)assert(52*m+15*(12-m)+3*d<=291);
 puts("PASS residue-three certificate");
}
