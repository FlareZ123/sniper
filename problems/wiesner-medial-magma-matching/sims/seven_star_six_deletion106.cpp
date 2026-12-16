// Exact maximum off-heavy mass in the mixed relaxation with a star-six A row.
// C++17; no time or node limits. All calculations are integral.
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using A = array<int,7>;
struct Row { A g; int e, cost; };
A H, order;
vector<Row> candidates[7];
Row cur[7], witness[7];
int best;
uint64_t nodes;
int overlap(const A& a, const A& b) {
    int s=0; for(int z=0;z<7;z++) s+=min(a[z],b[z]); return s;
}
int tri(int k) { return k*(k-1)/2; }
void generate(int b,int z,A& g,int e) {
    if(z==7) {
        if(e>9) return;
        g[b]=12-e;
        A full=g; full[0]+=7;
        if(overlap(H,full)>9 || overlap(H,g)==0) return;
        int cost=0; for(int q:g) cost+=tri(q);
        candidates[b].push_back({g,e,cost}); return;
    }
    if(z==b) { generate(b,z+1,g,e); return; }
    for(int q=0;q<=2;q++) { g[z]=q; generate(b,z+1,g,e+q); }
}
bool compatible(const Row& r,int i) {
    for(int j=0;j<i;j++) if(overlap(r.g,cur[order[j]].g)>2) return false;
    return true;
}
// All seven mixed cells of the putative A row must fit its full histogram.
bool hall(int i,A& rem,int M,int discount) {
    if(i==7) {
        int wedge=0, mx=0;
        for(int v:rem){wedge+=tri(v);mx=max(mx,v);}
        return M-discount+wedge-(mx-1)<=307;
    }
    int b=order[i];
    for(int z=0;z<7;z++) if(cur[b].g[z] && rem[z]) {
        --rem[z]; bool yes=hall(i+1,rem,M,discount+cur[b].g[z]-1); ++rem[z]; if(yes) return true;
    }
    return false;
}
void dfs(int i,int E,int M) {
    ++nodes;
    if(i==7) {
        A rem=H;
        if(E>best && M<=347 && hall(0,rem,M,0)) {
            best=E; copy(cur,cur+7,witness);
        }
        return;
    }
    int ub=E;
    for(int j=i;j<7;j++) {
        int z=order[j], e=-1;
        for(const auto& r:candidates[z]) if(compatible(r,i)) { e=r.e; break; }
        if(e<0) return;
        ub+=e;
    }
    if(ub<=best) return;
    int b=order[i];
    for(const auto& r:candidates[b]) if(compatible(r,i)) {
        cur[b]=r; dfs(i+1,E+r.e,M+r.cost);
    }
}
void run() {
    for(int b=0;b<7;b++) {
        candidates[b].clear(); A g{}; generate(b,0,g,0);
        stable_sort(candidates[b].begin(),candidates[b].end(),
                    [](const Row& x,const Row& y){return x.e>y.e;});
        order[b]=b;
    }
    stable_sort(order.begin(),order.end(),[](int a,int b){return candidates[a].size()<candidates[b].size();});
    best=-1; nodes=0; dfs(0,0,0);
    for(int h:H) cout<<h<<' ';
    cout<<"maxE="<<best<<" nodes="<<nodes<<'\n';
    if(best>=0) {
        cout<<"witness:";
        for(const auto& r:witness) { cout<<" ["; for(int q:r.g) cout<<' '<<q; cout<<" ]"; }
        cout<<'\n';
    }
}
void capped_types(int z,int lo,int rem) {
    if(z==7) { if(rem==0) run(); return; }
    for(int h=lo;h<=3 && h<=rem;h++) { H[z]=h; capped_types(z+1,h,rem-h); }
}
int main() {
    H[0]=6; capped_types(1,0,13);
    for(int u=0;u<=3;u++) { H={6,0,0,0,0,u,13-u}; run(); }
}
