// Diagnostic for the claw-free 3-path reduction.
// C++17; enumerate all rooted extensions of an induced 2K2+K1,
// with alpha<=3, claw-free, and no two anticomplete connected triples.
// Root neighbor masks are nondecreasing (only relabeling external vertices).
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
using namespace std;
using U = uint32_t;
array<U,16> adj{};
array<uint64_t,16> count_g{};
int limit=10;
inline int pc(U x){return __builtin_popcount(x);}
inline int pop(U &x){int j=__builtin_ctz(x);x &= x-1;return j;}
inline U bit(int i){return U(1)<<i;}
bool independent_pair(U s){
    while(s){int u=pop(s); if(s & ~adj[u]) return true;}
    return false;
}
bool independent_triple(U s){
    while(s){int u=pop(s); if(independent_pair(s & ~adj[u])) return true;}
    return false;
}
bool has_triple(U s){
    U a=s;while(a){int v=pop(a);if(pc(adj[v]&s)>=2)return true;}return false;
}
bool simplicial(int v,U all){
    U ns=adj[v]&all;
    return !independent_pair(ns);
}
bool good(int v,U all){return !has_triple(all & ~(bit(v)|adj[v]));}
// All forbidden witnesses newly created by vertex x include x.
bool extension_ok(int x,U prev,U ns){
    if(independent_triple(prev & ~ns))return false;
    if(independent_triple(ns))return false;
    U scan=ns;
    while(scan){
        int c=pop(scan);
        if(independent_pair(adj[c] & prev & ~ns))return false;
    }
    U a=prev;
    while(a){
        int i=pop(a);U b=a;
        while(b){
            int j=pop(b);
            int edges=bool(ns&bit(i))+bool(ns&bit(j))+bool(adj[i]&bit(j));
            if(edges<2)continue;
            U anti=prev & ~(bit(i)|bit(j)|adj[i]|adj[j]|ns);
            if(has_triple(anti))return false;
        }
    }
    return true;
}
void dfs(int n,int min_type){
    ++count_g[n];
    U all=bit(n)-1;
    bool safe=false;
    for(int v=0;v<n;++v)if(simplicial(v,all)||good(v,all)){safe=true;break;}
    if(!safe){
        cerr<<"Counterexample n="<<n<<endl;
        for(int v=0;v<n;++v)cerr<<adj[v]<<" ";
        cerr<<endl;abort();
    }
    if(n==limit)return;
    for(int type=min_type;type<32;++type){
        // Must touch at most two of the three root components
        // and be complete to at least one.
        int a=type&3,b=(type>>2)&3,c=(type>>4)&1;
        if((bool(a)+bool(b)+bool(c))>2)continue;
        if(a!=3 && b!=3 && c!=1)continue;
        U tail_count=bit(n-5);
        for(U tail=0;tail<tail_count;++tail){
            U ns=U(type)|(tail<<5);
            // adj[n] need not be visible to previous-vertex tests.
            if(!extension_ok(n,all,ns))continue;
            adj[n]=ns;
            U it=ns;while(it)adj[pop(it)]|=bit(n);
            dfs(n+1,type);
            it=ns;while(it)adj[pop(it)]^=bit(n);adj[n]=0;
        }
    }
}
int main(int argc,char **argv){
    if(argc>1)limit=atoi(argv[1]);
    assert(5<=limit && limit<=15);
    adj[0]=bit(1);adj[1]=bit(0);
    adj[2]=bit(3);adj[3]=bit(2);
    dfs(5,0);
    for(int n=5;n<=limit;++n)cout<<n<<" "<<count_g[n]<<"\n";
    cout<<"PASS\n";
}
