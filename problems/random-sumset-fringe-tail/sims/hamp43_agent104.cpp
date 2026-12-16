// Exact anchored difference and independent anchored cross-sum histograms.
// C++20, optional OpenMP. All counts fit uint64_t in the tested range.
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <string>
#include <algorithm>
using U = std::uint64_t;
struct Result {
    std::array<U,64> count{};
    void add(const Result& x, U multiplicity=1) {
        for (unsigned j=0;j<count.size();++j) count[j] += multiplicity*x.count[j];
    }
};
// A bit is possible iff it lies in P; it is forced present iff in I.
// J is the reversal of I in n bits. pending contains exactly the distances
// not proved present or absent; missing counts those proved absent.
static void diff_dfs(int n,int K,U I,U J,U P,U pending,int missing,int free,Result& out) {
    while (pending) {
        int d=63-std::countl_zero(pending);
        U cand=P&(P>>d);
        if (!cand) {
            pending ^= U(1)<<d;
            if (++missing>K) return;
            continue;
        }
        // If a witness has one selected endpoint, branch on the other.
        U left=I&(P>>d), right=P&(I>>d);
        int v=left ? std::countr_zero(left)+d : std::countr_zero(right ? right : cand);
        U b=U(1)<<v, rev=U(1)<<(n-1-v);
        assert((P&b)&&!(I&b)&&free>0);
        U gained=(I>>v)|(J>>(n-1-v));
        diff_dfs(n,K,I|b,J|rev,P,pending&~gained,missing,free-1,out);
        // Tail recursion on the disjoint branch in which v is absent.
        P ^= b;
        --free;
    }
    out.count[missing] += U(1)<<free;
}
static Result anchored_differences(int n,int K) {
    assert(n>=2&&n<=47&&K>=0&&K<=n-2);
    U all=(U(1)<<n)-1;
    int prefix=std::min(10,n-2);
    if(prefix%2) --prefix; // complete left/right pairs for reversal symmetry
    U tasks=U(1)<<prefix;
    Result total;
    #pragma omp parallel
    {
        Result thread;
        #pragma omp for schedule(dynamic,8)
        for (U m=0;m<tasks;++m) {
            U other=0;
            for(int j=0;j<prefix;++j) if(m>>j&1) other|=U(1)<<(j^1);
            if(m>other) continue;
            U I=U(1)|(U(1)<<(n-1)), J=I, P=all, D=I;
            for(int j=0;j<prefix;++j){
                int v=j%2==0?1+j/2:n-2-j/2;
                U b=U(1)<<v;
                if(m>>j&1){D|=(I>>v)|(J>>(n-1-v));I|=b;J|=U(1)<<(n-1-v);}
                else P^=b;
            }
            Result tmp;
            diff_dfs(n,K,I,J,P,all&~D,0,n-2-prefix,tmp);
            thread.add(tmp,m==other?1:2);
        }
        #pragma omp critical
        total.add(thread);
    }
    return total;
}
// Cross sums s=0,...,m-1 of two independent anchored m-bit arrays A,B.
// P is possible A; Q is reversed possible B; J is reversed selected B.
static void cross_dfs(int m,int K,U A,U B,U J,U P,U Q,U pending,int missing,int free,Result& out) {
    while(pending){
        int s=std::countr_zero(pending), sh=m-1-s;
        U cand=P&(Q>>sh);
        if(!cand){pending^=U(1)<<s;if(++missing>K)return;continue;}
        U left=A&(Q>>sh), right=P&(J>>sh);
        if(left){
            int j=s-std::countr_zero(left);U b=U(1)<<j, rev=U(1)<<(m-1-j);
            assert((Q&rev)&&!(B&b)&&free>0);
            cross_dfs(m,K,A,B|b,J|rev,P,Q,pending&~(A<<j),missing,free-1,out);
            Q^=rev;
        }else{
            int i=std::countr_zero(right?right:cand);U b=U(1)<<i;
            assert((P&b)&&!(A&b)&&free>0);
            cross_dfs(m,K,A|b,B,J,P,Q,pending&~(B<<i),missing,free-1,out);
            P^=b;
        }
        --free;
    }
    out.count[missing]+=U(1)<<free;
}
static Result anchored_cross(int m,int K){
    assert(m>=1&&m<=23&&K>=0&&K<=m-1);
    U all=(U(1)<<m)-1;
    int prefix=std::min(10,2*(m-1)); U tasks=U(1)<<prefix;
    Result total;
    #pragma omp parallel
    {
        Result thread;
        #pragma omp for schedule(dynamic,8)
        for(U x=0;x<tasks;++x){
            U other=0;
            for(int j=0;j<prefix;++j)if(x>>j&1)other|=U(1)<<(j^1);
            if(x>other)continue;
            U A=1,B=1,J=U(1)<<(m-1),P=all,Q=all,D=1;
            for(int j=0;j<prefix;++j){
                int i=1+j/2;U b=U(1)<<i,rev=U(1)<<(m-1-i);
                if(j%2==0){if(x>>j&1){D|=B<<i;A|=b;}else P^=b;}
                else{if(x>>j&1){D|=A<<i;B|=b;J|=rev;}else Q^=rev;}
            }
            Result tmp;
            cross_dfs(m,K,A,B,J,P,Q,all&~D,0,2*(m-1)-prefix,tmp);
            thread.add(tmp,x==other?1:2);
        }
        #pragma omp critical
        total.add(thread);
    }
    return total;
}
int main(int argc,char** argv){
    if(argc!=4){std::cerr<<"usage: counter diff|cross SIZE MAX_MISSING\n";return 2;}
    std::string mode=argv[1];int n=std::atoi(argv[2]),K=std::atoi(argv[3]);
    if(mode!="diff"&&mode!="cross")return 2;
    auto r=mode=="diff"?anchored_differences(n,K):anchored_cross(n,K);
    for(int k=0;k<=K;++k){if(k)std::cout<<' ';std::cout<<r.count[k];}
    std::cout<<'\n';
}
