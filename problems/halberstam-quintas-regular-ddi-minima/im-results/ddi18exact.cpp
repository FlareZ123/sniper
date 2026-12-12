#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
using U=uint32_t;
int n=18,r=6; constexpr int D=5; U ALL,adj[20],allow[20]; int deg[20],ar[10]={1,2,3,4,5,7,8,9,10,11},def[10],rownum[20]; uint64_t nodes=0,matrices=0,leaves=0,ddi=0,prune=0,farprune=0,shortprune=0;
void add(int a,int b){adj[a]|=1u<<b;adj[b]|=1u<<a;deg[a]++;deg[b]++;}void del(int a,int b){adj[a]^=1u<<b;adj[b]^=1u<<a;deg[a]--;deg[b]--;}
U expand(U x){U s=0;while(x){int i=__builtin_ctz(x);x&=x-1;s|=adj[i];}return s;}
bool twins(int a,int b){return adj[a]==adj[b]||(adj[a]|(1u<<a))==(adj[b]|(1u<<b));}
// All bounds are necessary for any completion, using only existing edges.
bool possible(int done){U b2[20],can[20],free=0;int bcnt[20],eligible=0;for(int i=0;i<n;i++)if(deg[i]<D)free|=1u<<i;
 for(int i=0;i<n;i++){b2[i]=expand(adj[i])|adj[i]|(1u<<i);bcnt[i]=__builtin_popcount(b2[i]);if(bcnt[i]<=n-D-1)eligible++;}
 // c2=1 would give the sole distance-2 vertex the same neighborhood as the center.
 if(eligible< D+2){prune++;return false;}
 if(done<5)return true;
 // A future edge must use unsaturated endpoints, and completed side rows are fixed.
 for(int i=0;i<n;i++)can[i]=deg[i]==D?0:allow[i]&free&~adj[i];
 U far[20]={};int total=0;
 for(int i=0;i<n;i++)if(bcnt[i]<=n-D-1){U c=ALL&~b2[i]&~expand(b2[i]);c&=~((1u<<(i+1))-1);while(c){int j=__builtin_ctz(c);c&=c-1;if(bcnt[j]>n-D-1)continue;
  if(__builtin_popcount(can[i]&~b2[j])<D-deg[i]||__builtin_popcount(can[j]&~b2[i])<D-deg[j])continue;
  far[i]|=1u<<j;far[j]|=1u<<i;
 }}
 int hist[20]={};for(int i=0;i<n;i++){if(far[i])total++;else hist[std::max(2,bcnt[i]-D-1)]++;}if(total<D+2){farprune++;return false;}
 int s=0;for(int a=n-D-1;a>=2;a--){s+=hist[a];if(s>n-D-a){shortprune++;return false;}}
 return true;
}
void test(){leaves++;for(int i=0;i<n;i++)for(int j=0;j<i;j++)if(twins(i,j))return;uint64_t codes[20];for(int i=0;i<n;i++){U seen=1u<<i,cur=seen;uint64_t code=0;while(seen!=ALL){cur=expand(cur)&~seen;if(!cur)return;seen|=cur;code=(code<<5)|__builtin_popcount(cur);}for(int j=0;j<i;j++)if(codes[j]==code)return;codes[i]=code;}ddi++;printf("WITNESS n=%d\n",n);for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(adj[i]>>j&1)printf("%d %d\n",i,j);fflush(stdout);exit(0);}
// Residual graph on the r columns: exhaustive labeled degree completions.
void internal(int i,int lower){while(i<n&&deg[i]==D){i++;lower=i+1;}if(i==n){test();return;}if(deg[i]+n-lower<D)return;for(int j=lower;j<n;j++)if(deg[j]<D){add(i,j);internal(i,j+1);del(i,j);}}
void matrix(int i);
void pick(int i,int j,int need){if(!need){matrix(i+1);return;}if(j==n||n-j<need)return;int p=j+1;U mask=adj[j]&4095;while(p<n&&(adj[p]&4095)==mask)p++;int limit=deg[j]==D?0:std::min(p-j,need);for(int k=0;k<=limit;k++){if(k)add(ar[i],j+k-1);pick(i,p,need-k);}for(int k=0;k<limit;k++)del(ar[i],j+k);}
void matrix(int i){nodes++;if(i>0)for(int j=0;j+1<i;j++)if(twins(ar[i-1],ar[j]))return;if(i>=4 && !possible(i))return;if(i==10){if((expand(adj[0])&~4095u)==(expand(adj[6])&~4095u))return;matrices++;int sum=0;for(int j=12;j<n;j++){if(D-deg[j]>r-1)return;sum+=D-deg[j];}if(sum&1)return;internal(12,13);return;}int avail=0;for(int j=12;j<n;j++)if(deg[j]<D)avail++;if(def[i]>avail)return;pick(i,12,def[i]);}
std::vector<std::pair<int,int>> pairs; std::vector<std::vector<std::pair<int,int>>> bases;
void basegraphs(){for(int i=0;i<D;i++)for(int j=i+1;j<D;j++)pairs.emplace_back(i,j);for(int mask=0;mask<(1<<pairs.size());mask++){int degrees[5]={};for(int k=0;k<(int)pairs.size();k++)if(mask>>k&1){auto[a,b]=pairs[k];degrees[a]++;degrees[b]++;}bool ok=true;for(int i=0;i<D;i++)if(degrees[i]>=D-1||D-1-degrees[i]>r)ok=false;if(!ok)continue;std::array<int,5> perm{0,1,2,3,4};do{int m=0;for(int k=0;k<(int)pairs.size();k++)if(mask>>k&1){auto[a,b]=pairs[k];a=perm[a];b=perm[b];if(a>b)std::swap(a,b);int kk=std::find(pairs.begin(),pairs.end(),std::make_pair(a,b))-pairs.begin();m|=1<<kk;}if(m<mask){ok=false;break;}}while(std::next_permutation(perm.begin(),perm.end()));if(ok){std::vector<std::pair<int,int>> v;for(int k=0;k<(int)pairs.size();k++)if(mask>>k&1)v.push_back(pairs[k]);bases.push_back(v);}}}
int main(int argc,char**argv){n=argc>1?atoi(argv[1]):18;if(n<14||n>18||n%2)return 2;r=n-12;ALL=(1u<<n)-1;basegraphs();fprintf(stderr,"n%d basegraphs=%zu\n",n,bases.size());for(int i=0;i<n;i++){allow[i]=0;for(int j=0;j<n;j++)if(i!=j&&i!=0&&i!=6&&j!=0&&j!=6&&(i>=12||j>=12))allow[i]|=1u<<j;}
 int lo=argc>2?atoi(argv[2]):0,hi=argc>3?atoi(argv[3]):bases.size();int blo=argc>4?atoi(argv[4]):0,bhi=argc>5?atoi(argv[5]):bases.size();for(int a=lo;a<hi;a++)for(int b=std::max(a,blo);b<bhi;b++){std::fill(adj,adj+n,0);std::fill(deg,deg+n,0);for(int i=1;i<=5;i++)add(0,i);for(int i=7;i<=11;i++)add(6,i);for(auto[x,y]:bases[a])add(x+1,y+1);for(auto[x,y]:bases[b])add(x+7,y+7);int sum=0;for(int i=0;i<10;i++){def[i]=D-deg[ar[i]];sum+=def[i];}if(sum>D*r||D*r-sum>r*(r-1))continue;uint64_t prev=leaves;matrix(0);fprintf(stderr,"n%d pair %d %d leaves %llu total %llu nodes %llu\n",n,a,b,(unsigned long long)(leaves-prev),(unsigned long long)leaves,(unsigned long long)nodes);}printf("n=%d bases=%zu nodes=%llu matrices=%llu leaves=%llu prune=%llu farprune=%llu shortprune=%llu ddi=%llu\n",n,bases.size(),(unsigned long long)nodes,(unsigned long long)matrices,(unsigned long long)leaves,(unsigned long long)prune,(unsigned long long)farprune,(unsigned long long)shortprune,(unsigned long long)ddi);}
