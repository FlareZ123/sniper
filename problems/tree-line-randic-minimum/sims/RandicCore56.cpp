// Exact independent certificate for the tree finite range and the new
// cyclic-root extension. C++17, no floating point or external inputs.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <unordered_map>
#include <utility>
#include <vector>
using namespace std;
using I=int64_t; using W=__int128_t;
constexpr I S=1000000000000LL, INF=I(1)<<60;
static unordered_map<I,I> cache;
I fl(W a,I b){assert(a>=0&&b>0);return I(a/b);}
I ce(W a,I b){assert(a>=0&&b>0);return I((a+b-1)/b);}
// floor(S/sqrt(q)); verify exact bounding squares, no machine sqrt.
I inv(I q){assert(q>0);auto it=cache.find(q);if(it!=cache.end())return it->second;
 I l=0,h=S+1;while(h-l>1){I m=l+(h-l)/2;if(W(m)*m*q<=W(S)*S)l=m;else h=m;}
 assert(W(l)*l*q<=W(S)*S&&W(l+1)*(l+1)*q>W(S)*S);cache.emplace(q,l);return l;}
I g(int d){return max(I(0),inv(d)-ce(S,d));}
I delta(int x,int y){assert(0<x&&x<=y);return max(I(0),inv(I(x)*y)-ce(S,y));}
I fup(int n){int r=n/2;if(n%2)return I(r-1)*(S/2)+I(r)*(inv(r)+1);
 return ce(W(r-1)*(r-2)*S,2*r)+I(r-1)*(inv(r)+1)+I(r-1)*(inv(I(r)*(r-1))+1);}
I local(int p,int u,int t,int Y){int d=p+u+t,h=d-u;assert(d>=2&&h>=1);
 I v=I(u-1)*(S/4)+fl(W(h)*(h-1)*S,I(2)*d*(d-1));
 return v+I(p)*g(d)+I(u)*p*delta(d-1,d)+I(u)*t*min(delta(d-1,d),delta(d-1,max(d,Y)));}
I star(int p,int u,bool upper){int d=p+u;assert(d>=2);
 auto round=[&](W a,I b){return upper?ce(a,b):fl(a,b);};
 auto root=[&](I q){return inv(q)+(upper?1:0);};
 return round(W(p)*(p-1)*S,2*d)+round(W(u)*(u-1)*S,2*(d-1))+I(p)*u*root(I(d)*(d-1))+I(p)*root(d);}
struct Result{int B;I minGap;int arg;};
// A potentially bad graph must have b=c+u no greater than B, because
// the weaker global lower bound exceeds the target for every larger b.
Result block(int lo,int hi,bool cyclic){int cmin=cyclic?3:2,B=cmin;int argc=0;I coarseGap=INF;
 for(int n=lo;n<=hi;n++)for(int b=cmin;b<=n;b++)if((n-b)%2==0){int p=(n-b)/2,D=n-1-p;
   I low=I(n)*(S/4)+fl(W(b)*S,12)+I(p)*min(g(2),g(D));
   if(low<=fup(n)){B=max(B,b);}
 }
 // Check all excluded (n,b) with an exact strict margin.
 for(int n=lo;n<=hi;n++)for(int b=B+1;b<=n;b++)if((n-b)%2==0){int p=(n-b)/2,D=n-1-p;
   I low=I(n)*(S/4)+fl(W(b)*S,12)+I(p)*min(g(2),g(D));
   assert(low>fup(n));coarseGap=min(coarseGap,low-fup(n));}
 vector<I> best(hi+1,INF); vector<int> bc(hi+1);
 for(int c=cmin;c<=B;c++){
  const int need=cyclic?3:(c==2?0:1), maxu=B-c, Y=cyclic?hi+c-4:hi-2;
  vector<array<I,2>> L(hi+1,{INF,INF});
  for(int m=1;m<=hi-c+1;m++)for(int u=(m-1)%2;u<=min(m-1,maxu);u+=2){int p=(m-1-u)/2;
   for(int t=1;t<c;t++){int d=p+u+t;if(d<2||(d==2&&u))continue;
    I v=local(p,u,t,Y);assert(v>=0);L[m][0]=min(L[m][0],v);if(t>=2)L[m][1]=min(L[m][1],v);}}
  vector<array<I,4>> dp(hi+1,{INF,INF,INF,INF}),next(dp);dp[0][0]=0;
  for(int i=1;i<=c;i++){
   fill(next.begin(),next.end(),array<I,4>{INF,INF,INF,INF});
   for(int a=i-1;a<=hi-c+i-1;a++)for(int k=0;k<=min(i-1,need);k++)if(dp[a][k]<INF){I v=dp[a][k];
    for(int m=1;m+a<=hi-c+i;m++){
     if(L[m][0]<INF)next[a+m][k]=min(next[a+m][k],v+L[m][0]);
     if(k<need&&L[m][1]<INF)next[a+m][k+1]=min(next[a+m][k+1],v+L[m][1]);
   }}dp.swap(next);
  }
  for(int n=lo;n<=hi;n++)if(dp[n][need]<best[n]){best[n]=dp[n][need];bc[n]=c;}
 }
 I minGap=INF;int arg=-1;
 for(int n=lo;n<=hi;n++){
  I gap=I(n)*(S/4)+best[n]-fup(n);
  if(gap<=0){cerr<<"FAIL "<<cyclic<<" n="<<n<<" c="<<bc[n]<<" gap="<<gap<<"\n";abort();}
  if(gap<minGap){minGap=gap;arg=n;argc=bc[n];}
 }
 cout<<(cyclic?"cyclic":"tree")<<" "<<lo<<".."<<hi<<" B="<<B<<" minimum scaled gap="<<minGap<<" n="<<arg<<" c="<<argc<<" coarse minimum="<<coarseGap<<"\n";
 return {B,minGap,arg};}
