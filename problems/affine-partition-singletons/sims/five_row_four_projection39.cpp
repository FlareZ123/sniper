// Exact classification of seventeen points on five rows with four uniform
// projections over F17, plus the 5-by-5/top-five scalar-list bound.
// Default: the complete classification. --witness: stop at a local witness.
// A local witness is not an affine-partition construction.
#include <array>
#include <cstdint>
#include <iostream>
#include <vector>
#include <algorithm>

using Mask=unsigned __int128;
int mod(int a){a%=17;return a<0?a+17:a;}
int inv(int a){a=mod(a);for(int x=1;x<17;++x)if(a*x%17==1)return x;return 0;}
int pop(Mask a){return __builtin_popcountll((uint64_t)a)+__builtin_popcountll((uint64_t)(a>>64));}
int first(Mask a){uint64_t lo=(uint64_t)a;return lo?__builtin_ctzll(lo):64+__builtin_ctzll((uint64_t)(a>>64));}
struct Profile{std::array<int,5> y,m;};
struct Search{
 std::array<int,5> y,need;
 std::array<int,4> slope;
 std::array<Mask,85> conflict,cover;
 std::array<Mask,68> column;
 std::array<Mask,5> row;
 std::vector<int> selected,answer;
 uint64_t nodes=0;
 bool dfs(Mask available,Mask used,int left){
  ++nodes;
  if(!left){answer=selected;return true;}
  if(pop(available)<left)return false;
  for(int r=0;r<5;++r)if(pop(available&row[r])<need[r])return false;
  int chosen=-1,best=86;Mask candidates=0;
  for(int c=0;c<68;++c)if(!(used&(Mask(1)<<c))){
   Mask a=available&column[c];int n=pop(a);
   if(!n)return false;
   if(n<best){best=n;chosen=c;candidates=a;if(n==1)break;}
  }
  if(chosen<0)return false;
  while(candidates){int p=first(candidates);candidates&=candidates-1;int r=p/17;
   if(!need[r])continue;
   --need[r];Mask next=available&~conflict[p];if(!need[r])next&=~row[r];
   selected.push_back(p);
   if(dfs(next,used|cover[p],left-1))return true;
   selected.pop_back();++need[r];
  }
  return false;
 }
 bool run(const Profile&p,int u,int v){
  y=p.y;need=p.m;slope={0,1,u,v};column.fill(0);row.fill(0);conflict.fill(0);cover.fill(0);selected.clear();answer.clear();nodes=0;
  for(int r=0;r<5;++r)for(int x=0;x<17;++x){int point=17*r+x;row[r]|=Mask(1)<<point;
   for(int j=0;j<4;++j){int c=17*j+mod(x+slope[j]*y[r]);column[c]|=Mask(1)<<point;cover[point]|=Mask(1)<<c;}}
  for(int pnt=0;pnt<85;++pnt)for(int c=0;c<68;++c)if(cover[pnt]&(Mask(1)<<c))conflict[pnt]|=column[c];
  // Translating x preserves every constraint. Each row is nonempty, so force
  // one point of a minimum-cardinality row to have x=0 without loss.
  int anchor=std::min_element(need.begin(),need.end())-need.begin();int pnt=anchor*17;
  --need[anchor];selected.push_back(pnt);Mask available=((Mask(1)<<85)-1)&~conflict[pnt];if(!need[anchor])available&=~row[anchor];
  bool found=dfs(available,cover[pnt],16);
  if(found){
   std::array<int,5> counts{};Mask all=0;
   if(answer.size()!=17)throw 1;
   for(int a:answer){if(all&cover[a])throw 2;all|=cover[a];++counts[a/17];}
   if(counts!=p.m||pop(all)!=68)throw 3;
  }
  return found;
 }
};
int main(int argc,char**argv){
 const bool all=!(argc>1 && std::string(argv[1])=="--witness");
 std::vector<Profile> profiles;
 for(int a=2;a<17;++a)for(int b=a+1;b<17;++b)for(int c=b+1;c<17;++c){
  std::array<int,5> y={0,1,a,b,c},w{};
  for(int i=0;i<5;++i){int d=1;for(int j=0;j<5;++j)if(i!=j)d=mod(d*(y[i]-y[j]));w[i]=inv(d);}
  for(int k=1;k<17;++k){std::array<int,5> m{};int total=0;for(int i=0;i<5;++i){m[i]=mod(k*w[i]);total+=m[i];}if(total==17)profiles.push_back({y,m});}
 }
 if(profiles.size()!=220)throw 4;
 uint64_t cases=0,totalNodes=0,maxNodes=0,positive=0;
 std::array<std::array<int,17>,17> directionCounts{};
 Search s;
 for(size_t p=0;p<profiles.size();++p)for(int u=2;u<17;++u)for(int v=u+1;v<17;++v){
  ++cases;bool found=s.run(profiles[p],u,v);totalNodes+=s.nodes;maxNodes=std::max(maxNodes,s.nodes);
  if(found){
   ++positive;++directionCounts[u][v];
   if(all)continue;
   std::cout<<"WITNESS profile="<<p<<" slopes=0,1,"<<u<<","<<v<<" cases="<<cases<<" nodes="<<totalNodes<<"\nrows:";
   for(int x:profiles[p].y)std::cout<<" "<<x;
   std::cout<<"\ncounts:";
   for(int x:profiles[p].m)std::cout<<" "<<x;
   std::cout<<"\npoints:";for(int x:s.answer)std::cout<<" ("<<x%17<<","<<profiles[p].y[x/17]<<")";std::cout<<"\n";return 0;
  }
 }
 std::cout<<"COMPLETE profiles="<<profiles.size()<<" cases="<<cases<<" positive="<<positive<<" total_nodes="<<totalNodes<<" max_nodes="<<maxNodes<<"\n";
 if(cases!=23100||positive!=420)throw 5;
 int positiveSets=0;
 for(int u=2;u<17;++u)for(int v=u+1;v<17;++v)
  if(directionCounts[u][v]){++positiveSets;std::cout<<"POSITIVE "<<u<<","<<v<<":"<<directionCounts[u][v]<<"\n";}
 if(positiveSets!=27)throw 6;
 // Fix the four uniform directions as {infinity,0,1,c}. For each prospective
 // supporting-row direction w, the projectivity
 // z -> (1-w)z/(z-w) sends w,0,1 to infinity,0,1.
 int maximumAllowed=0;
 for(int c=2;c<17;++c){int count=0;std::cout<<"ALLOWED c="<<c<<" rows=";
  for(int w=2;w<17;++w)if(w!=c){
   int u=mod(1-w),v=mod(c*(1-w)*inv(c-w));if(u>v)std::swap(u,v);
   if(u<2||v<2||u==v)throw 7;
   if(directionCounts[u][v]){++count;std::cout<<w<<",";}
  }
  maximumAllowed=std::max(maximumAllowed,count);std::cout<<" count="<<count<<"\n";
 }
 if(maximumAllowed!=6)throw 8;
 // Three distinct affine evaluations can be normalized to x,y,x+y.
 // Independent translations and common scaling give A={0,1,a,b,c},
 // B={0,d,e,f,g}; sets with fewer than five values may be padded.
 uint64_t grids=0;int maximum=0;
 for(int a=2;a<17;++a)for(int b=a+1;b<17;++b)for(int c=b+1;c<17;++c)
  for(int d=1;d<17;++d)for(int e=d+1;e<17;++e)
   for(int f=e+1;f<17;++f)for(int g=f+1;g<17;++g){
    std::array<int,5>A={0,1,a,b,c},B={0,d,e,f,g};std::array<int,17>conv{};
    for(int x:A)for(int y:B)++conv[mod(x+y)];
    std::sort(conv.begin(),conv.end(),std::greater<int>());int top=0;
    for(int i=0;i<5;++i)top+=conv[i];
    maximum=std::max(maximum,top);++grids;
   }
 if(grids!=828100||maximum!=19)throw 9;
 std::cout<<"SCALAR grids="<<grids<<" max_top_five="<<maximum<<"\n";
 std::cout<<"PASS positive_direction_sets="<<positiveSets<<" max_allowed_row_directions="<<maximumAllowed<<"\n";
}
