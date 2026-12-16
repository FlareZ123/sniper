#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <tuple>
#include <vector>
using namespace std;
constexpr int N=10, MAXP=1024;
int p,R,inv[MAXP],b[N],dc[MAXP],r,seed,baseT,mode,ds[32]; bool have[MAXP];
long long nodes,leaves,orbits,seedNodes[2],seedLeaves[2]; int md[20];
map<pair<int,int>, long long> hist; ofstream fout;
int cls(int d){if(d<0)d=-d; return min(d,p-d);}
int mod(int a){a%=p;return a<0?a+p:a;}
int rankmat(const vector<int>& a){
 int piv[N][N]={},rank=0,ii[MAXP],jj[MAXP];fill(ii,ii+p,-1);
 for(int i=0;i<N;i++)for(int j=0;j<i;j++){
  int x=a[i]-a[j],u=i,v=j;if(x>p/2){x=p-x;swap(u,v);}
  if(ii[x]<0){ii[x]=u;jj[x]=v;continue;}
  int row[N]={};row[u]++;row[v]--;row[ii[x]]--;row[jj[x]]++;
  for(int k=1;k<N;k++)if((row[k]=mod(row[k]))!=0){
   if(piv[k][k]){int z=row[k];for(int l=k;l<N;l++)row[l]=mod(row[l]-z*piv[k][l]);}
   else{int z=inv[row[k]];for(int l=k;l<N;l++)piv[k][l]=mod(row[l]*z);rank++;break;}
  }
 }
 return rank;
}
pair<int,vector<int>> bestspan(const vector<int>& orig){int best=p;vector<int> bestb;
 for(int i=1;i<=p/2;i++){
  int a[N];for(int j=0;j<N;j++)a[j]=mod(i*orig[j]);sort(a,a+N);
  for(int j=0;j<N;j++){
   int gap=(a[(j+1)%N]-a[j]+p)%p;
   if(p-gap<=best){vector<int> t;for(int k=1;k<=N;k++)t.push_back(mod(a[(j+k)%N]-a[(j+1)%N]));if(p-gap<best||t<bestb){best=p-gap;bestb=t;}}
  }
 }
 return {best,bestb};
}
void leaf(){leaves++;seedLeaves[mode]++;
 if(r<10||r>R)return;vector<int> orig(b,b+N);sort(orig.begin(),orig.end());
 if(mode){for(int x=2;x<baseT;x++)if(have[x]&&have[x+1])return;}
 // Only compare normalizations with a seed of the same kind; every orbit has one.
 for(int i=0;i<N;i++)for(int j=0;j<N;j++)if(i!=j){
   int k=inv[mod(b[j]-b[i])];
   if(!mode&&!have[mod(2*b[j]-b[i])])continue;
   if(mode){bool pair=false;for(int l=0;l<N;l++)if(l!=i&&l!=j){int x=mod(b[l]+b[j]-b[i]);if(x!=b[i]&&x!=b[j]&&have[x]){pair=true;break;}}if(!pair)continue;}
   vector<int> a;for(int x:orig)a.push_back(mod((x-b[i])*k));sort(a.begin(),a.end());if(a<orig)return;
 }
 orbits++;int rank=rankmat(orig);auto [span,rep]=bestspan(orig);hist[{2*r+1,rank}]++;md[r]=max(md[r],span);
 fout<<p<<' '<<2*r+1<<' '<<rank<<' '<<span;for(int x:orig)fout<<' '<<x;for(int x:rep)fout<<' '<<x;fout<<'\n';
}
void dfs(int k,int last){nodes++;seedNodes[mode]++;if(k==N){leaf();return;}
 int cand[MAXP],cnt=0;
 if(r+k<=R){for(int x=last+1;x<p;x++)if(!have[x])cand[cnt++]=x;}
 else{unsigned char hits[MAXP]={};int seen[400],sz=0;
  int need=max(1,k-2*(R-r));
  for(int i=0;i<k;i++)for(int z=0;z<r;z++){int d=ds[z],u=b[i]+d,v=b[i]-d;if(u>=p)u-=p;if(v<0)v+=p;if(!hits[u]++)seen[sz++]=u;if(!hits[v]++)seen[sz++]=v;}
  if(k<=2*(R-r))for(int i=0;i<k;i++)for(int j=0;j<i;j++){int mid=b[i]+b[j];if(mid&1)mid+=p;mid/=2;if(mid>=p)mid-=p;if(!hits[mid]){hits[mid]=1;seen[sz++]=mid;}}
  for(int i=0;i<sz;i++){int x=seen[i];if(x>last&&!have[x]&&hits[x]>=need)cand[cnt++]=x;}
  // The added free points are sorted by value, irrespective of candidate order.
 }
 for(int t=0;t<cnt;t++){int x=cand[t];if(cnt-t<N-k&&r+k<=R)break;
  if(mode){bool ap=false;for(int i=0;i<k;i++){int y=b[i];if(have[mod(2*y-x)]||have[mod(2*x-y)]){ap=true;break;}int mid=x+y;if(mid&1)mid+=p;mid/=2;if(mid>=p)mid-=p;if(have[mid]){ap=true;break;}}if(ap)continue;}
  int d[N],nr=0;for(int i=0;i<k;i++){d[i]=cls(x-b[i]);if(dc[d[i]]++==0)ds[r+nr++]=d[i];}
  if(r+nr<=R){r+=nr;b[k]=x;have[x]=true;dfs(k+1,x);have[x]=false;r-=nr;}for(int i=0;i<k;i++)dc[d[i]]--;
 }
}
void start(vector<int>a){seed=a.size();fill(have,have+p,false);fill(dc,dc+p,0);r=0;
 for(int i=0;i<seed;i++){b[i]=a[i];have[b[i]]=true;for(int j=0;j<i;j++)if(dc[cls(b[i]-b[j])]++==0)ds[r++]=cls(b[i]-b[j]);}
 if(mode){for(int x:a)for(int y:a)if(x!=y&&have[mod(2*y-x)])return;}
 dfs(seed,1);
}
int main(int argc,char**argv){int lo=atoi(argv[1]),hi=atoi(argv[2]);fout.open(argv[3]);for(p=lo;p<=hi;p++){bool prime=p>=2;for(int d=2;d*d<=p;d++)if(p%d==0)prime=false;if(!prime)continue;R=p==31?15:14;for(int i=1;i<p;i++)for(int j=1;j<p;j++)if(i*j%p==1){inv[i]=j;break;}
 fill(md,md+20,0);hist.clear();nodes=leaves=orbits=0;fill(seedNodes,seedNodes+2,0);fill(seedLeaves,seedLeaves+2,0);
 mode=0;start({0,1,2});mode=1;for(baseT=3;baseT<p-1;baseT++)start({0,1,baseT,baseT+1});
 cerr<<"p="<<p<<" nodes="<<nodes<<" leaves="<<leaves<<" orbits="<<orbits<<" AP nodes="<<seedNodes[0]<<" AP-free nodes="<<seedNodes[1]<<" ";for(auto [k,v]:hist)cerr<<"("<<k.first<<","<<k.second<<")="<<v<<" ";for(int i=10;i<=R;i++)cerr<<"span"<<2*i+1<<"="<<md[i]<<" ";cerr<<endl;
 }}
