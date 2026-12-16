// Exhaustive certificate: every 14-vertex graph has a partial involution of rank >= 9.
// g++ -O3 -std=c++17 n14_partial_involution.cpp -o n14 && ./n14
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
using U = uint32_t;
constexpr int N=14, D=6, RANK=9;
constexpr U ALL=(1u<<N)-1;
U A[N];
uint64_t nodes[N+1], generated[N], distfail[N], feasfail[N], invfail[N];
int rootdeg;
int pc(U x){return __builtin_popcount(x);}
int low(U x){return __builtin_ctz(x);}
U bit(int i){return 1u<<i;}
int edge(int i,int j){return (A[i]>>j)&1;}
int delta(int i,int j){return pc((A[i]^A[j])&~(bit(i)|bit(j)));}
U agree(int i,int j){return ALL&~(A[i]^A[j])&~(bit(i)|bit(j));}
struct Pair {int a,b; U used,fix;};
bool compatible(const Pair& p,const Pair& q){
    return !(p.used&q.used) && edge(p.a,q.a)==edge(p.b,q.b)
                           && edge(p.a,q.b)==edge(p.b,q.a);
}
// All moved endpoints are processed, so every edge touching one is known.
// Pairs with maximum endpoint < last were tested earlier on this branch.
bool involution(int last){
    Pair old[91]; int no=0;
    for(int a=0;a<last;a++) for(int b=a+1;b<last;b++)
        old[no++]={a,b,bit(a)|bit(b),agree(a,b)};
    for(int a=0;a<last;a++){
        Pair p{a,last,bit(a)|bit(last),agree(a,last)};
        Pair q[91]; U f[91]; int nq=0;
        for(int j=0;j<no;j++) if(compatible(p,old[j])){
            U g=p.fix&old[j].fix;
            if(pc(g)>=RANK-4) return true;
            if(g){q[nq]=old[j];f[nq++]=g;}
        }
        for(int j=0;j<nq;j++) for(int k=j+1;k<nq;k++) if(compatible(q[j],q[k])){
            U g=f[j]&f[k];
            if(pc(g)>=RANK-6) return true;
            if(g) for(int l=k+1;l<nq;l++)
                if((g&f[l]) && compatible(q[j],q[l]) && compatible(q[k],q[l])) return true;
        }
    }
    return false;
}
// Every unprocessed pair can disagree on at most N-k-2 additional vertices.
bool feasible(int k){
    for(int j=k;j<N;j++) for(int l=j+1;l<N;l++)
        if(pc(A[j]^A[l])+N-k-2<D) return false;
    return true;
}
struct Block {int lo,len;};
void dfs(int k,const Block* bl,int nb);
// Enumerate exactly one representative for each choice of neighbour counts
// in the current cells of equal adjacency signatures to processed vertices.
void gen(int k,const Block* bl,int nb,int j,U mask,int deg,int rem){
    if(deg+rem<rootdeg) return;
    if(j==nb){
        ++generated[k]; U old=A[k]; A[k]|=mask;
        for(int i=0;i<k;i++) if(delta(i,k)<D){
            ++distfail[k]; A[k]=old; return;
        }
        for(U x=mask;x;x&=x-1) A[low(x)]|=bit(k);
        if(!feasible(k+1)) ++feasfail[k];
        else if(involution(k)) ++invfail[k];
        else {
            Block z[N]; int nz=0;
            for(int t=0;t<nb;t++){
                U m=((1u<<bl[t].len)-1)<<bl[t].lo;
                int yes=pc(mask&m);
                if(yes) z[nz++]={bl[t].lo,yes};
                if(yes<bl[t].len) z[nz++]={bl[t].lo+yes,bl[t].len-yes};
            }
            dfs(k+1,z,nz);
        }
        for(U x=mask;x;x&=x-1) A[low(x)]&=~bit(k);
        A[k]=old; return;
    }
    auto [lo,len]=bl[j]; U m=mask;
    for(int s=0;s<=len;s++){
        gen(k,bl,nb,j+1,m,deg+s,rem-len);
        if(s<len) m|=bit(lo+s);
    }
}
void dfs(int k,const Block* bl,int nb){
    ++nodes[k];
    if(k==N){
        std::puts("UNRESOLVED full graph (certificate failed)");
        for(U row:A) std::printf("%u ",row);
        std::puts(""); std::exit(1);
    }
    Block b[N]; int n=0;
    if(nb<1 || bl[0].lo!=k) std::abort();
    if(bl[0].len>1) b[n++]={k+1,bl[0].len-1};
    for(int i=1;i<nb;i++) b[n++]=bl[i];
    gen(k,b,n,0,0,pc(A[k]),N-k-1);
}
int main(){
    for(rootdeg=0;rootdeg<=6;rootdeg++){
        // Complement if necessary to have average degree <= 6.5; choose a
        // minimum-degree root. Its neighbours form the first initial cell.
        std::fill(std::begin(A),std::end(A),0);
        std::fill(std::begin(nodes),std::end(nodes),0);
        std::fill(std::begin(generated),std::end(generated),0);
        std::fill(std::begin(distfail),std::end(distfail),0);
        std::fill(std::begin(feasfail),std::end(feasfail),0);
        std::fill(std::begin(invfail),std::end(invfail),0);
        Block z[N]; int nz=0;
        U m=((1u<<rootdeg)-1)<<1; A[0]=m;
        for(U x=m;x;x&=x-1) A[low(x)]=1;
        if(rootdeg) z[nz++]={1,rootdeg};
        if(rootdeg<N-1) z[nz++]={rootdeg+1,N-1-rootdeg};
        dfs(1,z,nz);
        uint64_t sn=0,sg=0,sd=0,sf=0,si=0; int deepest=0;
        for(int k=0;k<N;k++){
            sn+=nodes[k]; sg+=generated[k]; sd+=distfail[k];
            sf+=feasfail[k]; si+=invfail[k];
            if(nodes[k]) deepest=k;
        }
        // Each enumerated row is rejected or contributes exactly one DFS node.
        if(nodes[N] || sg!=sd+sf+si+sn-1) std::abort();
        std::printf("PASS min-degree=%d nodes=%llu generated=%llu distance=%llu feasibility=%llu involution=%llu deepest=%d full=0\n",
            rootdeg,(unsigned long long)sn,(unsigned long long)sg,(unsigned long long)sd,
            (unsigned long long)sf,(unsigned long long)si,deepest);
    }
    std::puts("PASS all 14-vertex graphs: rank-9 partial involution (at most four transpositions)");
}
