// Exact complete-graph MST monotonicity certificate, Agent 25.
// g++ -O3 -std=c++17 mst_monotonicity_agent25.cpp -lgmpxx -lgmp -o mstmon
// ./mstmon 270
#include <gmpxx.h>
#include <vector>
#include <iostream>
#include <stdexcept>
#include <cstdlib>
using Z=mpz_class;
using Q=mpq_class;
using Vec=std::vector<Z>;
struct Term {size_t i; Z v;};
using Poly=std::vector<Term>;
Q rational_integral(const Vec& p,const Z& D,unsigned shift){
    Z num=0,w;
    for(size_t i=0;i<p.size();++i) if(p[i]!=0){
        if(i+shift==0) throw std::runtime_error("constant in exponential integral");
        mpz_divexact_ui(w.get_mpz_t(),D.get_mpz_t(),i+shift);
        mpz_addmul(num.get_mpz_t(),w.get_mpz_t(),p[i].get_mpz_t());
    }
    Q q(num,D);q.canonicalize();return q;
}
void require(bool b,const char* s){if(!b)throw std::runtime_error(s);}
int main(int argc,char** argv){
    unsigned N=argc>1?std::stoul(argv[1]):100;
    require(N>=4,"N<4");
    std::vector<Poly> c(N+1);c[1].push_back({0,Z(1)});
    Z D=1; size_t oldm=1;
    Q prevL=0,prevA=0,prevB=0;
    for(unsigned n=2;n<=N;++n){
        size_t m=size_t(n)*(n-1)/2;
        Vec cn(m+1),p(m+1);cn[0]=1;
        Z a=1,b=n-1;
        for(unsigned k=1;k<n;++k){
            size_t shift=size_t(k)*(n-k);
            for(const auto& term:c[k]){
                auto i=shift+term.i;
                mpz_submul(cn[i].get_mpz_t(),a.get_mpz_t(),term.v.get_mpz_t());
                mpz_addmul(p[i].get_mpz_t(),b.get_mpz_t(),term.v.get_mpz_t());
            }
            a=b;
            b*=n-1-k;mpz_divexact_ui(b.get_mpz_t(),b.get_mpz_t(),k+1);
        }
        Z sum=0;for(size_t i=0;i<=m;++i){sum+=cn[i];if(cn[i]!=0)c[n].push_back({i,std::move(cn[i])});}
        require(sum==0,"connectivity at q=1");
        for(size_t i=oldm+1;i<=m+1;++i)mpz_lcm_ui(D.get_mpz_t(),D.get_mpz_t(),i);
        oldm=m+1;
        Q L=rational_integral(p,D,0);
        require((n<=8&&L>prevL)||(n>8&&L<prevL),"length monotonicity failed");prevL=L;
        if(n<3)continue;
        Q A=Q(n,(n-1)*(n-2))*(Q(2*(n-1))-n*L);A.canonicalize();
        if(n>3)require(A>prevA,"adjacent monotonicity failed");prevA=A;
        Q B=0;if(n>=4){B=(n-4*A)/(n-3);B.canonicalize();if(n>4)require(B>prevB,"disjoint monotonicity failed");prevB=B;}
        if(n<=5||n%10==0||n==N){std::cout.precision(16);std::cout<<n<<" "<<L.get_d()<<" "<<A.get_d()<<" "<<B.get_d()<<std::endl;}
    }
    std::cout<<"PASS n<= "<<N<<std::endl;
}
