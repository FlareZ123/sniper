#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <random>
#include <vector>
using U=uint32_t;
int N=16,R,goal;
std::mt19937_64 rng;
long long nodes=0,sols=0,limit=1000000000;
int best=100;
std::array<U,32> row{};
using Options=std::array<std::vector<U>,32>;
int rank(std::array<U,32> a){std::array<U,32>b{};int k=0;for(int i=1;i<N;i++){U x=a[i]^a[0];while(x){int p=std::bit_width(x)-1;if(b[p])x^=b[p];else{b[p]=x;k++;break;}}}return k;}
bool dfs(U unassigned,const Options &o){++nodes;if(nodes%1000000==0){fprintf(stderr,"nodes=%lld sols=%lld best=%d\n",nodes,sols,best);if(nodes>=limit)exit(1);}if(!unassigned){sols++;int k=N-rank(row);if(k<best){best=k;printf("best=%d nodes=%lld sols=%lld\n",k,nodes,sols);for(int i=0;i<N;i++)printf("%04x ",row[i]);puts("");fflush(stdout);}return k<=goal;}int i=-1;unsigned sz=10000000;for(int j=0;j<N;j++)if(unassigned>>j&1){if(o[j].size()<sz){i=j;sz=o[j].size();}}if(sz==0)return false;auto p=o[i];std::shuffle(p.begin(),p.end(),rng);U rem=unassigned^(1u<<i);for(U x:p){row[i]=x;Options no;bool ok=true;for(int j=0;j<N;j++)if(rem>>j&1){bool b=x>>j&1;for(U y:o[j])if(bool(y>>i&1)==b)no[j].push_back(y);if(no[j].empty()){ok=false;break;}}if(ok&&dfs(rem,no))return true;}return false;}
int main(int argc,char**argv){N=atoi(argv[1]);R=atoi(argv[2]);goal=atoi(argv[3]);rng.seed(atoll(argv[4]));if(argc>5)limit=atoll(argv[5]);Options o;int s=R*(N+1)/2;for(U x=0;x<(1u<<N);x++)if(std::popcount(x)==R){int sum=0;for(int j=0;j<N;j++)if(x>>j&1)sum+=j+1;if(sum==s)for(int j=0;j<N;j++)if(!(x>>j&1))o[j].push_back(x);}for(int j=0;j<N;j++)printf("%zu ",o[j].size());puts("");fflush(stdout);bool ans=dfs((1u<<N)-1,o);printf("finished %d nodes=%lld sols=%lld best=%d\n",ans,nodes,sols,best);return 0;}
