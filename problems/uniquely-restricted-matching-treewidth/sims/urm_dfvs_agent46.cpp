#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <random>
#include <vector>
using U=uint64_t;
// Each row and column has five slots q1,q2,a,b,c per original vertex.
// This diagnostic independently optimizes URM using singleton-row peeling.
static bool peelable(const std::vector<U>& rows,U cols){
    while(cols){
        U singleton=0;
        for(U r:rows){U x=r&cols;if(x && !(x&(x-1)))singleton|=x;}
        if(!singleton)return false;
        cols&=~singleton;
    }
    return true;
}
static std::vector<U> gadget(const std::vector<U>& adj){
    int n=adj.size(); std::vector<U> rows(5*n);
    for(int v=0;v<n;v++){
        int s=5*v; for(int i=0;i<5;i++)rows[s+i]=U(1)<<(s+i);
        for(int i=0;i<2;i++) rows[s+i]|=(U(3)<<(s+2));
        for(int i=2;i<4;i++) rows[s+i]|=U(1)<<(s+4);
        for(int w=0;w<n;w++)if((adj[v]>>w)&1)rows[s+4]|=U(3)<<(5*w);
    }
    return rows;
}
static bool acyclic(const std::vector<U>& adj,U vertices){
    while(vertices){
        U sinks=0;
        for(int v=0;v<(int)adj.size();v++)if(((vertices>>v)&1)&&!(adj[v]&vertices))sinks|=U(1)<<v;
        if(!sinks)return false;
        vertices&=~sinks;
    }
    return true;
}
static int dfvs(const std::vector<U>& adj){
    int n=adj.size(), best=n; U all=(U(1)<<n)-1;
    for(U s=0;s<=all;s++){int k=__builtin_popcountll(s);if(k<best && acyclic(adj,all^s))best=k;}
    return best;
}
static bool some_removal(const std::vector<U>& rows,U cols,int pos,int k){
    if(k==0)return peelable(rows,cols);
    int b=rows.size();
    for(int j=pos;j<=b-k;j++)if(some_removal(rows,cols^(U(1)<<j),j+1,k-1))return true;
    return false;
}
static int deficit(const std::vector<U>& adj){
    auto rows=gadget(adj); int m=rows.size(); U all=(U(1)<<m)-1;
    for(int k=0;k<=m;k++)if(some_removal(rows,all,0,k))return k;
    assert(false);return -1;
}
static void check(const std::vector<U>& adj){
    int f=dfvs(adj), d=deficit(adj);assert(f==d);
}
int main(){
    uint64_t total=0; std::array<uint64_t,5> bins{};
    for(int n=1;n<=4;n++){
        int arcs=n*(n-1);uint64_t N=U(1)<<arcs;
        for(U mask=0;mask<N;mask++){
            std::vector<U> adj(n);int at=0;
            for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(i!=j){if(mask&(U(1)<<at))adj[i]|=U(1)<<j;at++;}
            check(adj);bins[dfvs(adj)]++;total++;
        }
        std::cout<<"all loopless digraphs n="<<n<<" count="<<N<<" PASS\n";
    }
    std::cout<<"total="<<total<<" FVS histogram";for(auto b:bins)std::cout<<" "<<b;std::cout<<"\n";
    std::mt19937_64 rng(20261205); uint64_t random=0;
    for(int n=5;n<=7;n++)for(int t=0;t<80;t++){
        std::vector<U> adj(n);int pct=10+(t%4)*15;
        for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(i!=j && rng()%100<(U)pct)adj[i]|=U(1)<<j;
        check(adj);random++;
    }
    std::cout<<"seed 20261205, random n=5..7 cases="<<random<<" PASS\n";
}
