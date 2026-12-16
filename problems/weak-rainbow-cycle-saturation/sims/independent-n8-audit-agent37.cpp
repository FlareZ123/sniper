// Independent n=8 audit for the three-initial-color weak rainbow triangle problem.
// C++20 standard library only. Reproduces degree-sequence/optimistic-closure
// census, the 120-graph orbit reduction, all 3-color partitions, and the witness.
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <functional>
#include <iostream>
#include <vector>
using namespace std;
constexpr int N=8, K=3, M=13;
using Mask=uint16_t;
struct Edge { int u,v; };
const array<Edge,M> REP = {{{0,1},{0,2},{0,3},{0,4},{1,5},{1,6},{1,7},
                            {2,5},{2,6},{3,5},{3,7},{4,6},{4,7}}};

bool optimistic_closes(const array<Mask,N>& I) {
    array<Mask,N> A{};
    int degree_sum=0;
    for (Mask x:I) degree_sum+=popcount(unsigned(x));
    int left=N*(N-1)/2-degree_sum/2;
    while (left) {
        bool progress=false;
        for (int x=0;x<N;++x) for (int y=x+1;y<N;++y) {
            Mask bit=Mask(1)<<y;
            if ((I[x]|A[x])&bit) continue;
            bool ok=(A[x]&A[y]);
            if (!ok) {
                int ii=popcount(unsigned(I[x]&I[y]));
                int mi=popcount(unsigned((I[x]&A[y])|(A[x]&I[y])));
                ok=(ii>=3 || mi>=4 || (ii>=1 && mi>=2));
            }
            if (ok) {
                A[x]|=bit; A[y]|=Mask(1)<<x;
                --left; progress=true;
            }
        }
        if (!progress) return false;
    }
    return true;
}

struct Census { long long graphs=0, pass=0; };
Census census;
long long survivors=0;
bool structural_mode=true;
array<Mask,N> current_graph{};

void inspect_graph() {
    ++census.graphs;
    if (!optimistic_closes(current_graph)) return;
    ++census.pass;
    if (!structural_mode) return;
    vector<int> high;
    for (int v=0;v<N;++v)
        if (popcount(unsigned(current_graph[v]))==4) high.push_back(v);
    if (high!=vector<int>{0,1} || !(current_graph[0]&(Mask(1)<<1))) {
        cerr << "unexpected survivor high structure\n"; exit(2);
    }
    vector<int> X,Y;
    for (int v=2;v<N;++v) {
        if (current_graph[0]&(Mask(1)<<v)) X.push_back(v);
        if (current_graph[1]&(Mask(1)<<v)) Y.push_back(v);
    }
    if (X.size()!=3 || Y.size()!=3) { cerr<<"bad partition\n"; exit(2); }
    for (int v:X) if (current_graph[1]&(Mask(1)<<v)) { cerr<<"overlap\n"; exit(2); }
    for (int v:Y) if (current_graph[0]&(Mask(1)<<v)) { cerr<<"overlap\n"; exit(2); }
    for (int v=2;v<N;++v)
        if (find(X.begin(),X.end(),v)==X.end() && find(Y.begin(),Y.end(),v)==Y.end()) {
            cerr<<"uncovered\n"; exit(2);
        }
    Mask mx=0,my=0;
    for (int v:X) mx|=Mask(1)<<v;
    for (int v:Y) my|=Mask(1)<<v;
    for (int v:X)
        if (popcount(unsigned(current_graph[v]&my))!=2) { cerr<<"not 2-regular X\n"; exit(2); }
    for (int v:Y)
        if (popcount(unsigned(current_graph[v]&mx))!=2) { cerr<<"not 2-regular Y\n"; exit(2); }
    ++survivors;
}

void enumerate_degree_sequence(const array<int,N>& initial) {
    current_graph={};
    function<void(int,array<int,N>&)> rec;
    rec = [&](int u,array<int,N>& residual) {
        if (u==N) { inspect_graph(); return; }
        int need=residual[u];
        vector<int> candidates;
        for (int v=u+1;v<N;++v) if (residual[v]>0) candidates.push_back(v);
        if (need>(int)candidates.size()) return;
        vector<int> chosen;
        function<void(int,int)> choose = [&](int pos,int left) {
            if (left==0) {
                auto rr=residual;
                for (int v:chosen) --rr[v];
                for (int i=u+1;i<N;++i) if (rr[i]>N-u-2) return;
                int sum=0,mx=0;
                for (int i=u+1;i<N;++i) { sum+=rr[i]; mx=max(mx,rr[i]); }
                if (sum%2 || mx>sum-mx) return;
                for (int v:chosen) {
                    current_graph[u]|=Mask(1)<<v;
                    current_graph[v]|=Mask(1)<<u;
                }
                rec(u+1,rr);
                for (int v:chosen) {
                    current_graph[u]^=Mask(1)<<v;
                    current_graph[v]^=Mask(1)<<u;
                }
                return;
            }
            if ((int)candidates.size()-pos<left) return;
            for (int i=pos;i<(int)candidates.size();++i) {
                chosen.push_back(candidates[i]);
                choose(i+1,left-1);
                chosen.pop_back();
            }
        };
        choose(0,need);
    };
    auto residual=initial;
    rec(0,residual);
}

