// Exhaustive independently coded small-excess spectrum checker.
// g++ -O3 -std=c++17 kernel_check46.cpp -o kernel46 && ./kernel46
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <set>
#include <vector>
using U = uint64_t;
using Vec = std::vector<int>;
struct Result { std::set<Vec> vectors; uint64_t checked=0, accepted=0; };
int pc(U x){return __builtin_popcountll(x);}
int bit(U x){return __builtin_ctzll(x);}
Result enumerate(int r,int D){
    const int n=D+1+r, p=D+1;
    assert(n<64);
    const U all=(U(1)<<n)-1;
    std::vector<U> patterns;
    // Every nonempty attachment pattern has least index i and span <=2.
    patterns.push_back(0);
    for(int i=0;i<p;i++){
        int w=std::min(2,p-1-i);
        for(int s=0;s<(1<<w);s++) patterns.push_back((U(1)|(U(s)<<1))<<i);
    }
    assert(int(patterns.size())==4*D);
    std::sort(patterns.begin(),patterns.end());
    std::vector<U> adj(n), chosen(r);
    std::vector<std::pair<int,int>> outside;
    for(int i=0;i<r;i++) for(int j=i+1;j<r;j++) outside.push_back({p+i,p+j});
    Result out;
    auto test=[&](){
        ++out.checked;
        auto bfs=[&](int root,int target){
            U seen=U(1)<<root, front=seen;
            int d=0;
            while(seen!=all && d<D){
                U nb=0;
                for(U q=front;q;q&=q-1) nb|=adj[bit(q)];
                front=nb&~seen;
                if(!front) break;
                seen|=front; ++d;
                if(target>=0 && (front&(U(1)<<target)) && d<D) return false;
            }
            return seen==all;
        };
        if(!bfs(0,D))return;
        for(int v=1;v<n;v++) if(!bfs(v,-1))return;
        ++out.accepted;
        Vec deg(n), cuts(r+1);
        for(int v=0;v<n;v++) {deg[v]=pc(adj[v]);assert(deg[v]<=r+2);}
        for(int v=0;v<n;v++) for(U q=adj[v];q;q&=q-1){
            int w=bit(q);if(w<=v)continue;
            for(int j=std::min(deg[v],deg[w])+1;j<=std::max(deg[v],deg[w]);j++)++cuts[j-2];
        }
        out.vectors.insert(cuts);
    };
    std::function<void(int,int)> rec=[&](int i,int minpat){
        if(i<r){
            for(int j=minpat;j<int(patterns.size());j++) {chosen[i]=patterns[j];rec(i+1,j);}
            return;
        }
        std::fill(adj.begin(),adj.end(),0);
        auto edge=[&](int u,int v){adj[u]|=U(1)<<v;adj[v]|=U(1)<<u;};
        for(int j=0;j<D;j++)edge(j,j+1);
        for(int j=0;j<r;j++)for(U q=chosen[j];q;q&=q-1)edge(p+j,bit(q));
        auto base=adj;
        for(U m=0;m<(U(1)<<outside.size());m++){
            adj=base;
            for(U q=m;q;q&=q-1){auto [u,v]=outside[bit(q)];edge(u,v);}
            test();
        }
    };
    rec(0,0);
    return out;
}
int main(){
    for(int r=1;r<=3;r++){
        Vec witness(r+1);witness[0]=2;witness[1]=6*r;
        Result last;
        for(int D=2;D<=4*r+2;D++){
            auto got=enumerate(r,D);
            bool w=got.vectors.count(witness);
            std::cout<<"r="<<r<<" D="<<D<<" checked="<<got.checked<<" accepted="<<got.accepted<<" spectra="<<got.vectors.size()<<" witness="<<w<<std::endl;
            assert(w==(D>=4*r));
            if(D>4*r)assert(got.vectors==last.vectors);
            last=std::move(got);
        }
    }
}
