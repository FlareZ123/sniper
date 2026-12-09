// Exhaustive labelled graphs through order 7; independent greedy zero-forcing closure.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <random>
#include <vector>
using U = uint64_t;
using Adj = std::vector<U>;

bool forceable(const Adj& A,U w) {
    while(w) {
        bool moved=false;
        for(unsigned i=0;i<A.size();++i) if(!(w>>i&1)) {
            U z=A[i]&w;
            if(z && !(z&(z-1))) {w^=z;moved=true;break;}
        }
        if(!moved)return false;
    }
    return true;
}
bool has_four(const Adj& A) {
    unsigned n=A.size();
    for(unsigned a=0;a<n;++a)for(unsigned b=a+1;b<n;++b)
      for(unsigned c=b+1;c<n;++c)for(unsigned d=c+1;d<n;++d)
        if(forceable(A,(1ULL<<a)|(1ULL<<b)|(1ULL<<c)|(1ULL<<d)))return true;
    return false;
}
Adj active_complement(const Adj& A) {
    std::vector<unsigned> v;
    for(unsigned i=0;i<A.size();++i)if(A[i])v.push_back(i);
    Adj H(v.size());
    for(unsigned i=0;i<v.size();++i)for(unsigned j=0;j<v.size();++j)
        if(i!=j && !(A[v[i]]>>v[j]&1))H[i]|=1ULL<<j;
    return H;
}
bool twin(const Adj& H,unsigned a,unsigned b) {
    return !((H[a]^H[b])&~((1ULL<<a)|(1ULL<<b)));
}
bool bad_rectangle(const Adj& H) {
    for(unsigned a=0;a<H.size();++a)for(unsigned b=a+1;b<H.size();++b)if(!twin(H,a,b)) {
        U C=H[a]&H[b];
        for(U X=C;X;X&=X-1) {
            unsigned x=__builtin_ctzll(X);
            for(U Y=X&(X-1);Y;Y&=Y-1)if(!twin(H,x,__builtin_ctzll(Y)))return true;
        }
    }
    return false;
}
bool admissible_quotient(const Adj& H) {
    std::vector<unsigned> rep;
    std::vector<U> cls;
    for(unsigned i=0;i<H.size();++i) {
        unsigned j=0;
        while(j<rep.size()&&!twin(H,i,rep[j]))++j;
        if(j==rep.size()){rep.push_back(i);cls.push_back(0);}
        cls[j]|=1ULL<<i;
    }
    unsigned m=rep.size();Adj Q(m);U thick=0;
    for(unsigned i=0;i<m;++i) {
        if(H[rep[i]]&cls[i])thick|=1ULL<<i;
        for(unsigned j=0;j<m;++j)if(i!=j && (H[rep[i]]>>rep[j]&1))Q[i]|=1ULL<<j;
    }
    for(unsigned i=0;i<m;++i)for(unsigned j=i+1;j<m;++j) {
        U C=Q[i]&Q[j];
        if(C&&(C&(C-1)))return false;
        if(Q[i]>>j&1) {
            bool a=thick>>i&1,b=thick>>j&1;
            if((a&&b)||(C&&(a||b)))return false;
        }
    }
    return true;
}
void check(const Adj& A,uint64_t& good) {
    Adj H=active_complement(A);
    bool f=has_four(A),bad=bad_rectangle(H),ok=admissible_quotient(H);
    assert(f==bad && f!=ok);
    good+=ok;
}
int main() {
    uint64_t total=0,good=0;
    for(unsigned n=0;n<=7;++n) {
        std::vector<std::pair<unsigned,unsigned>> edges;
        for(unsigned i=0;i<n;++i)for(unsigned j=i+1;j<n;++j)edges.emplace_back(i,j);
        Adj A(n);uint64_t ng=0,N=1ULL<<edges.size();
        for(U g=0;g<N;++g) {
            if(g) {auto [i,j]=edges[__builtin_ctzll(g)];A[i]^=1ULL<<j;A[j]^=1ULL<<i;}
            check(A,ng);
        }
        total+=N;good+=ng;std::cout<<"n="<<n<<" graphs="<<N<<" mz<=3="<<ng<<"\n";
    }
    std::mt19937_64 rng(20261204);uint64_t rg=0;
    for(unsigned k=0;k<20000;++k) {
        unsigned n=8+rng()%17,p=k%101;Adj A(n);
        for(unsigned i=0;i<n;++i)for(unsigned j=i+1;j<n;++j)if(rng()%100<p) {
            A[i]|=1ULL<<j;A[j]|=1ULL<<i;
        }
        check(A,rg);
    }
    std::cout<<"PASS labelled="<<total<<" admissible="<<good<<" random=20000 admissible="<<rg<<"\n";
}
