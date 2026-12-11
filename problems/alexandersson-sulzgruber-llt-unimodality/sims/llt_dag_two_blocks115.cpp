#include <array>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <vector>
#include <random>
#include <unordered_map>
#include <algorithm>
using U=uint64_t;
using Poly=std::array<U,32>;
struct Search{
 int n,m,mask; int choose[33][33]{}; std::unordered_map<unsigned,Poly> cache;
 std::vector<std::vector<int>> bysize; std::vector<int> validB;
 Search(int n_):n(n_),m(n*(n-1)/2),mask((1<<n)-1),bysize(n+1){
  for(int i=0;i<33;i++){choose[i][0]=choose[i][i]=1;for(int j=1;j<i;j++)choose[i][j]=choose[i-1][j-1]+choose[i-1][j];}
  for(int b=1;b<mask;b++)bysize[__builtin_popcount(b)].push_back(b);
  cache.reserve(20000);
 }
 const Poly& get(unsigned code,int c){
  unsigned key=(code<<5)|c;auto it=cache.find(key);if(it!=cache.end())return it->second;
  Poly p{};for(int j=0;j<=c;j++)p[j]=choose[c][j];int deg=c;
  for(int d=2;d<n;d++)for(int k=0;k<int((code>>(3*(d-2)))&7);k++){
   Poly tmp{};for(int j=0;j<=deg;j++)for(int l=0;l<d;l++)tmp[j+l]+=p[j]*choose[d][l+1];p=tmp;deg+=d-1;
  }
  return cache.emplace(key,p).first->second;
 }
 bool check(const int *par){
  int sources=0; for(int v=0;v<n;v++)if(!par[v])sources|=1<<v;
  if(__builtin_popcount(sources)>2)return false;
  Poly sums[9]{};int degs[9]{};
  for(int b=1;b<mask;b++){
   int a=mask^b;if((sources&a)&&__builtin_popcount(sources&a)>1)continue;if((sources&b)&&__builtin_popcount(sources&b)>1)continue;
   int r1=__builtin_ctz(a),r2=__builtin_ctz(b),cross=0,deg=0;unsigned code=0;bool ok=true;
   for(int v=1;v<n;v++){
    bool inB=b>>v&1;int d=__builtin_popcount(par[v]&(inB?b:a));
    if(v!=r1&&v!=r2){if(!d){ok=false;break;}if(d>=2)code+=1u<<(3*(d-2));deg+=d-1;}
    if(inB)cross+=__builtin_popcount(par[v]&a);
   }
   if(!ok)continue;
   deg+=cross;int sz=__builtin_popcount(b);const auto& p=get(code,cross);degs[sz]=std::max(degs[sz],deg);for(int j=0;j<=deg;j++)sums[sz][j]+=p[j];
  }
  for(int sz=1;sz<n;sz++){
   bool down=false;auto& p=sums[sz];for(int j=1;j<=degs[sz];j++){
    if(p[j]<p[j-1])down=true;else if(down&&p[j]>p[j-1]){
      printf("FOUND n=%d alpha=(%d,%d) parents:",n,n-sz,sz);for(int v=0;v<n;v++)printf(" %d",par[v]);printf("\nNormalized coeffs:");for(int l=0;l<=degs[sz];l++)printf(" %llu",(unsigned long long)p[l]);puts("");fflush(stdout);return true;
    }
   }
  }
  return false;
 }
 void decode(U g,int* par){par[0]=0;for(int v=1;v<n;v++){par[v]=g&((1u<<v)-1);g>>=v;}}
};
int main(int argc,char**argv){int n=atoi(argv[1]);Search s(n);U lo=std::strtoull(argv[2],nullptr,10),hi=std::strtoull(argv[3],nullptr,10);int par[9]{};if(argc>4){std::mt19937_64 rng(lo);for(U i=0;i<hi;i++){auto g=rng()&((1ULL<<s.m)-1);s.decode(g,par);if(s.check(par)){printf("random seed=%llu i=%llu graph=%llu\n",(unsigned long long)lo,(unsigned long long)i,(unsigned long long)g);return 1;}}}else{for(U g=lo;g<hi;g++){s.decode(g,par);if(s.check(par)){printf("graph=%llu\n",(unsigned long long)g);return 1;}}}printf("no witness n=%d in requested range %llu..%llu; cache=%zu\n",n,(unsigned long long)lo,(unsigned long long)hi,s.cache.size());}
