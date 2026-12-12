#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <tuple>
#include <vector>
using namespace std;
constexpr int N=9, R=12;
int p,inv[1024],b[N],dc[512],r; long long nodes,leaves,orbits; int md[16];
map<pair<int,int>, long long> hist; ofstream fout;
int cls(int d){ if(d<0)d=-d; return min(d,p-d); }
int mod(int a){a%=p;return a<0?a+p:a;}
int rankmat(){
 int piv[N][N]={}, rank=0, ii[512],jj[512]; fill(ii,ii+512,-1);
 for(int i=0;i<N;i++)for(int j=0;j<i;j++){
  int x=b[i]-b[j], u=i,v=j; if(x>p/2){x=p-x;swap(u,v);}
  if(ii[x]<0){ii[x]=u;jj[x]=v;continue;}
  int row[N]={};row[u]++;row[v]--;row[ii[x]]--;row[jj[x]]++;
  for(int k=1;k<N;k++)if((row[k]=mod(row[k]))!=0){
   if(piv[k][k]){int z=row[k];for(int l=k;l<N;l++)row[l]=mod(row[l]-z*piv[k][l]);}
   else{int z=inv[row[k]];for(int l=k;l<N;l++)piv[k][l]=mod(row[l]*z);rank++;break;}
  }
 }
 return rank;
}
pair<int,vector<int>> bestspan(){int best=p;vector<int> bestb;
 for(int i=1;i<p;i++){
  int a[N];for(int j=0;j<N;j++)a[j]=mod(i*b[j]);sort(a,a+N);
  for(int j=0;j<N;j++){
   int gap=(a[(j+1)%N]-a[j]+p)%p;
   if(p-gap<=best){vector<int> t;for(int k=1;k<=N;k++)t.push_back(mod(a[(j+k)%N]-a[(j+1)%N]));if(p-gap<best||t<bestb){best=p-gap;bestb=t;}}
  }
 }
 return {best,bestb};
}
int gridtype(){
 int mask[1024]={};
 for(int i=0;i<N;i++)for(int j=0;j<N;j++)if(i!=j){int k=inv[mod(b[j]-b[i])];
  fill(mask,mask+p,0);vector<int> a;for(int x:b){int y=mod((x-b[i])*k);a.push_back(y);mask[y]=1;}
  for(int u:a){if(mask[2]&&mask[3]&&mask[4]){set<int> S;for(int x=0;x<5;x++)S.insert(x);for(int x=0;x<4;x++)S.insert(mod(u+x));if(S.size()==9&&all_of(S.begin(),S.end(),[&](int v){return mask[v];}))return 1;}
   set<int> S;for(int x=0;x<3;x++)for(int y=0;y<3;y++)S.insert(mod(x+y*u));if(S.size()==9&&all_of(S.begin(),S.end(),[&](int v){return mask[v];}))return 2;
  }
 }return 0;
}
void leaf(){leaves++;
 if(r<9||r>R)return;vector<int> orig(b,b+N);
 for(int i=0;i<N;i++)for(int j=0;j<N;j++)if(i!=j){int k=inv[mod(b[j]-b[i])];vector<int> a;for(int x:orig)a.push_back(mod((x-b[i])*k));sort(a.begin(),a.end());if(a<orig)return;}
 orbits++;int rank=rankmat();auto [span,rep]=bestspan();hist[{2*r+1,rank}]++;if(p==257){if(rank==7){int bounds[]={0,0,0,0,0,0,0,0,0,10,12,14,18};assert(span<=bounds[r]);}else {assert(rank==6&&r==12);int ty=gridtype();assert(ty==1||ty==2);hist[{25,ty}]++;}}md[r]=max(md[r],span);
 fout<<p<<' '<<2*r+1<<' '<<rank<<' '<<span;for(int x:orig)fout<<' '<<x;for(int x:rep)fout<<' '<<x;fout<<'\n';
}
void dfs(int k){nodes++;if(k==N){leaf();return;}
 int cand[1024],cnt=0;
 if(r+k<=R){for(int x=b[k-1]+1;x<=p-(N-k);x++)cand[cnt++]=x;}
 else{bool seen[1024]={};for(int i=0;i<k;i++){
    for(int d=1;d<=p/2;d++)if(dc[d]){seen[mod(b[i]+d)]=seen[mod(b[i]-d)]=1;}
    for(int j=0;j<i;j++)seen[mod((b[i]+b[j])*inv[2])]=1;
   }for(int x=b[k-1]+1;x<=p-(N-k);x++)if(seen[x])cand[cnt++]=x;
 }
 for(int t=0;t<cnt;t++){int x=cand[t],d[N],nr=0;for(int i=0;i<k;i++){d[i]=cls(x-b[i]);if(dc[d[i]]++==0)nr++;}if(r+nr<=R){r+=nr;b[k]=x;dfs(k+1);r-=nr;}for(int i=0;i<k;i++)dc[d[i]]--;}
}
int main(int argc,char**argv){int lo=atoi(argv[1]),hi=atoi(argv[2]);fout.open(argv[3]);for(p=lo;p<=hi;p++){bool prime=p>=2;for(int d=2;d*d<=p;d++)if(p%d==0)prime=false;if(!prime)continue;for(int i=1;i<p;i++)for(int j=1;j<p;j++)if(i*j%p==1){inv[i]=j;break;}fill(dc,dc+512,0);fill(md,md+16,0);hist.clear();nodes=leaves=orbits=0;b[0]=0;b[1]=1;dc[1]=r=1;dfs(2);cerr<<"p="<<p<<" nodes="<<nodes<<" leaves="<<leaves<<" orbits="<<orbits<<" ";for(auto [k,v]:hist)cerr<<"("<<k.first<<","<<k.second<<")="<<v<<" ";for(int i=9;i<=R;i++)cerr<<"span"<<2*i+1<<"="<<md[i]<<" ";cerr<<endl;}}
