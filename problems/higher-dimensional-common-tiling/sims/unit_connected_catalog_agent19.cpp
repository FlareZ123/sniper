// Exact matching-connected planar unit-triangle catalogue, using width <= M/4+1.
// Usage: unit_connected_catalog MASS; stdout normalized row words, stderr counts.
#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using U=std::uint32_t;
using Count=std::uint64_t;
int N,M; U top; Count visits=0,raw=0,shapes=0; std::vector<U> path;
bool connected(){
    int w=path.size();std::vector<int> par(w*N,-1);
    auto root=[&](int a){while(par[a]>=0)a=par[a];return a;};
    auto un=[&](int a,int b){a=root(a);b=root(b);if(a==b)return;if(par[a]>par[b])std::swap(a,b);par[a]+=par[b];par[b]=a;};
    U a=0,b=0;
    for(int x=0;x<w;x++){
        U r=path[x];
        for(int y=0;y<N;y++)if(r>>y&1){
            if(a>>y&1)un(x*N+y,(x-1)*N+y);
            if(b>>y&1)un(x*N+y,(x-1)*N+y-1);
        }
        for(int y=0;y<N;y++)if(r>>y&1){un(x*N+y,x*N+y+1);y++;}
        a=r^a;b=(r^b)<<1;
    }
    for(int x=0;x<w;x++)for(int y=0;y<N;y++)if(path[x]>>y&1)return par[root(x*N+y)]==-M;
    return false;
}
void walk(U a,U b,int rem,U used);
void gen(int i,U r,int count,U must,U ban,U a,U b,int rem,U used){
    if(i==N){
        if(!r)return;
        int nr=rem-count;U aa=r^a,bb=(r^b)<<1;
        if(__builtin_popcount(aa|bb)>nr)return;
        // If arrivals differ, at least one further nonzero cut is needed;
        // its matching count is positive and even, costing >=4 points.
        if(aa!=bb&&nr<__builtin_popcount(aa)+4)return;
        path.push_back(r);walk(aa,bb,nr,used|r);path.pop_back();return;
    }
    if(!(must&(1u<<i)))gen(i+1,r,count,must,ban,a,b,rem,used);
    if(i+1<N&&count+2<=rem&&!(ban&(3u<<i)))gen(i+2,r|(3u<<i),count+2,must,ban,a,b,rem,used);
}
void walk(U a,U b,int rem,U used){
    ++visits;
    if(!path.empty()&&!(a|b)){
        if(rem==0&&(used&1)){++raw;if(connected()){++shapes;for(U r:path)std::cout<<r<<' ';std::cout<<'\n';}}
        return;
    }
    if(rem<=0||path.size()>=std::size_t(N))return;
    U must=a|b,ban=top&~b;if(must&ban)return;
    gen(0,0,0,must,ban,a,b,rem,used);
}
int main(int argc,char**argv){
    if(argc!=2)return 2;M=std::atoi(argv[1]);
    if(M<8||M>64||M%8)return 2;
    N=M/4+1;top=1u<<(N-1);walk(0,0,M,0);
    std::cerr<<M<<' '<<visits<<' '<<raw<<' '<<shapes<<'\n';
}
