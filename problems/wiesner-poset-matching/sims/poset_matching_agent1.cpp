#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <stdexcept>
using namespace std;
using Mask=uint32_t;
int n; Mask F[20],D[20],U[20][20];
long long total,compFail,diagFail,height3; int compGap,diagGap;
int pop(Mask x){return __builtin_popcount(x);}
int first(Mask x){return __builtin_ctz(x);}
void require(bool v){if(!v)throw runtime_error("certificate failed");}
int diagonal(int a,int b){int r=0;for(int x=0;x<n;x++)if(x!=a&&x!=b&&(U[a][x]&U[b][x]))++r;return r;}
int matching(int a,int b){
  int mate[20];fill(mate,mate+n,-1);Mask adj[20]={};
  for(int x=0;x<n;x++)if(x!=b)for(int y=0;y<n;y++)if(y!=a&&(U[a][x]&U[b][y]))adj[x]|=1u<<y;
  int r=0;for(int x=0;x<n;x++)if(x!=b){Mask vis=0;
    auto dfs=[&](auto&&self,int u)->bool{for(Mask s=adj[u];s;s&=s-1){int v=first(s);if(vis>>v&1)continue;vis|=1u<<v;if(mate[v]<0||self(self,mate[v])){mate[v]=u;return true;}}return false;};
    r+=dfs(dfs,x);
  }return r;
}
void check(){
  ++total;fill(D,D+n,0u);
  for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(F[i]>>j&1)D[j]|=1u<<i;
  for(int a=0;a<n;a++)for(int b=a;b<n;b++){
    Mask z=F[a]&F[b],out=0;for(Mask s=z;s;s&=s-1){int i=first(s);if((D[i]&z)==(1u<<i))out|=1u<<i;}U[a][b]=U[b][a]=out;
  }
  Mask top=1u<<(n-1),C=0,A=0;for(int i=0;i<n-1;i++){if(F[i]==(top|(1u<<i)))C|=1u<<i;else A|=1u<<i;}
  bool shallow=true;for(Mask s=A;s;s&=s-1)if(D[first(s)]!=(1u<<first(s)))shallow=false;
  int c=0,d=0,r=0;for(int a=0;a<n;a++)for(int b=a+1;b<n;b++){
    int v=diagonal(a,b),w=matching(a,b);d=max(d,v);r=max(r,w);
    if(F[a]>>b&1){require(w==v);c=max(c,v);}
    if(shallow&&(A>>a&1)&&(A>>b&1)){
      int H=0,s=0,t=0;for(int x=0;x<n;x++)if(x!=a&&x!=b){
        if(U[a][x]&U[b][x])continue;
        if(U[a][x]==top)++s;else if(U[b][x]==top)++t;else ++H;
      }require(v==n-2-H-s-t);require(w==n-2-H-max(s,t));
    }
  }
  if(r>c){++compFail;if(r-c>compGap){compGap=r-c;cout<<"comparable witness n="<<n<<" c,d,r="<<c<<","<<d<<","<<r<<" masks=";for(int i=0;i<n;i++)cout<<F[i]<<",";cout<<"\n";}}
  if(r>d){++diagFail;if(r-d>diagGap){diagGap=r-d;cout<<"diagonal witness n="<<n<<" c,d,r="<<c<<","<<d<<","<<r<<" masks=";for(int i=0;i<n;i++)cout<<F[i]<<",";cout<<"\n";}}
  if(shallow){++height3;require(2*c>=n-2);require(5*(r-d)<=n-2);}
}
void gen(int i){if(i<0){check();return;}Mask top=1u<<(n-1),cand=(top-1)&~((1u<<(i+1))-1);for(Mask s=cand;;s=(s-1)&cand){Mask m=s|top;bool ok=true;for(Mask u=s;u;u&=u-1)if(F[first(u)]&~m){ok=false;break;}if(ok){F[i]=m|(1u<<i);gen(i-1);}if(!s)break;}}
int main(int argc,char**argv){int limit=argc>1?atoi(argv[1]):8;require(limit>=2&&limit<=9);for(n=2;n<=limit;n++){total=compFail=diagFail=height3=0;compGap=diagGap=0;F[n-1]=1u<<(n-1);gen(n-2);cout<<"n="<<n<<" total="<<total<<" height3="<<height3<<" comparable failures="<<compFail<<" maxgap="<<compGap<<" diagonal failures="<<diagFail<<" maxgap="<<diagGap<<" PASS\n";}}
