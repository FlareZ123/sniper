// Exact normalized subset enumeration for fixed small positive-difference count.
// A normalized nonempty set has min 0. Its contribution to ambient n is n-max.
// C++20, optional OpenMP. All checked ranges use n<=128, cap<=32.
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <chrono>
#include <algorithm>
using U=__uint128_t;
using Count=__uint128_t;
static inline int pop(U x){return std::popcount((uint64_t)x)+std::popcount((uint64_t)(x>>64));}
static inline int ctz(U x){assert(x);uint64_t l=x;return l?std::countr_zero(l):64+std::countr_zero((uint64_t)(x>>64));}
static inline U low(int n){return n==128?~U(0):(U(1)<<n)-1;}
struct Hist { Count h[128][33]{}; void add(const Hist& x){for(int i=0;i<128;i++)for(int j=0;j<=32;j++)h[i][j]+=x.h[i][j];} };
struct Search {
    int n, cap;
    Search(int n_,int cap_):n(n_),cap(cap_){}
    // rev has bits at max(S)-x for x in S. seen contains all positive differences.
    void dfs(int m,U rev,U seen,int d,int size,Hist& H) const {
        H.h[m][d]++;
        if(d==cap || m+1>=n)return;
        int budget=cap-d;
        U steps=low(n-m)&~U(1); // v=m+step
        // At budget 1, every distance to a nonzero old element must already occur.
        if(budget==1){
            steps &= seen;
            U r=rev&~(U(1)<<m)&~U(1);
            while(r&&steps){int j=ctz(r);r&=r-1;steps &= seen>>j;}
            while(steps){int j=ctz(steps);steps&=steps-1;H.h[m+j][cap]++;}
            return;
        }
        // If fewer than size new distances are allowed, at least one distance
        // to an old element other than 0 must already be represented.
        if(budget<size){
            U cand=0, r=rev&~(U(1)<<m);
            while(r){int j=ctz(r);r&=r-1;cand|=seen>>j;}
            steps &= cand;
        }
        while(steps){int j=ctz(steps);steps&=steps-1;U next=seen|(rev<<j);int nd=pop(next);if(nd<=cap)dfs(m+j,(rev<<j)|1,next,nd,size+1,H);}
    }
    Hist run(int first=1,int last=-1) const {
        if(last<0)last=n;
        Hist total; total.h[0][0]=first==1;
        #pragma omp parallel
        {
            Hist local;
            #pragma omp for schedule(dynamic,1)
            for(int a=first;a<last;a++) dfs(a,U(1)|(U(1)<<a),U(1)<<a,1,2,local);
            #pragma omp critical
            total.add(local);
        }
        return total;
    }
};
static Hist brute(int n,int cap){Hist H;for(uint64_t s=1;s<(uint64_t(1)<<n);s+=2){int m=63-std::countl_zero(s);int d=0;for(int j=1;j<=m;j++)d+=bool(s&(s>>j));if(d<=cap)H.h[m][d]++;}return H;}
static void print128(Count x){if(x>=10)print128(x/10);std::putchar(char('0'+int(x%10)));}
int main(int argc,char**argv){if(argc!=3&&argc!=5)return 2;int n=atoi(argv[1]),cap=atoi(argv[2]);if(n<2||n>128||cap<1||cap>32)return 2;
    int first=argc==5?atoi(argv[3]):1,last=argc==5?atoi(argv[4]):n;if(first<1||last>n||first>=last)return 2;
    if(first==1)for(int k=2;k<=17;k++)for(int d=1;d<=std::min(cap,k-1);d++){Hist a=Search(k,d).run(), b=brute(k,d);for(int m=0;m<k;m++)for(int j=0;j<=d;j++)assert(a.h[m][j]==b.h[m][j]);}
    auto t=std::chrono::steady_clock::now();Hist h=Search(n,cap).run(first,last);
    for(int m=0;m<n;m++){std::printf("%d",m);for(int d=0;d<=cap;d++){std::putchar(' ');print128(h.h[m][d]);}std::puts("");}
    std::fprintf(stderr,"n=%d cap=%d seconds=%.3f\n",n,cap,std::chrono::duration<double>(std::chrono::steady_clock::now()-t).count());
}
