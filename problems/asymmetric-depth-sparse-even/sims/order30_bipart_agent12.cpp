#include <array>
#include <cstdint>
#include <iostream>
#include <vector>
#include <algorithm>
#include <cstdlib>
using U = uint32_t;
constexpr int N=30;
constexpr U ALL=(U(1)<<N)-1;
const std::array<U,N> A={452667404,624634096,144051825,323986801,730825422,
961953230,842845246,952148018,674051624,694406420,
618324844,422244967,1066289440,161074603,865189440,
502034136,834036507,902372927,498176380,782417243,
803562599,1012763459,1060275881,1008727189,240646714,
693653593,33461250,603765685,552065257,452679666};
int pc(U x){return __builtin_popcount(x);}
int first(U x){return __builtin_ctz(x);}
U bit(int i){return U(1)<<i;}
[[noreturn]] void fail(const char* s){std::cerr<<s<<'\n';std::exit(1);}
struct Cell {U l,r;};
struct Cells {
    std::array<Cell,N> x{}; int n=0;
    void add(U l,U r){if(l&&r){if(n==N)fail("cell capacity");x[n++]={l,r};}}
};
uint64_t nodes=0, leaves=0;
std::vector<std::pair<int,int>> path, witness;
// Exact maximum-rank completion decision. Cells are disjoint on each side.
// Each allowed future pair lies in one cell's Cartesian product.
bool dfs(const Cells& cells,int k){
    ++nodes;
    if(k==0){witness=path;return true;}
    int bound=0, best=-1, cost=100, score=100;
    for(int i=0;i<cells.n;++i){
        int a=pc(cells.x[i].l), b=pc(cells.x[i].r);
        bound+=std::min(a,b);
        // Branch on a vertex on either side, preferring a small opposite cell.
        int c=std::max(a,b), s=std::min(a,b);
        if(c<cost||(c==cost&&s<score)){best=i;cost=c;score=s;}
    }
    if(bound<k){++leaves;return false;}
    // Any k simultaneous diagonal pairs constitute an exact completion.
    int fixed=0;for(int i=0;i<cells.n;++i)fixed+=pc(cells.x[i].l&cells.x[i].r);
    if(fixed>=k){witness=path;for(int i=0;i<cells.n&&k;i++){
        U d=cells.x[i].l&cells.x[i].r;
        while(d&&k){int a=first(d);d&=d-1;witness.push_back({a,a});--k;}
    }return true;}
    if(best<0)fail("empty branch with positive bound");
    Cell c=cells.x[best];
    // Choose smaller shore: omitting a vertex on that shore reduces the
    // exact cell relaxation by one. Ties choose source.
    bool left=pc(c.l)<=pc(c.r);
    U pivotset=left?c.l:c.r, others=left?c.r:c.l;
    // Optimize deterministic pivot by summed signature splitting across cells.
    int pivot=-1, bestsplit=-1;
    for(U t=pivotset;t;t&=t-1){int u=first(t), sc=0;
        for(int i=0;i<cells.n;i++){
            U side=left?cells.x[i].l:cells.x[i].r;
            int a=pc(side&A[u]), b=pc(side&~A[u]);sc+=std::min(a,b);
        }
        if(sc>bestsplit){pivot=u;bestsplit=sc;}
    }
    if(pivot<0)fail("pivot");
    // Exhaust all possible images/preimages.
    for(U t=others;t;t&=t-1){
        int v=first(t);int a=left?pivot:v,b=left?v:pivot;
        Cells next;
        for(int i=0;i<cells.n;++i){
            U l=cells.x[i].l&~bit(a),r=cells.x[i].r&~bit(b);
            next.add(l&A[a],r&A[b]);next.add(l&~A[a],r&~A[b]);
        }
        path.push_back({a,b});
        bool good=dfs(next,k-1);path.pop_back();if(good)return true;
    }
    // Exhaust the possibility that the pivot is not used on its selected shore.
    // Because the chosen shore was no larger, this reduces bound by exactly 1.
    if(bound>k){
        Cells next;
        for(int i=0;i<cells.n;++i){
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
        if((A[i]&~ALL)||(A[i]&bit(i)))fail("invalid row");
        for(int j=i+1;j<N;j++){
            if(bool(A[i]&bit(j))!=bool(A[j]&bit(i)))fail("not symmetric");
            if(pc((A[i]^A[j])&~(bit(i)|bit(j)))!=14)fail("pair distance");
        }
    }
}
void check_witness(){
    if(witness.size()!=17)fail("witness size");U l=0,r=0;bool moved=false;
    for(auto [a,b]:witness){if((l&bit(a))||(r&bit(b)))fail("not bijective");l|=bit(a);r|=bit(b);moved|=a!=b;}
    if(!moved)fail("identity witness");
    for(auto [a,b]:witness)for(auto [c,d]:witness)if(bool(A[a]&bit(c))!=bool(A[b]&bit(d)))fail("not isomorphism");
    std::cerr<<"rank 17 witness:";for(auto [a,b]:witness)std::cerr<<' '<<a<<":"<<b;std::cerr<<'\n';
}
int main(int argc,char** argv){
    check_graph();
    // Orient the partial map (invert if necessary) so its least moved
    // endpoint a is a moved source, then a->b with b>a.
    int lo=argc>1?std::atoi(argv[1]):0,hi=argc>2?std::atoi(argv[2]):N-1;
    if(lo<0||lo>hi||hi>N-1)fail("range");
    int seeds=0;
    for(int a=lo;a<hi;a++){
        uint64_t before=nodes;
        for(int b=a+1;b<N;b++){
            ++seeds;Cells c;
            // Lower vertices may only be fixed or omitted, so singleton cells.
            for(int i=0;i<a;i++)if(bool(A[a]&bit(i))==bool(A[b]&bit(i)))c.add(bit(i),bit(i));
            U upper=ALL&~((bit(a)-1));U l=upper&~bit(a),r=upper&~bit(b);
            c.add(l&A[a],r&A[b]);c.add(l&~A[a],r&~A[b]);
            path={{a,b}};
            if(dfs(c,16)){check_witness();return 2;}
        }
        std::cout<<"a="<<a<<" nodes="<<nodes-before<<" cumulative="<<nodes<<std::endl;
    }
    std::cout<<"PASS seeds="<<seeds<<" nodes="<<nodes<<" bound-leaves="<<leaves<<" range="<<lo<<","<<hi<<"\n";
}
