// Exact sparse weighted geometric sign certificate. Compile without -DNDEBUG.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <queue>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
using I=int64_t; using U=uint64_t;
#ifndef GEO_BITS
#define GEO_BITS 56
#endif
constexpr int BITS=GEO_BITS; constexpr I DEN=I(1)<<BITS;
constexpr int MAXN=8;
int n; string signs; int si=-1,sj=-1;
using H=array<int,MAXN>;
struct Ray{ H h; I w; };
U key(const H &h){U k=0; for(int j=0;j<n;++j){assert(-128<=h[j]&&h[j]<128); k|=U(h[j]+128)<<(8*j);}return k;}
H decode(U k){H h{};for(int j=0;j<n;++j)h[j]=int((k>>(8*j))&255)-128;return h;}
H neg(H h){for(int j=0;j<n;++j)h[j]=-h[j];return h;}
bool firstpos(const H&h){for(int j=0;j<n;++j)if(h[j])return h[j]>0;assert(false);return false;}
struct Data{I base=0,opp=0; vector<Ray>L,R;};
Data build(int pc,int nc){
    unordered_map<U,I> m; Data d; H h{};
    auto rec=[&](auto&&self,int j,int sum,int exp)->void{
        if(j==n){
            if(exp>BITS)return;
            assert(exp>=0);I w=I(1)<<(BITS-exp);
            H z=h; if(si>=0)z[sj]+=z[si]; int mn=0,mx=0,g=0;for(int t=0;t<n;++t){mn=min(mn,z[t]);mx=max(mx,z[t]);g=gcd(g,abs(z[t]));}
            if(mn==0){if(mx>0)d.base+=w;return;}if(mx==0)return;
            H v=z;for(int t=0;t<n;++t)v[t]/=g;m[key(v)]+=w;return;
        }
        int s=signs[j]=='+'?1:-1;int cap=s>0?pc:nc;
        for(int x=-1;x<=cap;++x){h[j]=sum+s*x;self(self,j+1,h[j],exp+x+2-(s>0&&x==pc));}
    };rec(rec,0,0,0);
    for(auto [k,w]:m){H h=decode(k);auto q=m.find(key(neg(h)));I u=q==m.end()?0:q->second;bool p=firstpos(h);if(p)d.opp+=min(u,w);if(w>u)(p?d.L:d.R).push_back({h,w-u});}
    auto order=[](const Ray&a,const Ray&b){if(a.w!=b.w)return a.w>b.w;return a.h<b.h;};
    sort(d.L.begin(),d.L.end(),order);sort(d.R.begin(),d.R.end(),order);return d;
}
// Exact compatibility by intersecting the rational lower and upper bounds on lambda.
bool compatible(const H&a,const H&b){
    int ln=0,ld=1,un=1,ud=0;
    for(int j=0;j<n;++j){int x=a[j],y=b[j];
        if(y==0){if(x<0)return false;}
        else if(y>0){if(x<0&&(-x)*ld>ln*y){ln=-x;ld=y;}}
        else{if(x<=0)return false;if(ud==0||x*ud<un*(-y)){un=x;ud=-y;}}
        if(ud&&ln*ud>un*ld)return false;
    }return true;
}
// Independent checker: choose the largest lower endpoint, or an available
// positive upper endpoint if the lower endpoint is zero. Directly test all inequalities.
bool verify(const H&a,const H&b){
    int p=0,q=1;for(int j=0;j<n;++j)if(a[j]<0){if(b[j]<=0)return false;if((-a[j])*q>p*b[j]){p=-a[j];q=b[j];}}
    if(p==0){p=1;q=1;for(int j=0;j<n;++j)if(b[j]<0){if(a[j]<=0)return false;if(a[j]*q<p*(-b[j])){p=a[j];q=-b[j];}}}
    if(p<=0)return false;for(int j=0;j<n;++j)if(q*a[j]+p*b[j]<0)return false;return true;
}
struct Edge{int v,rev; I cap;};
struct Flow{
    vector<vector<Edge>> g;vector<int>lev,it;int S,T;I total=0;
    Flow(int N):g(N),lev(N),it(N),S(N-2),T(N-1){}
    void add(int u,int v,I c){int a=g[u].size(),b=g[v].size();g[u].push_back({v,b,c});g[v].push_back({u,a,0});}
    bool bfs(){fill(lev.begin(),lev.end(),-1);queue<int>q;q.push(S);lev[S]=0;while(!q.empty()){int u=q.front();q.pop();for(auto&e:g[u])if(e.cap>0&&lev[e.v]<0){lev[e.v]=lev[u]+1;q.push(e.v);}}return lev[T]>=0;}
    I dfs(int u,I lim){if(u==T)return lim;for(int &i=it[u];i<(int)g[u].size();++i){auto&e=g[u][i];if(e.cap&&lev[e.v]==lev[u]+1){I f=dfs(e.v,min(lim,e.cap));if(f){e.cap-=f;g[e.v][e.rev].cap+=f;return f;}}}return 0;}
    void run(I target){while(total<target&&bfs()){fill(it.begin(),it.end(),0);while(total<target){I f=dfs(S,target-total);if(!f)break;total+=f;}}}
};
I solve(const Data&d,I goal,int k){
    const int a=d.L.size(),b=d.R.size(),v=a+b;Flow f(v+2);
    if(goal<=0)return 0;
    for(int i=0;i<a;++i)f.add(v,i,d.L[i].w);
    for(int j=0;j<b;++j)f.add(a+j,v+1,d.R[j].w);
    // Initial graph has no pair edges. Every iteration adds a bounded
    // number of compatible edges crossing the current residual cut.
    f.bfs();long long edges=0;int rounds=0;
    while(f.total<goal){
        vector<int>R;for(int j=0;j<b;++j)if(f.lev[a+j]<0)R.push_back(j);
        long long added=0;
        for(int i=0;i<a;++i)if(f.lev[i]>=0){int count=0;
            for(int j:R)if(compatible(d.L[i].h,d.R[j].h)){
                f.add(i,a+j,DEN);++added;if(++count==k)break;
            }
        }
        if(!added)break;edges+=added;++rounds;f.run(goal);
        if(f.total<goal)assert(!f.bfs());
    }
    // Exact independent primal witness: every used pairing meets the ray
    // inequality, and all row/column capacity constraints hold.
    vector<I>u(a),w(b);I total=0;
    for(int i=0;i<a;++i)for(auto&e:f.g[i])if(a<=e.v&&e.v<v){I p=f.g[e.v][e.rev].cap;if(!p)continue;int j=e.v-a;assert(verify(d.L[i].h,d.R[j].h));u[i]+=p;w[j]+=p;total+=p;}
    for(int i=0;i<a;++i)assert(u[i]<=d.L[i].w);for(int j=0;j<b;++j)assert(w[j]<=d.R[j].w);assert(total==f.total);
    cerr<<" rounds="<<rounds<<" edges="<<edges;return total;
}
int main(int argc,char**argv){
    if(argc!=6&&argc!=7&&argc!=9){cerr<<"usage: geo n first last positive_cap negative_cap [max_rays_per_side [i j]]\n";return 2;}
    n=atoi(argv[1]);int first=atoi(argv[2]),last=atoi(argv[3]),pc=atoi(argv[4]),nc=atoi(argv[5]);assert(n>0&&n<=MAXN&&first>=0&&last<=1<<n&&first<last&&pc>=1&&nc>=1&&n*max(pc,nc)<128);
    if(argc==9){si=atoi(argv[7]);sj=atoi(argv[8]);assert(si>=0&&sj>=0&&si<n&&sj<n&&si!=sj);} I target=(DEN-(DEN>>(2*n)))/3;int fails=0;
    for(int m=first;m<last;++m){signs="";for(int j=n-1;j>=0;--j)signs+=(m>>j&1)?'-':'+';auto d=build(pc,nc);cerr<<m<<" "<<signs<<" base="<<d.base<<" opposite="<<d.opp<<" rays="<<d.L.size()<<","<<d.R.size();if(argc>=7){size_t lim=stoul(argv[6]);if(d.L.size()>lim)d.L.resize(lim);if(d.R.size()>lim)d.R.resize(lim);}I gain=solve(d,target-d.base-d.opp,8);I total=d.base+d.opp+gain;cerr<<" gain="<<gain<<" margin="<<total-target<<"\n";cout<<m<<" "<<signs<<" "<<pc<<" "<<nc<<" "<<si<<","<<sj<<" "<<total<<" "<<target<<" "<<(total>=target?"PASS":"FAIL")<<endl;fails+=(total<target);}
    return fails?1:0;
}
