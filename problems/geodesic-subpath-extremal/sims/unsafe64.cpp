// Exhaustive isolated narrow-block replacement certificate, Agent 64.
// Usage: block64 K WIDTH_MASK [first-cut start end), widths 2 + bit.
#include <algorithm>
#include <climits>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <vector>
using U = uint64_t;
using Mask = uint32_t;
constexpr int MAXN=32;
int K,n,off[10],w[10],sel[10][3];
std::vector<std::array<int,3>> choices[10];
U leaves=0; long long minima[3]={LLONG_MAX,LLONG_MAX,LLONG_MAX};
U zeros=0; U maxscore=0;
long long full_g,full_L,full_R,full_T;
void bfs(int s,const Mask* adj,int* d,U* cnt){
    int q[MAXN],h=0,t=0; for(int v=0;v<n;++v){d[v]=-1;cnt[v]=0;}
    q[t++]=s;d[s]=0;cnt[s]=1;
    while(h<t){int u=q[h++]; Mask m=adj[u];
        while(m){int v=__builtin_ctz(m);m&=m-1;
            if(d[v]<0){d[v]=d[u]+1;q[t++]=v;}
            if(d[v]==d[u]+1)cnt[v]+=cnt[u];
        }
    }
    assert(t==n);
}
void visit(){
    Mask adj[MAXN]={};
    auto edge=[&](int u,int v){adj[u]|=Mask(1)<<v;adj[v]|=Mask(1)<<u;};
    for(int j=0;j<w[1];++j)edge(0,off[1]+j);
    for(int j=0;j<w[K];++j)edge(off[K]+j,n-1);
    for(int i=1;i<K;++i)for(int j=0;j<w[i+1];++j){int m=sel[i][j];while(m){int p=__builtin_ctz((unsigned)m);m&=m-1;edge(off[i]+p,off[i+1]+j);}}
    U lc[MAXN]={},rc[MAXN]={};lc[0]=1;rc[n-1]=1;
    for(int i=1;i<=K+1;++i)for(int v=off[i];v<off[i]+w[i];++v){Mask m=adj[v];for(int u=off[i-1];u<off[i];++u)if(m&(Mask(1)<<u))lc[v]+=lc[u];}
    for(int i=K;i>=0;--i)for(int v=off[i];v<off[i]+w[i];++v){Mask m=adj[v];for(int u=off[i+1];u<off[i+1]+w[i+1];++u)if(m&(Mask(1)<<u))rc[v]+=rc[u];}
    assert(lc[n-1]==rc[0]);
    U L=0,R=0,H=n,A=0,B=0;
    for(int u=1;u<n-1;++u){L+=lc[u];R+=rc[u];}
    H+=L+R+lc[n-1];
    int ly[MAXN];for(int i=0;i<=K+1;++i)for(int u=off[i];u<off[i]+w[i];++u)ly[u]=i;
    for(int u=1;u<n-1;++u){int d[MAXN];U c[MAXN];bfs(u,adj,d,c);for(int v=u+1;v<n-1;++v){H+=c[v];
        if(d[v]==ly[u]+ly[v])A+=lc[u]*lc[v];
        if(d[v]==2*(K+1)-ly[u]-ly[v])B+=rc[u]*rc[v];
    }}
    assert(A>=U(w[1]*(w[1]-1)/2)&&B>=U(w[K]*(w[K]-1)/2));
    A-=w[1]*(w[1]-1)/2;B-=w[K]*(w[K]-1)/2;
    long long t=full_T-(long long)lc[n-1],l=full_L-(long long)L,r=full_R-(long long)R;
    assert(t>0&&l>=t&&r>=t);
    long long val[3]={full_g-(long long)H,l+t-(long long)A,r+t-(long long)B};
    for(int i=0;i<3;++i)minima[i]=std::min(minima[i],val[i]);
    if(val[0]<0||val[1]<0||val[2]<0||(K>=3&&val[0]==0)){
        std::cerr<<"BAD "<<K<<" widths";for(int i=1;i<=K;++i)std::cerr<<' '<<w[i];
        std::cerr<<" vals "<<val[0]<<' '<<val[1]<<' '<<val[2]<<'\n';std::exit(1);
    }
    if(val[0]==0)++zeros;
    maxscore=std::max(maxscore,H);++leaves;
}
// A hole xy is safe iff every neighbor of each endpoint is at distance two
// from the other endpoint. This predicate needs only three consecutive cuts.
int rows[10][3];
bool hasSafeHole(int i){
    int a=w[i-1],b=w[i],c=w[i+1],d=w[i+2];
    for(int x=0;x<b;++x)for(int y=0;y<c;++y){
        if((rows[i][x]>>y)&1)continue;
        bool safe=true;
        for(int z=0;z<a;++z)if(((rows[i-1][z]>>x)&1)&&!(rows[i-1][z]&sel[i][y]))safe=false;
        for(int z=0;z<d;++z)if(((sel[i+1][z]>>y)&1)&&!(sel[i+1][z]&rows[i][x]))safe=false;
        for(int z=0;z<c;++z)if(((rows[i][x]>>z)&1)&&!(sel[i][z]&sel[i][y])&&!(rows[i+1][z]&rows[i+1][y]))safe=false;
        for(int z=0;z<b;++z)if(((sel[i][y]>>z)&1)&&!(rows[i][z]&rows[i][x])&&!(sel[i-1][z]&sel[i-1][x]))safe=false;
        if(safe)return true;
    }
    return false;
}
void setRows(int i){for(int x=0;x<w[i];++x){rows[i][x]=0;for(int y=0;y<w[i+1];++y)if((sel[i][y]>>x)&1)rows[i][x]|=1<<y;}}
void rec(int i,int first_lo,int first_hi){
    if(i==K){if(!hasSafeHole(K-1))visit();return;}
    int lo=i==1?first_lo:0,hi=i==1?first_hi:(int)choices[i].size();
    for(int j=lo;j<hi;++j){for(int p=0;p<w[i+1];++p)sel[i][p]=choices[i][j][p];setRows(i);if(i==1||!hasSafeHole(i-1))rec(i+1,first_lo,first_hi);}
}
void make_choices(int i,int j,int lo,int used,std::array<int,3>& v){
    int max=(1<<w[i])-1;
    if(j>=w[i+1]){if(used==max&&v[0]!=max)choices[i].push_back(v);return;}
    assert(j>=0&&j<3);for(int a=lo;a<=max;++a){v[j]=a;make_choices(i,j+1,a,used|a,v);}
}
int main(int argc,char**argv){
    if(argc!=3&&argc!=5)return 2;
    K=std::atoi(argv[1]);int wm=std::atoi(argv[2]);if(K<2||K>7||wm<0||wm>=(1<<K))return 2;
    w[0]=w[K+1]=1;for(int i=1;i<=K;++i)w[i]=2+((wm>>(i-1))&1);
    n=0;for(int i=0;i<=K+1;++i){off[i]=n;n+=w[i];}assert(n<MAXN);
    full_g=n;for(int i=0;i<=K+1;++i){long long p=w[i];for(int j=i+1;j<=K+1;++j){p*=w[j];full_g+=p;}
        full_g+=w[i]*(w[i]-1)/2*((i? w[i-1]:0)+(i<K+1?w[i+1]:0));}
    full_L=full_R=0;full_T=1;long long p=1;for(int i=1;i<=K;++i){p*=w[i];full_L+=p;}full_T=p;p=1;for(int i=K;i>=1;--i){p*=w[i];full_R+=p;}
    for(int i=1;i<K;++i){std::array<int,3> v{};make_choices(i,0,1,0,v);assert(!choices[i].empty());}
    int lo=argc==5?std::atoi(argv[3]):0,hi=argc==5?std::atoi(argv[4]):(int)choices[1].size();
    if(lo<0||hi>(int)choices[1].size()||lo>=hi)return 2;
    U expected=hi-lo;for(int i=2;i<K;++i)expected*=choices[i].size();
    for(int y=0;y<w[1];++y)sel[0][y]=1;
    sel[K][0]=(1<<w[K])-1;setRows(0);setRows(K);
    rec(1,lo,hi);assert(leaves<=expected);
    std::cout<<K<<' '<<wm<<' '<<lo<<' '<<hi<<' '<<leaves<<' '<<minima[0]<<' '<<minima[1]<<' '<<minima[2]<<' '<<zeros<<' '<<maxscore<<'\n';
}
