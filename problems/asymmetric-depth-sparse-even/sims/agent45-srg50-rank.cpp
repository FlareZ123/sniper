// Exact partial-isomorphism decision, adapted from order30_bipart_agent12.cpp.
// First two adjacency matrices in E. Spence's SRG(50,21,8,9) collection.
// Domain and codomain each have N vertices; they need not be equal.
// Every least moved endpoint is oriented as a -> b with a<b by inversion.
// Seed indices enumerate (a,b) lexicographically, 0..1224.
#include <array>
#include <cstdint>
#include <iostream>
#include <vector>
#include <algorithm>
#include <cstdlib>
#include <fstream>
using U=uint64_t;
constexpr int N=50;
constexpr U ALL=(U(1)<<N)-1;
std::array<U,N> A;
int pc(U x){return __builtin_popcountll(x);}
int first(U x){return __builtin_ctzll(x);}
U bit(int i){return U(1)<<i;}
[[noreturn]] void fail(const char* s){std::cerr<<s<<'\n';std::exit(1);}
struct Cell {U l,r;};
struct Cells {
    std::array<Cell,N> x; int n=0;
    void add(U l,U r){if(l&&r){if(n==N)fail("cell capacity");x[n++]={l,r};}}
};
uint64_t nodes=0, leaves=0, LIMIT=0;
bool exhausted=false;
std::vector<std::pair<int,int>> path, witness;
bool dfs(const Cells& cells,int k){
    ++nodes;if(LIMIT&&nodes>=LIMIT){exhausted=true;return false;}
    if(k==0){witness=path;return true;}
    int bound=0, best=-1, cost=100, score=100, fixed=0;
    for(int i=0;i<cells.n;++i){
        int a=pc(cells.x[i].l), b=pc(cells.x[i].r);
        bound+=std::min(a,b);fixed+=pc(cells.x[i].l&cells.x[i].r);
        int c=std::max(a,b), s=std::min(a,b);
        if(c<cost||(c==cost&&s<score)){best=i;cost=c;score=s;}
    }
    if(bound<k){++leaves;return false;}
    if(fixed>=k){witness=path;for(int i=0;i<cells.n&&k;i++){
        U d=cells.x[i].l&cells.x[i].r;
        while(d&&k){int a=first(d);d&=d-1;witness.push_back({a,a});--k;}
    }return true;}
    if(best<0)fail("empty branch with positive bound");
    Cell c=cells.x[best];
    bool left=pc(c.l)<=pc(c.r);
    U pivotset=left?c.l:c.r, others=left?c.r:c.l;
    int pivot=-1, bestsplit=-1;
    for(U t=pivotset;t;t&=t-1){int u=first(t), sc=0;
        for(int i=0;i<cells.n;i++){
            U side=left?cells.x[i].l:cells.x[i].r;
            int a=pc(side&A[u]), b=pc(side&~A[u]);sc+=std::min(a,b);
        }
        if(sc>bestsplit){pivot=u;bestsplit=sc;}
    }
    if(pivot<0)fail("pivot");
    std::pair<int,int> cand[N];int nc=0;
    for(U t=others;t;t&=t-1){int v=first(t);int a=left?pivot:v,b=left?v:pivot;int ub=0;
        for(int i=0;i<cells.n;i++){
            U l=cells.x[i].l&~bit(a),r=cells.x[i].r&~bit(b);
            ub+=std::min(pc(l&A[a]),pc(r&A[b]))+std::min(pc(l&~A[a]),pc(r&~A[b]));
        }
        if(ub>=k-1)cand[nc++]={2*ub+(a==b),v};
    }
    std::sort(cand,cand+nc,std::greater<std::pair<int,int>>());
    for(int j=0;j<nc;j++){
        int v=cand[j].second,a=left?pivot:v,b=left?v:pivot;
        Cells next;
        for(int i=0;i<cells.n;i++){
            U l=cells.x[i].l&~bit(a),r=cells.x[i].r&~bit(b);
            next.add(l&A[a],r&A[b]);next.add(l&~A[a],r&~A[b]);
        }
        path.push_back({a,b});
        bool good=dfs(next,k-1);path.pop_back();if(good)return true;if(exhausted)return false;
    }
    if(bound>k){
        Cells next;
        for(int i=0;i<cells.n;i++){
            U l=cells.x[i].l,r=cells.x[i].r;
            if(i==best){if(left)l&=~bit(pivot);else r&=~bit(pivot);}
            next.add(l,r);
        }
        if(dfs(next,k))return true;
    }
    return false;
}
void check_graph(){
    for(int i=0;i<N;i++){
        if((A[i]&~ALL)||(A[i]&bit(i))||pc(A[i])!=21)fail("invalid row");
        for(int j=i+1;j<N;j++){
            if(bool(A[i]&bit(j))!=bool(A[j]&bit(i)))fail("not symmetric");
            if(pc(A[i]&A[j])!=(8+!(A[i]&bit(j))))fail("not SRG");
            if(pc((A[i]^A[j])&~(bit(i)|bit(j)))!=24)fail("pair distance");
        }
    }
}
void check_witness(int rank){
    if((int)witness.size()!=rank)fail("witness size");U l=0,r=0;bool moved=false;
    for(auto [a,b]:witness){if((l&bit(a))||(r&bit(b)))fail("not bijective");l|=bit(a);r|=bit(b);moved|=a!=b;}
    if(!moved)fail("identity witness");
    for(auto [a,b]:witness)for(auto [c,d]:witness)if(bool(A[a]&bit(c))!=bool(A[b]&bit(d)))fail("not isomorphism");
    std::cout<<"rank "<<rank<<" witness:";for(auto [a,b]:witness)std::cout<<' '<<a<<":"<<b;std::cout<<" nodes="<<nodes<<std::endl;
}
int main(int argc,char** argv){
    if(argc!=6)fail("usage: srg50 graph.dat rank node_limit seed_lo seed_hi");
    std::ifstream in(argv[1]);for(auto& x:A)if(!(in>>x))fail("read graph");U extra;if(in>>extra)fail("extra data");check_graph();
    int rank=atoi(argv[2]);LIMIT=strtoull(argv[3],nullptr,10);
    int lo=atoi(argv[4]),hi=atoi(argv[5]);constexpr int SEEDS=N*(N-1)/2;
    if(lo<0||lo>=hi||hi>SEEDS||rank<2||rank>N)fail("range");
    int id=0,seeds=0;
    for(int a=0;a<N-1;a++)for(int b=a+1;b<N;b++,id++){
        if(id<lo||id>=hi)continue;
        ++seeds;uint64_t before=nodes;Cells c;
        for(int i=0;i<a;i++)if(bool(A[a]&bit(i))==bool(A[b]&bit(i)))c.add(bit(i),bit(i));
        U upper=ALL&~((bit(a)-1));U l=upper&~bit(a),r=upper&~bit(b);
        c.add(l&A[a],r&A[b]);c.add(l&~A[a],r&~A[b]);
        path={{a,b}};
        if(dfs(c,rank-1)){check_witness(rank);return 2;}
        if(exhausted){std::cout<<"CUTOFF seed "<<id<<" "<<a<<","<<b<<" nodes="<<nodes<<std::endl;return 3;}
        std::cout<<"SAFE seed="<<id<<" a="<<a<<" b="<<b<<" nodes="<<nodes-before<<" cumulative="<<nodes<<std::endl;
    }
    if(seeds!=hi-lo||id!=SEEDS)fail("seed coverage");
    std::cout<<"PASS rank="<<rank<<" seeds="<<seeds<<" nodes="<<nodes<<" bound-leaves="<<leaves<<" range="<<lo<<","<<hi<<"\n";
}
