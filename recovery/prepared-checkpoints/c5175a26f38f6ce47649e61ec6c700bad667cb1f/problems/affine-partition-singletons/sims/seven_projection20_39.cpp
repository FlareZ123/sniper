// Twenty distinct points on five rows, minus virtual points (0,0),(0,1),(eps,c),
// tested for seven uniform projections over F17 by bounded exact search.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
using Mask=unsigned __int128;
int mod(int a){a%=17;return a<0?a+17:a;}
int inv(int a){a=mod(a);for(int x=1;x<17;++x)if(a*x%17==1)return x;assert(false);return 0;}
int pop(Mask a){return __builtin_popcountll((uint64_t)a)+__builtin_popcountll((uint64_t)(a>>64));}
int first(Mask a){uint64_t x=(uint64_t)a;return x?__builtin_ctzll(x):64+__builtin_ctzll((uint64_t)(a>>64));}
int choose(int n,int k){if(n<k)return 0;int x=1;for(int i=1;i<=k;++i)x=x*(n-i+1)/i;return x;}
struct Profile{int c;std::array<int,5> y,n;};
struct Search{
 std::array<int,124> need{};
 std::array<Mask,124> columns{};
 std::array<std::array<int,8>,85> incidence{};
 std::vector<int> selected,answer;
 uint64_t nodes=0;
 bool dfs(Mask available,int left){
  ++nodes;
  if(!left){for(int n:need)assert(!n);answer=selected;return true;}
  if(pop(available)<left)return false;
  for(int r=119;r<124;++r)if(pop(available&columns[r])<need[r])return false;
  int best=-1,cost=1000;Mask candidates=0;
  for(int c=0;c<119;++c)if(need[c]){
   Mask a=available&columns[c];int n=pop(a);
   if(n<need[c])return false;
   int k=choose(n,need[c]);if(k<cost){best=c;cost=k;candidates=a;if(k==1)break;}
  }
  assert(best>=0);
  std::array<int,5> points{};int np=0;
  while(candidates){int p=first(candidates);candidates&=candidates-1;points[np++]=p;}
  const int wanted=need[best];
  for(int mask=1;mask<(1<<np);++mask)if(__builtin_popcount((unsigned)mask)==wanted){
   std::array<int,124> change{};std::array<int,32> touched{};int nt=0;Mask picked=0;bool okay=true;
   for(int i=0;i<np&&okay;++i)if(mask>>i&1){int p=points[i];picked|=Mask(1)<<p;
    for(int c:incidence[p]){if(!change[c])touched[nt++]=c;if(++change[c]>need[c]){okay=false;break;}}
   }
   if(!okay)continue;
   Mask next=available&~picked;
   for(int i=0;i<nt;++i){int c=touched[i];need[c]-=change[c];if(!need[c])next&=~columns[c];}
   for(int i=0;i<np;++i)if(mask>>i&1)selected.push_back(points[i]);
   if(dfs(next,left-wanted))return true;
   selected.resize(selected.size()-wanted);
   for(int i=0;i<nt;++i){int c=touched[i];need[c]+=change[c];}
  }
  return false;
 }
 bool run(const Profile&p,const std::array<int,7>&slope,int eps){
  need.fill(0);columns.fill(0);selected.clear();answer.clear();nodes=0;
  for(int j=0;j<7;++j)for(int z=0;z<17;++z)need[17*j+z]=1+(z==0)+(z==slope[j])+(z==mod(eps+p.c*slope[j]));
  for(int r=0;r<5;++r)need[119+r]=p.n[r];
  for(int r=0;r<5;++r)for(int x=0;x<17;++x){int point=17*r+x;
   for(int j=0;j<7;++j)incidence[point][j]=17*j+mod(x+slope[j]*p.y[r]);
   incidence[point][7]=119+r;for(int c:incidence[point])columns[c]|=Mask(1)<<point;
  }
  bool found=dfs((Mask(1)<<85)-1,20);
  if(found){
   assert(answer.size()==20);std::set<int> unique(answer.begin(),answer.end());assert(unique.size()==20);
   std::array<int,124> counts{};for(int point:answer)for(int c:incidence[point])++counts[c];
   for(int r=0;r<5;++r)assert(counts[119+r]==p.n[r]);
   for(int j=0;j<7;++j)for(int z=0;z<17;++z)assert(counts[17*j+z]==1+(z==0)+(z==slope[j])+(z==mod(eps+p.c*slope[j])));
  }
  return found;
 }
};

