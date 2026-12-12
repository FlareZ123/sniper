#include <array>
#include <vector>
#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
using U=uint32_t;
int n,r;U ALL,adj[20];int degree[20];uint64_t nodes=0, matrices=0,leaves=0,ddi=0;
// 0 u, 1..4 A, 5 v, 6..9 B, 10..n-1 R
void add(int a,int b){adj[a]|=1u<<b;adj[b]|=1u<<a;degree[a]++;degree[b]++;}
void del(int a,int b){adj[a]^=1u<<b;adj[b]^=1u<<a;degree[a]--;degree[b]--;}
U expand(U x){U s=0;while(x){int i=__builtin_ctz(x);x&=x-1;s|=adj[i];}return s;}
bool twins(int a,int b){return adj[a]==adj[b] || (adj[a]|(1u<<a))==(adj[b]|(1u<<b));}
void test(){leaves++;for(int i=0;i<n;i++)for(int j=0;j<i;j++)if(twins(i,j))return;uint64_t profiles[20]; for(int i=0;i<n;i++){U seen=1u<<i,cur=seen; uint64_t code=0;int shift=0;while(seen!=ALL){cur=expand(cur)&~seen;if(!cur)return;seen|=cur;if(shift>=64){fprintf(stderr,"eccentricity too high\n");exit(2);}code|=uint64_t(__builtin_popcount(cur))<<shift;shift+=4;}for(int j=0;j<i;j++)if(profiles[j]==code)return;profiles[i]=code;}ddi++;printf("WITNESS n=%d\n",n);for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(adj[i]>>j&1)printf("%d %d\n",i,j);fflush(stdout);}
// enumerate simple graph among R with residual degree sequence
void internal(int i,int lower){while(i<n&&degree[i]==4){i++;lower=i+1;}if(i==n){test();return;}if(degree[i]+n-lower<4)return;for(int j=lower;j<n;j++)if(degree[j]<4){add(i,j);internal(i,j+1);del(i,j);}}
// Existing R columns sorted by preceding entries. For each class with same prefix,
// take the first k columns, ensuring canonical refinement.
int ar[8]={1,2,3,4,6,7,8,9};int deficits[8];
void matrix(int i);
void pick(int i,int j,int need){if(need==0){matrix(i+1);return;}if(j==n||n-j<need)return;int p=j+1;U mask=adj[j]&1023;while(p<n&&(adj[p]&1023)==mask)p++; // equal-prefix contiguous R group
 int sz=p-j;int limit=degree[j]==4?0:std::min(sz,need);
 for(int k=0;k<=limit;k++){if(k) add(ar[i],j+k-1);pick(i,p,need-k);}for(int k=0;k<limit;k++)del(ar[i],j+k);}
void matrix(int i){nodes++;if(i==8){matrices++;int sum=0;for(int j=10;j<n;j++){if(4-degree[j]>r-1)return;sum+=4-degree[j];}if(sum&1)return;internal(10,11);return;}
 // cannot have twins among completed same-side vertices
 for(int j=0;j+1<i;j++)if(twins(ar[i-1],ar[j]))return;
 int avail=0;for(int j=10;j<n;j++)if(degree[j]<4)avail++;if(deficits[i]>avail)return;pick(i,10,deficits[i]);}
int main(int argc,char**argv){n=argc>1?atoi(argv[1]):16;if(n<11||n>16)return 2;r=n-10;ALL=(1u<<n)-1;
 using P=std::pair<int,int>;std::vector<std::vector<P>> bases={{},{{0,1}},{{0,1},{2,3}},{{0,1},{1,2}},{{0,1},{1,2},{2,3}},{{0,1},{1,2},{0,2}},{{0,1},{1,2},{2,3},{3,0}}};
 for(int a=0;a<7;a++)for(int b=a;b<7;b++){std::fill(adj,adj+n,0);std::fill(degree,degree+n,0);for(int i=1;i<=4;i++)add(0,i);for(int i=6;i<=9;i++)add(5,i);for(auto [x,y]:bases[a])add(x+1,y+1);for(auto [x,y]:bases[b])add(x+6,y+6);int sum=0;bool ok=true;for(int i=0;i<8;i++){deficits[i]=4-degree[ar[i]];sum+=deficits[i];if(deficits[i]>r)ok=false;}if(!ok||sum>4*r||4*r-sum>r*(r-1))continue;uint64_t prev=leaves;matrix(0);fprintf(stderr,"n=%d pair %d %d leaves %llu total %llu ddi %llu\n",n,a,b,(unsigned long long)(leaves-prev),(unsigned long long)leaves,(unsigned long long)ddi);}
 printf("n=%d nodes=%llu matrices=%llu leaves=%llu ddi=%llu\n",n,(unsigned long long)nodes,(unsigned long long)matrices,(unsigned long long)leaves,(unsigned long long)ddi);}
