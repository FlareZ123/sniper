#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
constexpr int N=17, MAXP=1281, MAXLEN=15, SPAN=59;
int p,W,k,CAP,MINR;
vector<int> lens, starts;
uint8_t hist[MAXP/2+1];
uint64_t nodes=0, leaves=0, low=0, short0=0, short1=0, semi=0, residual=0, partitions=0, lossprune=0, multprune=0;
int dist(int a,int b){int d=abs(a-b);return min(d,p-d);}
struct Row{uint8_t n=0;uint16_t d[N];uint8_t c[N];};
vector<Row> table;
Row& at(int a,int b,int delta){return table[(a*(MAXLEN+1)+b)*p+delta];}
int cyclicspan(array<int,N> a){sort(a.begin(),a.end());int gap=a.front()+p-a.back();for(int i=1;i<N;++i)gap=max(gap,a[i]-a[i-1]);return p-gap;}
void leaf(int r){
 ++leaves; assert(hist[1]==W);
 if(r<MINR){++low;return;}
 array<int,N> B;int z=0;
 for(int i=0;i<k;++i)for(int j=0;j<lens[i];++j) B[z++]=starts[i]+j;
 assert(z==N);
 if(cyclicspan(B)<=SPAN){++short0;return;}
 array<int,N> Q;
 for(int j=2;j<=SPAN;++j){
  for(int i=0;i<N;++i)Q[i]=B[i]*j%p;
  if(cyclicspan(Q)<=SPAN){++short1;return;}
 }
 for(int j=1;j<=p/2;++j){
  for(int i=0;i<N;++i)Q[i]=B[i]*j%p;
  if(cyclicspan(Q)<=p/2){++semi;return;}
 }
 ++residual;
 if(residual<=100){sort(B.begin(),B.end());cout<<"RESIDUAL "<<p<<" "<<W<<" "<<r;for(int x:B)cout<<" "<<x;cout<<"\n";}
}
void dfs(int i,int r){
 ++nodes;
 if(i==k){leaf(r);return;}
 int a=lens[i],begin=lens[0]+1;
 if(i>1&&lens[i-1]==a)begin=max(begin,starts[i-1]+1);
 int end=p-a-1;
 if(begin>end)return;
 // T = all previously occupied positions minus the new offsets.
 int T[N*MAXLEN], nt=0;
 for(int j=0;j<i;++j)for(int u=0;u<lens[j];++u)for(int v=0;v<a;++v)
  T[nt++]=(starts[j]+u-v+p)%p;
 sort(T,T+nt);nt=unique(T,T+nt)-T;
 int need=nt+r-CAP;
 uint16_t loss[MAXP]={};
 if(need>0){
  for(int d=1;d<=p/2;++d)if(hist[d])for(int j=0;j<nt;++j){
   int x=T[j]+d;if(x>=p)x-=p;++loss[x];x=T[j]-d;if(x<0)x+=p;++loss[x];
  }
  for(int j=0;j<nt;++j)for(int h=0;h<j;++h){
   int x=T[j]+T[h];if(x&1)x+=p;x/=2;if(x>=p)x-=p;
   if(!hist[dist(x,T[j])])++loss[x];
  }
 }
 for(int x=begin;x<=end;++x){
  if(need>0&&loss[x]<need){++lossprune;continue;}
  // Store every increment, even when a pair row is folded, for exact rollback.
  const Row* rows[N];bool ok=true;
  for(int j=0;j<i;++j){int delta=x-starts[j];if(delta<0)delta+=p;
   if(delta<=lens[j]||delta>=p-a){ok=false;break;}
   rows[j]=&at(lens[j],a,delta);
  }
  if(!ok)continue;
  int rr=r, done=0;uint16_t ds[N*N];uint8_t cs[N*N];
  for(int j=0;j<i&&ok;++j){const Row &t=*rows[j];
   for(int h=0;h<t.n;++h){int d=t.d[h], c=t.c[h];
    if(hist[d]==0)++rr;
    hist[d]+=c;ds[done]=d;cs[done]=c;++done;
    if(hist[d]>W||rr>CAP){ok=false;++multprune;break;}
   }
  }
  if(ok){starts[i]=x;dfs(i+1,rr);}
  while(done){--done;assert(hist[ds[done]]>=cs[done]);hist[ds[done]]-=cs[done];}
 }
}
void run(){
 ++partitions; fill(hist,hist+MAXP/2+1,0);starts.assign(k,0);
 int r=0;
 // All within-run pairs are compulsory, even before starts are selected.
 for(int l:lens)for(int d=1;d<l;++d){if(hist[d]==0)++r;hist[d]+=l-d;}
 assert(hist[1]==W);
 for(int d=1;d<=p/2;++d)if(hist[d]>W)return;
 dfs(1,r);
}
void parts(int rem,int n,int top){
 if(!n){if(!rem)run();return;}
 for(int x=min(top,rem-n+1);x>=(rem+n-1)/n;--x){
  lens.push_back(x);parts(rem-x,n-1,x);lens.pop_back();
 }
}
int main(int argc,char**argv){
 if(argc!=3)return 2;
 p=atoi(argv[1]);W=atoi(argv[2]);k=N-W;
 assert(163<=p&&p<=1280&&(p&1));
 if(p>=257){assert(10<=W&&W<=12&&p<=W*(1<<k));CAP=23;MINR=21;}
 else {assert(9<=W&&W<=14);CAP=(W==9?20:23);MINR=16;}
 for(int d=2;d*d<=p;++d)assert(p%d);
 table.resize((MAXLEN+1)*(MAXLEN+1)*p);
 for(int a=1;a<=MAXLEN;++a)for(int b=1;b<=a&&a+b<=N-k+2;++b){
  for(int delta=a+1;delta<=p-b-1;++delta){
   Row &t=at(a,b,delta);
   for(int diff=-a+1;diff<=b-1;++diff){
    // Number of offsets u in [0,a-1], v in [0,b-1] with v-u=diff.
    int lo=max(0,-diff),hi=min(a-1,b-1-diff),c=hi-lo+1;
    int d=min(delta+diff,p-delta-diff);
    assert(c>0&&2<=d&&d<=p/2&&t.n<N);
    t.d[t.n]=d;t.c[t.n]=c;++t.n;
   }
  }
 }
 parts(N,k,MAXLEN);
 cerr<<p<<","<<W<<","<<partitions<<","<<nodes<<","<<leaves<<","<<low<<","<<short0<<","<<short1<<","<<semi<<","<<residual<<","<<lossprune<<","<<multprune<<"\n";
 return residual?1:0;
}
