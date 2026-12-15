#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
constexpr int N=17, MAXP=1281, MAXLEN=17, SPAN=59;
int p,W,k,CAP,MINR;
vector<int> lens, starts;
uint8_t hist[MAXP/2+1];
uint64_t nodes=0, leaves=0, low=0, short0=0, short1=0, semi=0, residual=0, partitions=0, lossprune=0, multprune=0;
int dist(int a,int b){int d=abs(a-b);return min(d,p-d);}
struct Row{uint8_t n=0;uint16_t d[N];uint8_t c[N];};
vector<Row> table;
Row& at(int a,int b,int delta){return table[(a*(MAXLEN+1)+b)*p+delta];}
int cyclicspan(array<int,N> a){sort(a.begin(),a.end());int gap=a.front()+p-a.back();for(int i=1;i<N;++i)gap=max(gap,a[i]-a[i-1]);return p-gap;}

constexpr int P=257, GB=N*(2*N-4), H=N-4, T=N*(N-1)/2;
int inverse[P], B[N], lowsA[N][P],lowsX[N][P];
uint64_t canonical=0, shapeSurv=0,gapSurv=0,msurv=0;
int ch(int a){return a*(a-1)/2;}
int M(int a,int k){return k*ch(a/k)+(a%k)*(a/k);}
int f(int w){int z=0;for(int t=1;t<=w;++t)z=max(z,w+2-t-2*w/t);return z;}
int liveSizes(){
 int live=0;
 for(int m=N;m<=2*N-4;++m){
  int x=m+H,c=p-x;
  if(m>c||c<N+4||m+2*N>p)continue;
  bool noF=(m-N+1)*(c-N+1)<=(N-1)*(N-3);
  if(noF||(m<=24&&M(N*(m-1),x)<=(N-1)*T))live|=1<<(m-N);
 }
 return live;
}
bool canon(){
 array<int,N> old;copy(B,B+N,old.begin());sort(old.begin(),old.end());
 for(int d=1;d<=p/2;++d)if(hist[d]==W)for(int sign:{1,-1}){
  bool in[P]={};int z[N];for(int i=0;i<N;++i){z[i]=(p+B[i]*inverse[d]*sign%p)%p;in[z[i]]=true;}
  int len[N]={},longest=0;
  for(int i=0;i<N;++i)if(!in[(z[i]+p-1)%p]){
   while(in[(z[i]+len[i])%p])++len[i];
   longest=max(longest,len[i]);
  }
  for(int i=0;i<N;++i)if(len[i]==longest){
   array<int,N>a;for(int j=0;j<N;++j)a[j]=(z[j]-z[i]+p)%p;sort(a.begin(),a.end());
   if(a<old)return false;
  }
 }
 return true;
}
bool prefix(int y,int L,int cap,int r,int* out){
 int base=max(0,2*y-p),s=min(y,p-y),q=max(L,base);
 for(int j=0;j<=r;++j){
  int poll=j*base+(j<=s?j*s-ch(j+1):ch(s));
  out[j]=min({poll,ch(y)-(r-j)*q-(p/2-r)*base,j*cap})-j*L;
  if(out[j]<0)return false;
 }
 return true;
}
int weighted(const int* q,const int* pref,int r){
 int v=0;for(int i=0;i<r;++i)v+=q[i]*(pref[i+1]-pref[i]);return v;
}
int bound(const int* q,const int* lo,const int* pref,int r){
 int a[P],b[P];copy(lo,lo+r,a);copy(pref,pref+r+1,b);
 sort(a,a+r,greater<int>());
 int z=0;for(int i=0;i<r;++i){z+=a[i];if(z>b[i+1])return -1000000;}
 for(int j=r-1;j>=0;--j)b[j]=min(b[j],b[j+1]-a[j]);
 return weighted(q,b,r);
}
int greedy(const int*q,const int*lo,const int*hi,int r,int K){
 int z=0;for(int i=0;i<r;++i){if(lo[i]>hi[i])return -1000000;K-=lo[i];z+=q[i]*lo[i];}
 if(K<0)return -1000000;
 for(int i=0;i<r;++i){int u=min(K,hi[i]-lo[i]);K-=u;z+=q[i]*u;}
 return z;
}
int shapeFilter(int r,int live){
 int ds[P],w[P],sw[P],idx[P];int k0=0;
 for(int d=1;d<=p/2;++d)if(hist[d])ds[k0++]=d;
 assert(k0==r&&r<64);
 sort(ds,ds+r,[](int a,int b){return hist[a]>hist[b];});
 int pairmass=0;for(int i=0;i<r;++i){w[i]=hist[ds[i]];sw[i]=ch(w[i]);pairmass+=sw[i];idx[ds[i]]=i;}
 bool in[P]={};for(int b:B)in[b]=true;
 uint64_t nb[P]={};int deg[P]={};
 for(int i=0;i<r;++i){
  int s[N],n=0;for(int b:B)if(in[(b+ds[i])%p])s[n++]=b;
  assert(n==w[i]);
  for(int j=0;j<n;++j)for(int h=0;h<j;++h)nb[i]|=1ULL<<idx[dist(s[j],s[h])];
  deg[i]=__builtin_popcountll(nb[i]);
 }
 for(int m=N;m<=2*N-4;++m)if(live>>(m-N)&1){
  int x=m+H,c=p-x,L=m-N+2,LX=m-2;
  bool noF=(m-N+1)*(c-N+1)<=(N-1)*(N-3);
  int A[P],X[P];
  auto reject=[&](){live&=~(1<<(m-N));};
  if(!prefix(m,L,noF?m-1:N-1,r,A)||!prefix(x,LX,noF?x-1:2*N-5,r,X)){reject();continue;}
  int reqA=M(N*(m-1),x)-T*L,reqX=M(N*(N-3),p-m);
  if(weighted(w,A,r)<reqA||weighted(w,X,r)<reqX||weighted(sw,A,r)+weighted(sw,X,r)<H*pairmass){reject();continue;}
  int a[P],b[P],hi[P],hv[P];
  for(int i=0;i<r;++i){
   a[i]=max({f(w[i]),max(0,2*m-p)-L,deg[i]?H-X[deg[i]]/deg[i]:0});
   b[i]=max({f(w[i]),max(0,2*x-p)-LX,deg[i]?H-A[deg[i]]/deg[i]:0});
   hi[i]=A[1];hv[i]=X[1];
  }
  bool change=true,ok=true;
  while(change&&ok){
   change=false;int sa=accumulate(a,a+r,0),sb=accumulate(b,b+r,0);
   if(sa>A[r]||sb>X[r]){ok=false;break;}
   for(int i=0;i<r;++i){hi[i]=min(hi[i],A[r]-sa+a[i]);hv[i]=min(hv[i],X[r]-sb+b[i]);}
   for(int i=0;i<r;++i){
    for(uint64_t q=nb[i];q;q&=q-1){
     int j=__builtin_ctzll(q),u=H-hv[j],v=H-hi[j];
     if(a[i]<u){a[i]=u;change=true;}if(b[i]<v){b[i]=v;change=true;}
    }
    if(a[i]>hi[i]||b[i]>hv[i]){ok=false;break;}
   }
  }
  if(!ok||bound(w,a,A,r)<reqA||bound(w,b,X,r)<reqX||
    bound(sw,a,A,r)+bound(sw,b,X,r)<H*pairmass||
    greedy(w,a,hi,r,A[r])<reqA||greedy(w,b,hv,r,X[r])<reqX||
    greedy(sw,a,hi,r,A[r])+greedy(sw,b,hv,r,X[r])<H*pairmass){reject();continue;}
  int both[P],sum[P];
  for(int i=0;i<r;++i)both[i]=max(a[i]+b[i],w[i]>N/2?H:0);
  for(int j=0;j<=r;++j)sum[j]=A[j]+X[j];
  if(bound(w,both,sum,r)<reqA+reqX||bound(sw,both,sum,r)<H*pairmass){reject();continue;}
  for(int i=0;i<r;++i){lowsA[m-N][ds[i]]=a[i];lowsX[m-N][ds[i]]=b[i];}
 }
 return live;
}
bool hullReject(const int* F,int gmax,int G,int k){
 if(G>gmax*k)return true;
 int hull[P],n=0;
 for(int g=0;g<=gmax;++g){
  while(n>=2&&(int64_t)(F[hull[n-1]]-F[hull[n-2]])*(g-hull[n-1])>=
      (int64_t)(F[g]-F[hull[n-1]])*(hull[n-1]-hull[n-2]))--n;
  hull[n++]=g;
 }
 for(int j=1;j<n;++j)if(hull[j]*k>=G){
  int a=hull[j-1],z=hull[j];
  return (int64_t)(z*k-G)*F[a]+(int64_t)(G-a*k)*F[z]>(int64_t)GB*(z-a);
 }
 return false;
}
bool gapReject(const int* F,int gmax,int G,int k){
 if(G==0)return false;
 if(k<=0||gmax*k<G)return true;
 gmax=min(gmax,G);if(hullReject(F,gmax,G,k))return true;
 int dp[P],next[P];fill(dp,dp+G+1,GB+1);dp[0]=0;
 for(int i=0;i<k;++i){
  copy(dp,dp+G+1,next);
  for(int s=0;s<=G;++s)if(dp[s]<=GB)
   for(int g=1;g<=gmax&&s+g<=G;++g)next[s+g]=min(next[s+g],dp[s]+F[g]);
  copy(next,next+G+1,dp);
  if(dp[G]<=GB)return false;
 }
 return true;
}
int gapFilter(int live){
 int dirs[P];iota(dirs,dirs+p/2,1);
 sort(dirs,dirs+p/2,[](int a,int b){return hist[a]>hist[b];});
 for(int j=0;j<p/2&&live;++j){
  int e=dirs[j],z[N];
  for(int i=0;i<N;++i)z[i]=B[i]*inverse[e]%p;
  sort(z,z+N);
  int gap=p+z[0]-z[N-1];for(int i=1;i<N;++i)gap=max(gap,z[i]-z[i-1]);
  int span=p-gap;
  int Z[P]={},F[P]={},trip[P]={};
  for(int i=0;i<N;++i)for(int h=1;h<N;++h){
   int delta=z[(i+h)%N]-z[i];if(delta<0)delta+=p;
   ++Z[delta];trip[delta-1]+=h-1;
  }
  int pre=0;
  for(int g=1;g<span;++g){pre+=Z[g];F[g]=2*pre-trip[g];assert(F[g]>=0);}
  for(int m=N;m<=2*N-4;++m)if(live>>(m-N)&1){
   int c=p-m-H,x=m+H;
   int ka=hist[e]?N-2-lowsA[m-N][e]:m;
   int kc=hist[e]?N-2-lowsX[m-N][e]:c;
   if(gapReject(F,span-1,p-m,min(m,ka))||gapReject(F,span-1,x,min(c,kc)))live&=~(1<<(m-N));
  }
 }
 return live;
}