int main(){
 vector<pair<int,int>> blocks={{3,20},{21,40},{41,60},{61,80},{81,100},{101,150},{151,200},{201,300},{301,400},{401,600},{601,800},{801,1200},{1201,1999}};
 // Same independent relaxation verifies all multicore trees from n=8.
 for(bool cyc:{true,false})for(auto [lo,hi]:blocks){if(!cyc)lo=max(lo,8);block(lo,hi,cyc);}
 I mingap=INF;int at=0;
 for(int n=6;n<=1999;n++)for(int p=0;p<(n-1)/2;p++){int u=n-1-2*p;I gap=star(p,u,false)-fup(n);assert(gap>0);if(gap<mingap){mingap=gap;at=n;}}
 cout<<"one-core nonmaximal arms 6..1999 minimum scaled gap="<<mingap<<" n="<<at<<"\n";
 // Independent exhaustive connected simple graphs up to n=7, encoded
 // by all possible unordered edges (no graph-isomorphism assumptions).
 for(int n=3;n<=7;n++){
  vector<pair<int,int>> edges;for(int u=0;u<n;u++)for(int v=u+1;v<n;v++)edges.emplace_back(u,v);
  uint64_t count=0,target=0,cyclic=0;I minGap=INF;
  I upper=fup(n);if(n==5)upper=S/2+2*(inv(6)+1)+(inv(3)+1);
  for(unsigned mask=0;mask<(1u<<edges.size());mask++){
   int deg[7]={},adj[7]={};int m=0;for(unsigned e=0;e<edges.size();e++)if(mask>>e&1){auto [u,v]=edges[e];++deg[u];++deg[v];adj[u]|=1<<v;adj[v]|=1<<u;++m;}
   if(m<n-1)continue;
   int seen=1;for(int i=0;i<n;i++)for(int v=0;v<n;v++)if(seen>>v&1)seen|=adj[v];
   if(seen!=(1<<n)-1)continue;
   ++count;if(m>=n)++cyclic;bool isTarget=false;
   // At n=5 use the unique degree sequence (3,2,1,1,1).
   // Otherwise exact incidence of the maximally once-subdivided star.
   if(m==n-1){int arms=n==5?3:n/2,stem=n==5?1:(n-1)/2;
    for(int v=0;v<n;v++)if(deg[v]==arms){int k=0;bool ok=true;for(int w=0;w<n;w++)if(adj[v]>>w&1){if(deg[w]==2){++k;int other=adj[w]&~(1<<v);if(!other||__builtin_popcount(unsigned(other))!=1||deg[__builtin_ctz(unsigned(other))]!=1)ok=false;}else if(deg[w]!=1)ok=false;}if(ok&&k==stem)isTarget=true;}}
   if(isTarget){++target;continue;}
   I val=0;for(int v=0;v<n;v++)for(int a=0;a<n;a++)if(adj[v]>>a&1)for(int b=a+1;b<n;b++)if(adj[v]>>b&1)val+=inv(I(deg[v]+deg[a]-2)*(deg[v]+deg[b]-2));
   assert(val>upper);minGap=min(minGap,val-upper);
  }
  cout<<"literal labelled connected graphs n="<<n<<" count="<<count<<" cyclic="<<cyclic<<" targets="<<target<<" minimum non-target scaled gap="<<minGap<<"\n";
 }
 I broomUpper=S/2+2*(inv(6)+1)+(inv(3)+1), f5Lower=S/2+2*inv(2);
 assert(broomUpper<f5Lower);cout<<"literal order-five strict gap (scaled lower): "<<f5Lower-broomUpper<<"\n";
 cout<<"PASS exact integer core relaxation, one-core comparisons, and all labelled graphs through seven\n";
}
