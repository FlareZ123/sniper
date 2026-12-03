#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <utility>
#include <vector>
using namespace std;
using U=uint32_t;
constexpr int N=15;
array<U,N> adj{};
array<vector<pair<U,int>>,N> blocks;
array<int,1<<N> memo{},seen{};
int epoch=0,n,D;
uint64_t count_graphs=0;
int minimum=0;
array<U,N> witness{};
int pop(U s){return __builtin_popcount(s);}
int first(U s){return __builtin_ctz(s);}
int solve(U S){
    if(!S)return 1;
    if(seen[S]==epoch)return memo[S];
    int v=first(S),z=0;
    for(auto [b,w]:blocks[v])if((S&b)==b)z+=w*solve(S^b);
    seen[S]=epoch;return memo[S]=z;
}
void addblock(U m,int w){
    if(!w)return;
    for(U t=m;t;t&=t-1)blocks[first(t)].push_back({m,w});
}
void evaluate(){
    ++count_graphs;++epoch;
    for(int i=0;i<n;++i)blocks[i].clear();
    int d2=0;
    for(int i=0;i<n;++i){
        int deg=pop(adj[i]);assert(deg==2||deg==3);d2+=(deg==2);
        addblock(1u<<i,3-deg);
        for(U t=adj[i];t;t&=t-1){int j=first(t);assert(adj[j]>>i&1);if(j>i)addblock((1u<<i)|(1u<<j),3);}
        for(U s=adj[i];s;s=(s-1)&adj[i])if(pop(s)>=2)addblock(s|(1u<<i),3);
    }
    assert(d2==D && pop(adj[0])==2);
    int w=solve((1u<<n)-1);
    if(w<minimum){minimum=w;witness=adj;}
}
void gen(int i,int m,int low){
    if(i==n){if(m==n&&low==D)evaluate();return;}
    if(i>=m||low>D||low+n-i<D)return;
    U opts=0;
    for(int j=i+1;j<m;++j)if(!(adj[i]>>j&1)&&pop(adj[j])<3)opts|=1u<<j;
    for(int deg=2;deg<=3;++deg){
        if(i==0&&deg!=2)continue;
        if(deg==2&&low==D)continue;
        if(deg==3&&low+n-i==D)continue;
        int need=deg-pop(adj[i]);if(need<0)continue;
        for(U s=opts;;s=(s-1)&opts){
            int k=pop(s),a=need-k;
            if(a>=0&&m+a<=n&&!(i+1==m+a&&m+a<n)){
                U t=s|(((1u<<a)-1)<<m);
                adj[i]|=t;
                for(U q=t;q;q&=q-1)adj[first(q)]|=1u<<i;
                gen(i+1,m+a,low+(deg==2));
                adj[i]^=t;
                for(U q=t;q;q&=q-1)adj[first(q)]^=1u<<i;
            }
            if(!s)break;
        }
    }
}
int main(){
    vector<pair<int,int>> cases={{3,1},{3,3},{5,1},{5,3},{5,5},{7,1},{7,3},{7,5},{9,1},{9,3},{9,5},{11,1},{11,3},{11,5},{13,1},{13,3},{15,1}};
    for(auto [nn,dd]:cases){
        n=nn;D=dd;adj.fill(0);count_graphs=0;minimum=numeric_limits<int>::max();
        gen(0,1,0);
        cout<<n<<" "<<D<<" "<<count_graphs<<" "<<(count_graphs?minimum:0);
        if(count_graphs)for(int j=0;j<n;++j)cout<<" "<<witness[j];
        cout<<endl;
    }
}
