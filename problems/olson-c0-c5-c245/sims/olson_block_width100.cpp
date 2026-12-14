#include <array>
#include <cassert>
#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
using namespace std;
constexpr int N=759375, L=15;
using A5=array<int8_t,5>;
struct Split {int a,b,n;};
vector<pair<int,int>> op; int id[5][5];
vector<Split> sp[15];
vector<A5> dp(N);
vector<uint32_t> masks(N);
int stride[5]={1,15,225,3375,50625};
constexpr int maxblock=4;
int8_t basewidth[32];
uint32_t tr(uint32_t m,int a,int b){uint32_t z=0;for(int x=0;x<5;x++)for(int y=0;y<5;y++)if((m>>(5*y+x))&1)z|=1u<<(5*((y+b)%5)+(x+a)%5);return z;}
void extend(int s, int a, int b, int n, int r,A5& w){if(!a||!b||n>maxblock||n>r/2)return;assert(a<s&&b<s);const auto &u=dp[a],&v=dp[b];for(int i=0;i<5;i++)if(u[i]>=0)for(int j=0;j<5;j++)if(v[j]>=0){int k=i+j;if(k>=5)k-=5;w[k]=max(int(w[k]),int(u[i])+v[j]);}}
void rec(int s,int d,int n,int a,int b,int r,const array<int,5>& ds,A5& w){if(d==5){extend(s,a,b,n,r,w);return;}for(auto x:sp[ds[d]]){if(n+x.n>maxblock||n+x.n>r/2)continue;rec(s,d+1,n+x.n,a+stride[d]*x.a,b+stride[d]*x.b,r,ds,w);}}
int main(){
 for(int a=0;a<=4;a++)for(int b=0;a+b<=4;b++){id[a][b]=op.size();op.emplace_back(a,b);}
 for(int i=0;i<L;i++){auto[a,b]=op[i];for(int x=0;x<=a;x++)for(int y=0;y<=b;y++)sp[i].push_back({id[x][y],id[a-x][b-y],x+y});}
 basewidth[0]=-100;for(int r=1;r<32;r++)for(int d=0;d<5;d++){bool found=false;for(int start=0;start<5;start++){int interval=0;for(int j=0;j<=d;j++)interval|=1<<((start+j)%5);if((r&interval)==r)found=true;}if(found){basewidth[r]=d;break;}}
 int mn[21],mxmin[21],bad[21]={},cnt[21]={};fill(mn,mn+21,1000);fill(mxmin,mxmin+21,1000);masks[0]=1;
 for(int s=0;s<N;s++){int q=s,r=0;array<int,5> ds;for(int i=0;i<5;i++){ds[i]=q%L;q/=L;auto[a,b]=op[ds[i]];r+=a+b;}if(s){for(int i=0;i<5;i++)if(ds[i]){auto[a,b]=op[ds[i]];int v=a?1:2;int p=s+stride[i]*(id[a-(a>0)][b-(a==0)]-ds[i]);assert(p>=0&&p<s);masks[s]=masks[p]|tr(masks[p],v*i,v);break;}}
 A5 w;for(int y=0;y<5;y++)w[y]=basewidth[(masks[s]>>(5*y))&31];rec(s,0,0,0,0,r,ds,w);dp[s]=w;
 int v=*min_element(w.begin(),w.end());mn[r]=min(mn[r],v);mxmin[r]=min(mxmin[r],int(*max_element(w.begin(),w.end())));cnt[r]++;if(r>=9&&v<r-8){bad[r]++;if(bad[r]<=4){printf("bad r=%d s=%d w=",r,s);for(int k:w)printf(" %d",k);printf("\n");}}
 }
 const int expectedCount[21]={1,10,55,220,715,1972,4730,10040,19085,32670,50553,70860,89905,102820,105490,96224,76775,52250,29375,12500,3125};
 const int expectedMin[21]={-100,-100,-100,-100,0,0,1,2,3,4,5,6,7,8,9,10,11,12,14,14,16};
 for(int r=0;r<=20;r++){assert(cnt[r]==expectedCount[r]&&mn[r]==expectedMin[r]);if(r>=9)assert(bad[r]==0&&mn[r]>=r-5);}
 for(int r=0;r<=20;r++)printf("%d %d %d %d bad=%d\n",r,cnt[r],mn[r],mxmin[r],bad[r]);
}