void leaf(int r){
 ++leaves;assert(hist[1]==W);
 if(r<MINR){++low;return;}
 int z=0;for(int i=0;i<k;++i)for(int j=0;j<lens[i];++j)B[z++]=starts[i]+j;
 assert(z==N);sort(B,B+N);
 // For p>=127, D<=47 and a semicircle lift imply primitive span<=30;
 // the universal gap-cost bound then gives p<=123.
 if(p>=127&&r<=23){
  array<int,N> a;copy(B,B+N,a.begin());
  if(cyclicspan(a)<=p/2){++short0;return;}
  for(int j=2;j<=p/2;++j){
   for(int i=0;i<N;++i)a[i]=B[i]*j%p;
   if(cyclicspan(a)<=p/2){++short1;return;}
  }
 }
 if(!canon())return;
 ++canonical;
 int live=shapeFilter(r,liveSizes());if(!live)return;++shapeSurv;
 live=gapFilter(live);if(!live)return;++gapSurv;msurv+=__builtin_popcount((unsigned)live);
 ++residual;
 cout<<"SURV "<<p<<" "<<W<<" "<<r<<" "<<live;
 for(int b:B)cout<<" "<<b;
 cout<<"\n";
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
 if(argc!=4)return 2;
 p=atoi(argv[1]);W=atoi(argv[2]);k=N-W;
 CAP=atoi(argv[3]);MINR=16;
 assert(53<=p&&p<=157&&(p&1)&&6<=W&&W<=16&&16<=CAP&&CAP<=30&&CAP<=p/2);
 for(int d=2;d*d<=p;++d)assert(p%d);
 for(int i=1;i<p;++i){for(int j=1;j<p;++j)if(i*j%p==1){inverse[i]=j;break;}assert(inverse[i]);}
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
 cerr<<p<<","<<W<<","<<partitions<<","<<nodes<<","<<leaves<<","<<low<<","<<short0<<","<<short1<<","<<semi<<","<<residual<<","<<lossprune<<","<<multprune<<","<<canonical<<","<<shapeSurv<<","<<gapSurv<<","<<msurv<<"\n";
 return 0;
}
