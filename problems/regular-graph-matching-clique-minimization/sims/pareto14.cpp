// Exact enumeration of simple regular graphs, one lexicographically maximal
// upper-triangular adjacency word per isomorphism class. No external graph package.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <vector>
#include <chrono>
using namespace std;
using U64=uint64_t;
constexpr int N=14;
using Poly=array<int,N/2+1>;
int n,d,deg[N],adj[N];
U64 total=0;
vector<Poly> pareto[2];
int choosematch[N+1][N/2+1];
Poly memo[1<<N]; uint32_t stamp[1<<N]={},epoch=0;

// Exact matching polynomial: pivot vertex is unmatched or matched to a neighbor.
Poly const& match(int S){
    if(stamp[S]==epoch)return memo[S];
    stamp[S]=epoch; auto &p=memo[S];
    if(!S){p={1};return p;}
    int v=__builtin_ctz(S),R=S&(S-1),K=adj[v]&R;
    p=match(R);
    int kmax=__builtin_popcount((unsigned)S)/2;
    while(K){int u=K&-K;K^=u;auto const&q=match(R^u);
        for(int k=1;k<=kmax;++k)p[k]+=q[k-1];}
    return p;
}
bool dominated(Poly const& a,Poly const& b){for(int j=3;j<=n/2;++j)if(a[j]>b[j])return false;return true;}
void push(int k,Poly const& p){auto &v=pareto[k];for(auto const&q:v)if(dominated(q,p))return;v.erase(remove_if(v.begin(),v.end(),[&](Poly const&q){return dominated(p,q);}),v.end());v.push_back(p);}
void emit(){
    ++epoch; assert(epoch!=0); ++total;
    for(int v=0;v<n;++v)assert(__builtin_popcount((unsigned)adj[v])==d);
    auto const&p=match((1<<n)-1);push(0,p);Poly q{};for(int k=0;k<=n/2;++k){long long x=0;for(int j=0;j<=k;++j)x+=(j%2?-1LL:1LL)*p[j]*choosematch[n-2*j][k-j];assert(x>=0);q[k]=x;}push(1,q);
    if(total%1000000==0)cerr<<"progress "<<n<<" "<<d<<" "<<total<<" pareto "<<pareto[0].size()<<" "<<pareto[1].size()<<endl;
}

// Known rows are 0,...,known-1. Test whether some relabeling using known
// rows has a strictly larger prefix. Ordered groups are sets of vertices
// with equal adjacency columns to already selected rows, 1 before 0.
bool larger(int depth,int known,int ng,const int* groups){
    if(depth>=known)return false;
    assert(ng>0);
    int available=groups[0]&((1<<known)-1);
    while(available){
        int bit=available&-available;available^=bit;int u=__builtin_ctz(bit);
        int next[N],nn=0,pos=depth+1,comp=0;
        for(int j=0;j<ng;++j){
            int block=groups[j]&~bit;if(!block)continue;
            int yes=block&adj[u],no=block&~adj[u];
            int k=__builtin_popcount((unsigned)yes),l=__builtin_popcount((unsigned)no);
            if(yes)next[nn++]=yes;
            if(no)next[nn++]=no;
            int orig=(adj[depth]>>pos)&((1<<(k+l))-1),expected=(1<<k)-1;
            if(!comp&&orig!=expected){int b=__builtin_ctz(orig^expected);comp=(expected>>b&1)?1:-1;}
            pos+=k+l;
        }
        if(comp>0)return true;
        if(!comp&&larger(depth+1,known,nn,next))return true;
    }
    return false;
}

void generate(int v,int ends);
// For each consecutive equal-prefix block, choose k neighbors, putting them
// first. ends/newends mark block endpoints. The row sum must equal deg[v].
void choose(int v,int pos,int ends,int remain,int newends,int nb){
    if(pos==n){
        if(remain!=0)return;
        for(int x=nb;x;x&=x-1){int j=__builtin_ctz(x);--deg[j];adj[j]|=1<<v;}
        adj[v]|=nb;generate(v+1,newends);adj[v]^=nb;
        for(int x=nb;x;x&=x-1){int j=__builtin_ctz(x);++deg[j];adj[j]^=1<<v;}
        return;
    }
    assert((ends>>pos)!=0);
    int end=__builtin_ctz(ends>>pos)+pos,size=end-pos+1;
    int low=max(0,remain-(n-end-1)),high=min(size,remain);
    if(deg[pos]==0)high=0;
    if(deg[pos]==n-v-1)low=size;
    for(int k=low;k<=high;++k){
        int nextends=newends|(1<<end);
        if(k>0&&k<size)nextends|=1<<(pos+k-1);
        choose(v,end+1,ends,remain-k,nextends,nb|(((1<<k)-1)<<pos));
    }
}
void generate(int v,int ends){
    for(int j=v;j<n;++j)if(deg[j]<0||deg[j]>n-v-1)return;
    // Any witness to a larger prefix excludes a globally maximal word.
    if(v>=3){int all=(1<<n)-1;if(larger(0,v,1,&all))return;}
    if(v==n){emit();return;}
    // Necessary degree inequalities; count internal and crossing edges of
    // the k remaining vertices with largest residual degrees.
    int dd[N+2];for(int j=v;j<n;++j)dd[j-v]=deg[j];
    sort(dd,dd+n-v,greater<int>());
    int s=0;for(int k=1;k<=n-v;++k){s+=dd[k-1];int t=k*(k-1);
        for(int j=k;j<n-v;++j)t+=min(k,dd[j]);
        if(s>t)return;}
    choose(v,v+1,ends,deg[v],0,0);
}
int main(int argc,char**argv){
    if(argc!=3)return 2;
    n=atoi(argv[1]);d=atoi(argv[2]);
    if(n<1||n>N||d<0||d>=n||(n*d)%2)return 2;
    for(int i=0;i<n;++i)deg[i]=d;
    for(int a=0;a<=N;++a){choosematch[a][0]=1;for(int k=1;2*k<=a;++k){long long x=1;for(int i=0;i<2*k;++i)x*=a-i;for(int i=1;i<=k;++i)x/=2*i;choosematch[a][k]=x;}}
    generate(0,1<<(n-1));
    for(int k=0;k<2;++k){cout<<n<<" "<<(k?n-1-d:d)<<" "<<total<<" "<<pareto[k].size()<<"\n";sort(pareto[k].begin(),pareto[k].end());for(auto const&p:pareto[k]){for(int j=0;j<=n/2;++j)cout<<p[j]<<" ";cout<<"\n";}}
}