int main(){
 std::vector<Profile> profiles;int rowsets=0;
 for(int c=2;c<17;++c){std::vector<int> values;for(int a=2;a<17;++a)if(a!=c)values.push_back(a);
  for(int i=0;i<14;++i)for(int j=i+1;j<14;++j)for(int k=j+1;k<14;++k)
   for(int l=k+1;l<14;++l)for(int m=l+1;m<14;++m){
    ++rowsets;std::array<int,5> y={values[i],values[j],values[k],values[l],values[m]},n{};
    std::array<int,8> rows={0,1,c,y[0],y[1],y[2],y[3],y[4]};
    auto derivative=[&](int a){int p=1;for(int b:rows)if(a!=b)p=mod(p*(a-b));return p;};
    int d0=derivative(0);if(derivative(1)!=d0||derivative(c)!=d0)continue;
    int sum=0;for(int a=0;a<5;++a){n[a]=mod(-d0*inv(derivative(y[a])));sum+=n[a];}
    if(sum==20)profiles.push_back({c,y,n});
   }
 }
 assert(rowsets==30030&&profiles.size()==18);
 std::vector<std::array<int,7>> directionSets;
 std::set<std::array<int,7>> directionOrbits;
 for(int a=0;a<17;++a)for(int b=a+1;b<17;++b)for(int c=b+1;c<17;++c)
  for(int d=c+1;d<17;++d)for(int e=d+1;e<17;++e)
   for(int f=e+1;f<17;++f)for(int g=f+1;g<17;++g){
    std::array<int,7> s={a,b,c,d,e,f,g},best=s;directionSets.push_back(s);
    for(int u=1;u<17;++u){auto v=s;for(int&z:v)z=mod(u*z);std::sort(v.begin(),v.end());best=std::min(best,v);}directionOrbits.insert(best);
   }
 assert(directionSets.size()==19448&&directionOrbits.size()==1219);
 Search search;uint64_t cases=0,positive=0,totalNodes=0,maxNodes=0;
 for(int eps=0;eps<2;++eps){uint64_t localcases=0,localpositive=0;
  std::vector<std::array<int,7>> dirs=eps?directionSets:std::vector<std::array<int,7>>(directionOrbits.begin(),directionOrbits.end());
  for(const auto&p:profiles)for(const auto&s:dirs){
   ++cases;++localcases;bool found=search.run(p,s,eps);totalNodes+=search.nodes;maxNodes=std::max(maxNodes,search.nodes);
   if(found){++positive;++localpositive;std::cout<<"WITNESS eps="<<eps<<" c="<<p.c<<" rows=";for(int a:p.y)std::cout<<a<<",";std::cout<<" counts=";for(int n:p.n)std::cout<<n<<",";std::cout<<" slopes=";for(int t:s)std::cout<<t<<",";std::cout<<" points=";for(int point:search.answer)std::cout<<"("<<point%17<<","<<p.y[point/17]<<")";std::cout<<"\n";}
  }
  std::cout<<"TYPE eps="<<eps<<" cases="<<localcases<<" positive="<<localpositive<<"\n";
 }
 assert(cases==372006&&positive==0);
 std::cout<<"COMPLETE rowsets="<<rowsets<<" profiles="<<profiles.size()<<" directionsets="<<directionSets.size()<<" direction_orbits="<<directionOrbits.size()<<" cases="<<cases<<" positive="<<positive<<" total_nodes="<<totalNodes<<" max_nodes="<<maxNodes<<"\n";
}
