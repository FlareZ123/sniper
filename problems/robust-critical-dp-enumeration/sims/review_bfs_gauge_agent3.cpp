// Agent3 independent review of robust-critical DP enumeration, 2026-12-04.
// No dependencies beyond C++17; compile g++ -O3 -std=c++17 review_bfs_gauge_agent3.cpp -o check.
// Alternative BFS tree at root 6, simultaneous S3 conjugation orbit count,
// direct vertex-assignment backtracking with MRV; no author's bitmask checker.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
constexpr int N=9, M=16;
using Edge=pair<int,int>;
const array<Edge,M> edges={{{0,4},{0,8},{0,1},{0,3},{1,4},{1,2},{1,6},{2,6},
                            {2,7},{3,6},{3,7},{3,8},{4,5},{5,8},{5,6},{6,7}}};
const array<Edge,8> tree={{{1,6},{2,6},{3,6},{5,6},{6,7},{0,1},{1,4},{3,8}}};
vector<int> freeEdges;
vector<array<int,3>> perms;
int inversePerm3[6][3], conj3[6][6];
array<int,M> state3;
array<int,N> color;
vector<pair<int,int>> adj[N];
uint64_t nodes=0;
long long backtrack3(int filled){
    ++nodes;
    if(filled==N)return 1;
    int v=-1,mask=0,best=4;
    for(int u=0;u<N;++u) if(color[u]<0){
        int allowed=7;
        for(auto [w,e]:adj[u])if(color[w]>=0){
            int forbidden=(edges[e].first==w?perms[state3[e]][color[w]]:inversePerm3[state3[e]][color[w]]);
            allowed &= ~(1<<forbidden);
        }
        int count=__builtin_popcount((unsigned)allowed);
        if(count==0)return 0;
        if(count<best){best=count;mask=allowed;v=u;}
    }
    long long total=0;
    for(int c=0;c<3;++c)if(mask&(1<<c)){
        color[v]=c;
        total+=backtrack3(filled+1);
    }
    color[v]=-1;
    return total;
}
int encode(const array<int,8>& a){int r=0;for(int x:a)r=6*r+x;return r;}
array<int,8> decode(int x){array<int,8>a{};for(int i=7;i>=0;--i){a[i]=x%6;x/=6;}return a;}
long long countOrdinary(int q,int omitted=-1,int twist=-1,int swapA=0,int swapB=1){
    // Full vertex-label scan, separate from MRV algorithm.
    int states=1;for(int v=0;v<N;++v)states*=q;
    long long total=0;
    for(int code=0;code<states;++code){
        int z=code;array<int,N>a{};
        for(int v=0;v<N;++v){a[v]=z%q;z/=q;}
        bool good=true;
        for(int e=0;e<M;++e){
            if(e==omitted)continue;
            auto [u,v]=edges[e];int f=a[u];
            if(e==twist){if(f==swapA)f=swapB;else if(f==swapB)f=swapA;}
            if(f==a[v]){good=false;break;}
        }
        total+=good;
    }
    return total;
}
long long contraction(int q,int edge){
    int states=1;for(int v=0;v<N;++v)states*=q;
    long long total=0;
    for(int code=0;code<states;++code){
        int z=code;array<int,N>a{};
        for(int v=0;v<N;++v){a[v]=z%q;z/=q;}
        if(a[edges[edge].first]!=a[edges[edge].second])continue;
        bool good=true;
        for(int e=0;e<M;++e)if(e!=edge&&a[edges[e].first]==a[edges[e].second]){good=false;break;}
        total+=good;
    }
    return total;
}
int main(){
    array<int,3> p={0,1,2};
    do {perms.push_back(p);}while(next_permutation(p.begin(),p.end()));
    assert(perms.size()==6 && perms[0]==(array<int,3>{0,1,2}));
    for(int i=0;i<6;++i)for(int c=0;c<3;++c)inversePerm3[i][perms[i][c]]=c;
    for(int g=0;g<6;++g)for(int i=0;i<6;++i){
        array<int,3> cp{};
        for(int c=0;c<3;++c)cp[c]=perms[g][perms[i][inversePerm3[g][c]]];
        conj3[g][i]=find(perms.begin(),perms.end(),cp)-perms.begin();
    }
    // Independently validate alternative tree, graph simplicity, and connectivity.
    set<Edge> seen,ts(tree.begin(),tree.end());
    int ds[N];iota(ds,ds+N,0);
    auto root=[&](int v){while(ds[v]!=v)v=ds[v];return v;};
    for(auto [u,v]:tree){assert(root(u)!=root(v));ds[root(u)]=root(v);}
    for(int v=0;v<N;++v)assert(root(v)==root(0));
    for(int e=0;e<M;++e){
        auto [u,v]=edges[e];assert(u<v&&seen.insert(edges[e]).second);
        adj[u].push_back({v,e});adj[v].push_back({u,e});
        if(!ts.count(edges[e]))freeEdges.push_back(e);
    }
    assert(freeEdges.size()==8);for(auto e:tree)assert(seen.count(e));
    constexpr int TOTAL=1679616; // 6^8
    map<long long,long long> histogram,orbHist;
    long long reps=0,weighted=0,bad=0;map<int,long long> orbitSizes;
    for(int code=0;code<TOTAL;++code){
        auto a=decode(code);
        set<int> orbit;
        for(int g=0;g<6;++g){
            array<int,8>b{};for(int j=0;j<8;++j)b[j]=conj3[g][a[j]];
            orbit.insert(encode(b));
        }
        if(code!=*orbit.begin())continue;
        ++reps;weighted+=orbit.size();orbitSizes[orbit.size()]++;
        state3.fill(0);for(int j=0;j<8;++j)state3[freeEdges[j]]=a[j];
        color.fill(-1);
        auto count=backtrack3(0);
        histogram[count]+=orbit.size();orbHist[count]++;
        if(count==0){++bad;assert(code==0&&orbit.size()==1);}
    }
    assert(weighted==TOTAL && bad==1 && histogram[0]==1);
    assert(reps==282251); // Burnside: (6^8+3*2^8+2*3^8)/6
    cout<<"normalized full covers "<<weighted<<", orbit representatives "<<reps<<", zero orbit "<<bad<<", MRV nodes "<<nodes<<"\n";
    for(auto [k,v]:orbitSizes)cout<<"orbit size "<<k<<" representatives "<<v<<"\n";
    cout<<"histogram\n";for(auto [k,v]:histogram)cout<<k<<" "<<v<<" "<<orbHist[k]<<"\n";
    assert(countOrdinary(3)==0);auto p4=countOrdinary(4);assert(p4==1512);
    cout<<"P(G,4) "<<p4<<"\n";
    for(int e=0;e<M;++e){
        auto c3=countOrdinary(3,e);assert(c3>0);
        auto c4=contraction(4,e);
        auto tw=countOrdinary(4,-1,e);
        assert(tw==p4+c4/2-p4/6);
        if(edges[e]==Edge{4,5})assert(c4==456&&tw==1488);
        cout<<edges[e].first<<edges[e].second<<" edge-deleted P3 "<<c3<<" contracted P4 "<<c4<<" twisted P4 "<<tw<<"\n";
    }
    cout<<"PASS\n";
}
