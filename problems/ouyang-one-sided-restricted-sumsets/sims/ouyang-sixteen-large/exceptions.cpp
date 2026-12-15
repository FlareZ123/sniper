#include <bits/stdc++.h>
using namespace std;
// Exact finite rank-exception search for n=16, p>256.
// A new run can introduce a signed class only through an expression s-u.
// If support would overflow with no mergers, some equality with an old
// class or opposite equality between two new differences is compulsory.
constexpr int N=16,P=1153;
int p,W,R,k,L[N],starts[N],b[N],t,cnt[P],ds[N*N],r;
int occupied[P],inv[P],stamp[P],epoch=0;
short scaled[P/2+1][P];
uint64_t nodes[N+1],tries[N+1],leaves,lowr,rect,exceptions,partitions;
int mod(int a){if(a<0)return a+p;if(a>=p)return a-p;return a;}
int cls(int d){d=abs(d);return min(d,p-d);}
bool shortSpan(){
 for(int j=0;j<r;j++){
  const short* tab=scaled[ds[j]];int a=0,z=0;bool ok=true;
  for(int i=1;i<N;i++){int v=tab[b[i]];a=min(a,v);z=max(z,v);if(z-a>30){ok=false;break;}}
  if(ok)return true;
 }
 return false;
}
void leaf(){leaves++;assert(t==N&&cnt[1]==W&&r<=R);if(r<18){lowr++;return;}if(shortSpan()){rect++;return;}exceptions++;
 cout<<"EXCEPTION "<<p<<' '<<W<<' '<<r;for(int i=0;i<N;i++)cout<<' '<<b[i];cout<<'\n'<<flush;
}
void dfs(int i){nodes[i]++;if(i==k){leaf();return;}
 int len=L[i],a=(L[i]==L[i-1]?starts[i-1]+1:L[0]+1),end=p-len-1;
 int u[N*N],nu=0;epoch++;for(int q=0;q<t;q++)for(int j=0;j<len;j++){int x=mod(b[q]-j);if(stamp[x]!=epoch){stamp[x]=epoch;u[nu++]=x;}}
 int need=r+nu-R;int cand[P],ncand=0;
 if(need<=0){for(int s=a;s<=end;s++)cand[ncand++]=s;}
 else {
  short hit[P]={};
  for(int q=0;q<nu;q++)for(int j=0;j<r;j++){hit[mod(u[q]+ds[j])]++;hit[mod(u[q]-ds[j])]++;}
  for(int q=0;q<nu;q++)for(int j=0;j<q;j++){int z=u[q]+u[j];if(z&1)z+=p;z/=2;if(z>=p)z-=p;hit[z]++;}
  for(int s=a;s<=end;s++)if(hit[s]>=need)cand[ncand++]=s;
 }
 for(int q=0;q<ncand;q++){
  int s=cand[q];tries[i]++;bool ok=true;
  for(int u=s-1;u<=s+len;u++)if(occupied[u]){ok=false;break;}
  if(!ok)continue;
  int oldt=t,oldr=r,changed[N*N],nc=0;
  for(int u=s;u<s+len&&ok;u++){
   for(int j=0;j<t;j++){int d=cls(u-b[j]);assert(d);changed[nc++]=d;if(!cnt[d]++)ds[r++]=d;if(r>R||cnt[d]>W){ok=false;break;}}
   b[t++]=u;occupied[u]=1;
  }
  if(ok){starts[i]=s;dfs(i+1);}
  while(nc)--cnt[changed[--nc]];while(t>oldt)occupied[b[--t]]=0;r=oldr;
 }
}
void part(int i,int rem,int last){if(i==k){if(rem)return;partitions++;t=L[0];r=0;fill(cnt,cnt+P,0);fill(occupied,occupied+P,0);starts[0]=0;for(int i=0;i<t;i++){b[i]=i;occupied[i]=1;for(int j=0;j<i;j++){int d=i-j;if(!cnt[d]++)ds[r++]=d;}}dfs(1);return;}
 int z=k-i;for(int l=min(last,rem-z+1);l>=(rem+z-1)/z;l--){L[i]=l;part(i+1,rem-l,l);}}
int main(int argc,char**argv){assert(argc==3);p=atoi(argv[1]);W=atoi(argv[2]);assert(p>=257&&p<=1152&&W>=9&&W<=11);R=W+11;k=N-W;
 for(int d=2;d*d<=p;d++)assert(p%d);inv[1]=1;for(int d=2;d<p;d++)inv[d]=p-(p/d)*(long long)inv[p%d]%p;
 for(int d=1;d<=p/2;d++)for(int x=0;x<p;x++){int z=(long long)x*inv[d]%p;scaled[d][x]=z>p/2?z-p:z;}
 part(0,N,N);cout<<"DONE "<<p<<' '<<W<<' '<<R<<" parts="<<partitions<<" leaves="<<leaves<<" lowr="<<lowr<<" rect="<<rect<<" exceptions="<<exceptions<<" nodes="<<accumulate(nodes,nodes+N+1,0ULL)<<" tries="<<accumulate(tries,tries+N+1,0ULL)<<'\n'<<flush;assert(leaves==lowr+rect+exceptions);
}
