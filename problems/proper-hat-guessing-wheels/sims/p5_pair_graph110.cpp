// Necessary-condition census for ten-colour P5 pair-separation graphs.
// g++ -O3 -std=c++17 p5_pair_graph110.cpp -o census && ./census 15
#include <algorithm>
#include <array>
#include <cassert>
#include <functional>
#include <iostream>
#include <map>
#include <numeric>
#include <utility>
#include <vector>
using namespace std;
using Bits = __uint128_t;
using Graph = array<int,10>;
int size(int x) { return __builtin_popcount((unsigned)x); }
vector<int> subsets(int mask,int k) {
    vector<int> out;
    for(int s=mask;;s=(s-1)&mask) {
        if(size(s)==k) out.push_back(s);
        if(s==0) break;
    }
    return out;
}
vector<int> canonical(int d,vector<int> C) {
    vector<int> p(d); iota(p.begin(),p.end(),0);
    sort(C.begin(),C.end()); vector<int> best=C;
    do {
        vector<int> D;
        for(int c:C) { int m=0; for(int j=0;j<d;j++) if(c>>j&1) m|=1<<p[j]; D.push_back(m); }
        sort(D.begin(),D.end()); best=min(best,D);
    } while(next_permutation(p.begin(),p.end()));
    return best;
}
// Neighbours occupy indices 0..d-1 among the 9 colours other than h.
// The second-neighbours are d..d+n-1; C[i] is their common-neighbour mask.
bool endpoint(int d,const vector<int>& C) {
    vector<vector<int>> opts;
    for(int i=0;i<(int)C.size();i++) {
        int M=C[i], D=511^(1<<(d+i));
        auto o=subsets(D^M,2);
        for(int x:subsets(D^M,3-size(M))) o.push_back(x|M);
        opts.push_back(o);
    }
    sort(opts.begin(),opts.end(),[](auto&a,auto&b){return a.size()<b.size();});
    // If exactly one far colour exists, its own view needs a second-neighbour output.
    int required=(d+(int)C.size()==8)?(1<<8):0;
    function<bool(int,int)> dfs=[&](int i,int used) {
        if(i==(int)opts.size()) return (required&used)==required;
        for(int x:opts[i]) if(!(x&used)&&dfs(i+1,used|x)) return true;
        return false;
    };
    return dfs(0,0);
}
bool center(int d,const vector<int>& C) {
    vector<vector<Bits>> opts;
    for(int i=0;i<(int)C.size();i++) {
        int M=C[i], t=size(M), D=511^(1<<(d+i));
        auto sets=subsets(D^M,4);
        if(t>=2) for(int x:subsets(D^M,5-t)) sets.push_back(x|M);
        vector<Bits> o;
        for(int A:sets) for(int B:sets) {
            Bits v=0;
            for(int a=0;a<9;a++) if(A>>a&1) for(int b=0;b<9;b++) if(B>>b&1) {
                if(t==2 && (M>>a&1) && (M>>b&1) && a!=b) continue;
                v|=Bits(1)<<(9*a+b);
            }
            o.push_back(v);
        }
        opts.push_back(o);
    }
    sort(opts.begin(),opts.end(),[](auto&a,auto&b){return a.size()<b.size();});
    Bits required=0;
    for(int a=0;a<9;a++) for(int b=0;b<9;b++) {
        bool free=false;
        for(int c=d+(int)C.size();c<9;c++) if(c!=a&&c!=b) free=true;
        for(int i=0;i<(int)C.size();i++) if(d+i!=a&&d+i!=b && !(C[i]&~((1<<a)|(1<<b)))) free=true;
        if(!free) required|=Bits(1)<<(9*a+b);
    }
    function<bool(int,Bits)> dfs=[&](int i,Bits used) {
        if(i==(int)opts.size()) return (required&used)==required;
        for(Bits x:opts[i]) if(!(x&used)&&dfs(i+1,used|x)) return true;
        return false;
    };
    return dfs(0,0);
}
map<pair<int,vector<int>>,bool> cache;
bool profile(int d,vector<int> C) {
    if(C.size()>4) return false;
    C=canonical(d,C); auto k=make_pair(d,C);
    if(cache.count(k)) return cache.at(k);
    return cache[k]=endpoint(d,C)&&center(d,C);
}
void add(Graph& g,int a,int b) {g[a]|=1<<b;g[b]|=1<<a;}
bool triangle(const Graph& g) {
    for(int a=0;a<10;a++) for(int b=a+1;b<10;b++) if((g[a]>>b&1)&&(g[a]&g[b])) return true;
    return false;
}
bool local(const Graph& g,int h) {
    int d=size(g[h]); if(!d) return true;
    vector<int> N,C;
    for(int j=0;j<10;j++) if(g[h]>>j&1) N.push_back(j);
    for(int c=0;c<10;c++) if(c!=h&&!(g[h]>>c&1)) {
        int M=0; for(int j=0;j<d;j++) if(g[c]>>N[j]&1) M|=1<<j;
        if(M) C.push_back(M);
    }
    return profile(d,C);
}
int main(int argc,char**argv) {
    int min_edges=argc>1?atoi(argv[1]):17;
    // For min_edges>=16, any graph with <=4 maximum degree has a degree-four vertex.
    // The min_edges=15 diagnostic only enumerates graphs having such a vertex.
    assert(min_edges>=15);
    map<int,long long> before,after; int pc=0;
    for(int n=0;n<=4;n++) {
        vector<int> C;
        function<void(int)> generate=[&](int next) {
            if((int)C.size()<n) {
                for(int m=next;m<16;m++) {C.push_back(m);generate(m);C.pop_back();}
                return;
            }
            if(C!=canonical(4,C)) return;
            array<int,4> col{};
            for(int m:C) for(int j=0;j<4;j++) col[j]+=m>>j&1;
            if(*max_element(col.begin(),col.end())>3) return;
            int w=accumulate(col.begin(),col.end(),0);
            if(4+w+10<min_edges||!profile(4,C)) return;
            pc++;
            Graph g{};
            for(int j=1;j<=4;j++) add(g,0,j);
            for(int i=0;i<n;i++) for(int j=0;j<4;j++) if(C[i]>>j&1) add(g,j+1,i+5);
            vector<pair<int,int>> possible;
            for(int a=5;a<10;a++) for(int b=a+1;b<10;b++) if(!(g[a]&g[b])) possible.emplace_back(a,b);
            for(int mask=0;mask<(1<<(int)possible.size());mask++) {
                int e=4+w+size(mask); if(e<min_edges) continue;
                Graph G=g; bool ok=true;
                for(int i=0;i<(int)possible.size();i++) if(mask>>i&1) {
                    auto[a,b]=possible[i];add(G,a,b);
                    if(size(G[a])>4||size(G[b])>4) {ok=false;break;}
                }
                if(!ok||triangle(G)) continue;
                before[e]++;
                for(int h=1;h<10;h++) if(!local(G,h)) {ok=false;break;}
                if(!ok) continue;
                after[e]++;
                cout<<e<<":";for(int a=0;a<10;a++) for(int b=a+1;b<10;b++) if(G[a]>>b&1) cout<<" "<<a<<b;cout<<"\n";
            }
        };
        generate(1);
    }
    cerr<<"profiles "<<pc<<" cache "<<cache.size()<<"\n";
    for(auto[e,n]:before) cerr<<e<<" "<<after[e]<<" / "<<n<<"\n";
    for(auto[e,n]:after) assert(e<=16 || n==0);
}
