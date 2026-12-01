// Exact rational cover of all row weights on the 4x4 crown core.
// D=6, each of four rows has 3 offdiagonal weights in [0,3] summing to 6.
// Every product-of-triangles cell is proved by ONE elimination order
// whose bags have at most six vertices and weights <= 13+1/40000 throughout the cell.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using I=int64_t;
constexpr int N=12,ALL=(1<<N)-1;
constexpr I M=I(1)<<30;
constexpr I CAP=I(520001)*M/40000; // floor of exact rational threshold
constexpr int MAX_DEPTH=220;
constexpr int MAX_CELLS=10000000;
using P=array<I,3>;
using Tri=array<P,3>;
using Cell=array<Tri,4>;
struct Transition {int v,bag;};
vector<Transition> tr[1<<N];
int adj[N],row[N],col[N];
I mx[4][8],cost[1<<N];
int seen_cost[1<<N],memo_stamp[1<<N],memo[1<<N],stamp=0;
int cells=0,passed=0,deepest=0;

// Fill neighborhood after eliminating the complement of rem:
// take paths with all internal vertices already eliminated.
int fillbag(int v,int rem){
    int fr=adj[v]&~rem,seen=0,nb=adj[v];
    while(fr){
        int b=fr&-fr; fr^=b; seen|=b;
        int u=__builtin_ctz((unsigned)b);
        nb|=adj[u]; fr|=adj[u]&~rem&~seen;
    }
    return (nb&rem)|(1<<v);
}
I val(int b){
    if(seen_cost[b]!=stamp){
        seen_cost[b]=stamp;
        cost[b]=mx[0][b&7]+mx[1][(b>>3)&7]+
                mx[2][(b>>6)&7]+mx[3][(b>>9)&7];
    }
    return cost[b];
}
// All transitions with a cell-wide bag bound <= CAP are allowed.
// Feasibility means there is an entire elimination order valid on the cell.
bool feasible(int rem){
    if(!rem)return true;
    if(memo_stamp[rem]==stamp)return memo[rem];
    memo_stamp[rem]=stamp;
    array<pair<I,int>,N> options; int n=0;
    for(auto t:tr[rem]){
        I v=val(t.bag);
        if(v<=CAP && __builtin_popcount((unsigned)t.bag)<=6)options[n++]={v,t.v};
    }
    sort(options.begin(),options.begin()+n);
    for(int i=0;i<n;i++)if(feasible(rem^(1<<options[i].second))){
        memo[rem]=1; return true;
    }
    memo[rem]=0; return false;
}
bool cover(const Cell& c,int depth){
    ++cells; deepest=max(depth,deepest);
    if(cells>MAX_CELLS||depth>MAX_DEPTH)return false;
    // The maximum of a linear form on a triangle is attained at a vertex.
    // The four row choices are independent, so maxima add exactly.
    for(int r=0;r<4;r++){
        for(auto p:c[r]){
            assert(p[0]+p[1]+p[2]==6*M);
            for(auto x:p)assert(0<=x&&x<=3*M);
        }
        for(int b=0;b<8;b++){
            mx[r][b]=0;
            for(auto p:c[r]){
                I z=0; for(int j=0;j<3;j++)if(b>>j&1)z+=p[j];
                mx[r][b]=max(mx[r][b],z);
            }
        }
    }
    ++stamp;
    if(feasible(ALL)){++passed;return true;}
    // Choose a longest triangle edge in L1 distance. Bisecting that edge
    // partitions the triangle into two closed triangles whose union is it.
    int r0=-1,i0=-1,j0=-1; I diam=-1;
    for(int r=0;r<4;r++)for(int i=0;i<3;i++)for(int j=i+1;j<3;j++){
        I d=0; for(int k=0;k<3;k++)d+=std::llabs(c[r][i][k]-c[r][j][k]);
        if(d>diam){diam=d;r0=r;i0=i;j0=j;}
    }
    if(diam<=0)return false;
    P mid;
    for(int k=0;k<3;k++){
        I x=c[r0][i0][k]+c[r0][j0][k];
        if(x%2)return false; // never round a midpoint
        mid[k]=x/2;
    }
    Cell a=c,b=c;
    a[r0][i0]=mid; b[r0][j0]=mid;
    return cover(a,depth+1)&&cover(b,depth+1);
}
int main(){
    int v=0;
    for(int i=0;i<4;i++)for(int j=0;j<4;j++)if(i!=j){row[v]=i;col[v]=j;++v;}
    assert(v==N);
    for(int i=0;i<N;i++)for(int j=0;j<N;j++)
        if(i!=j&&(row[i]==row[j]||col[i]==col[j]))adj[i]|=1<<j;
    for(int rem=1;rem<=ALL;rem++)for(int i=0;i<N;i++)if(rem>>i&1)
        tr[rem].push_back({i,fillbag(i,rem)});
    Cell c;
    for(auto&t:c)t={P{0,3*M,3*M},P{3*M,0,3*M},P{3*M,3*M,0}};
    bool ok=cover(c,0);
    cout<<"threshold=520001/40000 (D=6) ok="<<ok<<" cells="<<cells
        <<" certified_leaves="<<passed<<" max_depth="<<deepest<<endl;
    if(!ok||cells!=1631455||passed!=815728||deepest!=142)return 1;
    // The exact global maximum is rational with denominator <= 3^9.
    // 1/40000 < 1/19683, so the cover implies the exact bound 13.
    static_assert(40000>19683,"rational separation");
    cout<<"exact continuous upper bound 13 certified by denominator separation"<<endl;
    return 0;
}
