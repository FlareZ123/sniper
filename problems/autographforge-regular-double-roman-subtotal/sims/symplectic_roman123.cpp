// Exhaustive binary symplectic graph check; weight-1 labels can be eliminated.
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <vector>
#include <algorithm>
using U=uint64_t;
int N, bound, best;
U full, adj[63];
std::vector<int> chosen;
uint64_t tested;
int B(unsigned x,unsigned y,int d){
    unsigned z=0;
    for(int i=0;i<d;i+=2) z^=((x>>i)&1)*((y>>(i+1))&1)^((x>>(i+1))&1)*((y>>i)&1);
    return z&1;
}
void visit(int start,U S,U covered,U multi){
    ++tested;
    int s=chosen.size();
    U outside=full&~S;
    if(!(outside&~covered)){
        int w=2*s;
        U unique=outside&covered&~multi;
        for(int v:chosen)if(adj[v]&unique)++w;
        best=std::min(best,w);
    }
    if(2*(s+1)>=best)return;
    for(int v=start;v<N;v++){
        chosen.push_back(v);
        visit(v+1,S|(U(1)<<v),covered|adj[v],multi|(covered&adj[v]));
        chosen.pop_back();
    }
}
int main(){
    for(int d:{2,4,6}){
        N=(1<<d)-1; full=(U(1)<<N)-1;
        for(int x=1;x<=N;x++){
            adj[x-1]=0;
            for(int y=1;y<=N;y++)if(B(x,y,d))adj[x-1]|=U(1)<<(y-1);
            assert(__builtin_popcountll(adj[x-1])==1<<(d-1));
            assert(!(adj[x-1]&(U(1)<<(x-1))));
        }
        // Explicit upper labeling: standard symplectic basis all 2, except
        // d=2 use one 3, d=4 use all nonzero vectors of an isotropic plane 2.
        U upper=0;
        if(d==2)upper=U(1);
        else if(d==4){for(int v:{1,4,5})upper|=U(1)<<(v-1);}
        else for(int i=0;i<d;i++)upper|=U(1)<<((1<<i)-1);
        U cov=0,multi=0;int w=0;
        for(int v=0;v<N;v++)if(upper>>v&1){w+=2;multi|=cov&adj[v];cov|=adj[v];}
        assert(!(full&~upper&~cov));
        U unique=full&~upper&cov&~multi;
        for(int v=0;v<N;v++)if((upper>>v&1)&&(adj[v]&unique))++w;
        bound=d==2?3:d==4?6:2*d;assert(w==bound);
        best=bound;tested=0;
        visit(0,0,0,0);
        assert(best==bound);
        std::printf("PASS d=%d vertices=%d degree=%d exact_DR=%d supports_tested=%llu\n",d,N,1<<(d-1),best,(unsigned long long)tested);
    }
}