array<Mask,N> Icol;
array<array<Mask,K>,N> C;
array<int,M> assignment;
long long partitions=0, exact_completions=0;

bool exact_legal(int x,int y,const array<Mask,N>& A) {
    if (A[x]&A[y]) return true;
    Mask inter=7,repeated=0;
    for (int a=0;a<K;++a) {
        for (int b=a+1;b<K;++b)
            if ((C[x][a]&C[y][b]) || (C[x][b]&C[y][a]))
                inter &= (Mask(1)<<a)|(Mask(1)<<b);
        Mask mixed=(C[x][a]&A[y])|(C[y][a]&A[x]);
        if (popcount(unsigned(mixed))>=2) repeated|=Mask(1)<<a;
    }
    return inter==0 || popcount(unsigned(repeated))>=2 ||
           (repeated && !(inter&repeated));
}

bool exact_closes() {
    array<Mask,N> A{};
    int degree_sum=0;
    for (Mask x:Icol) degree_sum+=popcount(unsigned(x));
    int left=N*(N-1)/2-degree_sum/2;
    while (left) {
        bool progress=false;
        for (int x=0;x<N;++x) for (int y=x+1;y<N;++y) {
            Mask bit=Mask(1)<<y;
            if ((Icol[x]|A[x])&bit) continue;
            if (exact_legal(x,y,A)) {
                A[x]|=bit; A[y]|=Mask(1)<<x;
                --left; progress=true;
            }
        }
        if (!progress) return false;
    }
    return true;
}

void set_coloring() {
    C={};
    for (int i=0;i<M;++i) {
        auto [u,v]=REP[i]; int c=assignment[i];
        C[u][c]|=Mask(1)<<v; C[v][c]|=Mask(1)<<u;
    }
}

void enumerate_colorings(int i,int used) {
    if (i==M) {
        ++partitions; set_coloring();
        if (exact_closes()) ++exact_completions;
        return;
    }
    for (int c=0;c<=min(used,K-1);++c) {
        assignment[i]=c;
        enumerate_colorings(i+1,max(used,c+1));
    }
}

bool check_witness() {
    const vector<Edge> init={{0,1},{0,2},{0,3},{0,4},{1,5},{1,6},{1,7},
      {2,5},{2,6},{3,5},{3,7},{4,6},{4,7},{2,7}};
    const vector<int> colors={1,1,2,3,1,3,2,3,2,2,3,2,1,1};
    const vector<Edge> order={{0,6},{0,7},{1,2},{1,4},{2,3},{2,4},{3,4},
      {5,7},{6,7},{0,5},{1,3},{3,6},{4,5},{5,6}};
    Icol={}; C={};
    for (int i=0;i<(int)init.size();++i) {
        auto [u,v]=init[i]; int c=colors[i]-1;
        Icol[u]|=Mask(1)<<v; Icol[v]|=Mask(1)<<u;
        C[u][c]|=Mask(1)<<v; C[v][c]|=Mask(1)<<u;
    }
    array<Mask,N> A{};
    for (auto [u,v]:order) {
        if (!exact_legal(u,v,A)) return false;
        A[u]|=Mask(1)<<v; A[v]|=Mask(1)<<u;
    }
    return true;
}

int main() {
    structural_mode=false;
    enumerate_degree_sequence({3,3,3,3,3,3,3,3});
    cout<<"degree (3^8): graphs="<<census.graphs<<" optimistic_pass="<<census.pass<<"\n";
    if (census.graphs!=19355 || census.pass!=0) return 1;
    census={}; structural_mode=true;
    enumerate_degree_sequence({5,3,3,3,3,3,3,3});
    cout<<"degree (5,3^7): graphs="<<census.graphs<<" optimistic_pass="<<census.pass<<"\n";
    if (census.graphs!=9660 || census.pass!=0) return 1;
    census={}; survivors=0;
    enumerate_degree_sequence({4,4,3,3,3,3,3,3});
    cout<<"degree (4,4,3^6): graphs="<<census.graphs<<" optimistic_pass="<<census.pass
        <<" structured_survivors="<<survivors<<"\n";
    if (census.graphs!=15740 || census.pass!=120 || survivors!=120) return 1;
    Icol={}; C={};
    for (auto [u,v]:REP) { Icol[u]|=Mask(1)<<v; Icol[v]|=Mask(1)<<u; }
    enumerate_colorings(0,0);
    cout<<"3-color partitions="<<partitions<<" exact completions="<<exact_completions<<"\n";
    if (partitions!=265721 || exact_completions!=0) return 1;
    if (!check_witness()) { cerr<<"witness failed\n"; return 1; }
    cout<<"14-edge witness: PASS\n";
}
