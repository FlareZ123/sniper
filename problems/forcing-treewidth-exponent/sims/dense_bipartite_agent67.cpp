// g++ -std=c++17 -O3 dense_bipartite_agent67.cpp -o dense && ./dense
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <random>
#include <vector>
using namespace std;
using U = uint64_t;
int pc(U x) { return __builtin_popcountll(x); }
U mask(int n) { return (U(1)<<n)-1; }
struct Graph {
    int a,b; vector<U> N;
    Graph(int a,int b):a(a),b(b),N(a+b) { assert(a+b<64); }
    void edge(int i,int j) { N[i]|=U(1)<<(a+j); N[a+j]|=U(1)<<i; }
    void erase(int i,int j) { N[i]&=~(U(1)<<(a+j)); N[a+j]&=~(U(1)<<i); }
    int d() const { int r=0; for(int i=0;i<a+b;i++) r=max(r,(i<a?b:a)-pc(N[i])); return r; }
    U close(U w,bool D) const { // simultaneous legal moves; stale blue targets are skipped
        while(w) { U next=w; for(int i=0;i<a+b;i++) {
            U s=N[i]&w; if(pc(s)==1) next&=~s;
            if(D&&!s) next&=~(U(1)<<i);
        } if(next==w)break; w=next; } return w;
    }
    int ur() const { // first actor formula; one-sided literal peeling
        int best=0; for(int j=a;j<a+b;j++) if(N[j]) {
            U non=mask(a)&~N[j];
            for(U s=non;;s=(s-1)&non) { if(pc(s)+1>best&&!close(s,false))best=pc(s)+1; if(!s)break; }
        } return best;
    }
    int maxwhite(bool D) const {int r=0;for(U w=0;w<=mask(a+b);w++)if(pc(w)>r&&!close(w,D))r=pc(w);return r;}
};
int main() {
    long long small=0,subsets=0,randoms=0,large=0;
    for(int a=0;a<=4;a++)for(int b=0;b<=4;b++)for(U e=0;e<(U(1)<<(a*b));e++) {
        Graph g(a,b);for(int i=0;i<a;i++)for(int j=0;j<b;j++)if(e>>(i*b+j)&1)g.edge(i,j);
        int nu=0; for(U w=0;w<=mask(a);w++)if(!g.close(w,false))nu=max(nu,pc(w));
        assert(nu==g.ur()); assert(g.maxwhite(false)==2*nu);
        int L=g.maxwhite(true),s=max(a,b),d=g.d();
        assert(L>=s+nu); assert(L<=max(s+nu,2*d+nu+1));
        if(s>=2*d+1)assert(L==s+nu);
        small++;subsets+=U(1)<<(a+b);
    }
    mt19937 rng(12345);
    for(int d0=1;d0<=4;d0++)for(int a=2;a<=10;a++)for(int b=a;b<=min(13,20-a);b++)for(int t=0;t<20;t++) {
        Graph g(a,b);vector<pair<int,int>> E;
        for(int i=0;i<a;i++)for(int j=0;j<b;j++){g.edge(i,j);E.emplace_back(i,j);}
        shuffle(E.begin(),E.end(),rng);vector<int>deg(a+b);
        for(auto [i,j]:E)if(deg[i]<d0&&deg[a+j]<d0&&rng()%4){g.erase(i,j);deg[i]++;deg[a+j]++;}
        int d=g.d(),nu=g.ur(),s=max(a,b),bound=max(s+nu,2*d+nu+1);
        for(U w=0;w<=mask(a+b);w++)if(pc(w)>bound)assert(g.close(w,true));
        // Construct lower witness through either shore (one-sided URM + all opposite white).
        bool found=false;for(U w=0;w<=mask(a);w++)if(pc(w)==nu&&!g.close(w,false)){assert(!g.close(w|(mask(b)<<a),true));found=true;break;}assert(found);
        randoms++;large+=s>=2*d+1;
    }
    for(int d=2;d<=15;d++){
        Graph g(2*d,2*d); // B: W(d), Z(d-1), H(1); A: X(d), Y(d)
        for(int i=0;i<2*d;i++){g.edge(i,2*d-1);if(i<d){for(int j=0;j<d;j++)g.edge(i,j);}else{for(int j=d;j<2*d-1;j++)g.edge(i,j);}}
        assert(g.d()==d);assert(g.ur()==2);
        U seeds=mask(d-1);for(int j=d;j<2*d-2;j++)seeds|=U(1)<<(2*d+j);
        assert(pc(seeds)==2*d-3);assert(!g.close(mask(4*d)&~seeds,true));
        if(d<=5)assert(g.maxwhite(true)==2*d+3);
    }
    cout<<small<<" small labelled graphs, "<<subsets<<" white-subset domains; "<<randoms<<" seeded dense graphs ("<<large<<" above cutoff); 14 sharp families: PASS\n";
}
