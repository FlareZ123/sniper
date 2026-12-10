// Rigorous exact-dyadic Taylor/monotonicity certificate for R_Kn(-x) on [0,1].
// Build: g++ -O3 -std=c++17 certify_complete.cpp -lgmpxx -lgmp -o certify_complete
#include <gmpxx.h>
#include <vector>
#include <set>
#include <iostream>
#include <stdexcept>
#include <string>
#include <algorithm>
#include <chrono>
using Z=mpz_class;
using P=std::vector<Z>;
constexpr unsigned PREC=128, ORDER=4;
Z absz(const Z& v){return v>=0?v:-v;}
void floor_mul_dyadic(Z& x, unsigned long a, unsigned k){
    mpz_mul_ui(x.get_mpz_t(),x.get_mpz_t(),a);
    mpz_fdiv_q_2exp(x.get_mpz_t(),x.get_mpz_t(),k);
}
Z ceil_div_pow2(const Z& x, unsigned k){Z y;mpz_cdiv_q_2exp(y.get_mpz_t(),x.get_mpz_t(),k);return y;}
std::vector<P> polys(int maxn){
    std::vector<P> ps(maxn+1);ps[1]={Z(1)};
    for(int n=2;n<=maxn;++n){
        P a(n*(n-1)/2+1);a[0]=1;
        // p_n(q)=1-sum_{k<n} binom(n-1,k-1) q^{k(n-k)} p_k(q).
        // Store p_n(-x), so each multiplier has parity (-1)^{k(n-k)}.
        for(int k=1;k<n;++k){
            Z c;mpz_bin_uiui(c.get_mpz_t(),n-1,k-1);
            int shift=k*(n-k); if(shift%2==0)c=-c;
            for(size_t j=0;j<ps[k].size();++j)
                mpz_addmul(a[shift+j].get_mpz_t(),c.get_mpz_t(),ps[k][j].get_mpz_t());
        }
        while(a.size()>1&&a.back()==0)a.pop_back();ps[n]=std::move(a);
    }
    return ps;
}
struct Cert {
    const P& p; unsigned degree;
    P scaled,rem; Z E;
    long long nodes=0,signcert=0,monocert=0;
    int maxdepth=0,interior=0;
    std::set<std::pair<unsigned long,unsigned>> endpoint_roots;
    Cert(const P& p_):p(p_),degree(p.size()-1),scaled(p.size()){
        for(unsigned i=0;i<=degree;++i)scaled[i]=p[i]<<PREC;
        // All ORDER+1 simultaneous-Horner coefficients have rounding error at most E.
        mpz_ui_pow_ui(E.get_mpz_t(),degree+2,ORDER+2);
        if(degree>=ORDER+1){
            rem.resize(degree-ORDER);
            for(unsigned i=ORDER+1;i<=degree;++i){
                Z c;mpz_bin_uiui(c.get_mpz_t(),i,ORDER+1);
                rem[i-ORDER-1]=(absz(p[i])*c)<<PREC;
            }
        }else rem={Z(0)};
    }
    Z horner(const P& a,unsigned long u,unsigned k)const{
        Z v=0;
        for(auto it=a.rbegin();it!=a.rend();++it){floor_mul_dyadic(v,u,k);v+=*it;}
        return v;
    }
    int endpoint_sign(unsigned long u,unsigned k){
        Z v=horner(scaled,u,k);Z e=degree+1;
        if(v>0)return 1;if(v+e<0)return -1;
        // Rare ambiguous case: exact homogeneous polynomial evaluation at u/2^k.
        Z w=p.back(); unsigned shift=k;
        for(int j=(int)degree-1;j>=0;--j,shift+=k){w*=u;w+=p[j]<<shift;}
        if(w>0)return 1;if(w<0)return -1;
        while(k&&!(u&1UL)){u>>=1;--k;}endpoint_roots.insert({u,k});return 0;
    }
    void visit(unsigned long a,unsigned k){
        ++nodes;maxdepth=std::max(maxdepth,(int)k);
        if(k>=50)throw std::runtime_error("unresolved dyadic interval at depth 50");
        unsigned long c=2*a+1,b=a+1;unsigned l=k+1;
        std::vector<Z> v(ORDER+1);
        for(int i=(int)degree;i>=0;--i){
            for(unsigned j=ORDER;j>0;--j){floor_mul_dyadic(v[j],c,l);v[j]+=v[j-1];}
            floor_mul_dyadic(v[0],c,l);v[0]+=scaled[i];
        }
        // Remainder coefficient upper bound at right endpoint b/2^k.
        Z M=horner(rem,b,k)+rem.size();
        // For each center Taylor coefficient, true scaled value lies in [v_j,v_j+E].
        Z variation=ceil_div_pow2(M,l*(ORDER+1));
        Z derivative_variation=ceil_div_pow2((ORDER+1)*M,l*ORDER);
        for(unsigned j=1;j<=ORDER;++j){
            Z m=std::max(absz(v[j]),absz(v[j]+E));
            variation+=ceil_div_pow2(m,l*j);
            if(j>=2)derivative_variation+=ceil_div_pow2(j*m,l*(j-1));
        }
        if(v[0]>variation || v[0]+E < -variation){++signcert;return;}
        if(v[1]>derivative_variation || v[1]+E < -derivative_variation){
            ++monocert;
            int sa=endpoint_sign(a,k),sb=endpoint_sign(a+1,k);
            if(sa*sb<0)++interior;
            if(sa==0&&sb==0)throw std::runtime_error("two zero endpoints on strictly monotone interval");
            return;
        }
        visit(2*a,k+1);visit(2*a+1,k+1);
    }
    int run(){visit(0,0);return interior+(int)endpoint_roots.size();}
};
int main(int argc,char**argv){
    int minn=argc>1?std::stoi(argv[1]):2,maxn=argc>2?std::stoi(argv[2]):95;
    auto ps=polys(maxn);
    for(int n=minn;n<=maxn;++n){
        auto st=std::chrono::steady_clock::now();Cert cert(ps[n]);int roots=cert.run();int expected=n%4==0||n%4==3;
        if(roots!=expected){std::cerr<<"FAIL n="<<n<<" roots="<<roots<<" expected="<<expected<<"\n";return 1;}
        if(cert.endpoint_sign(0,0)==0||cert.endpoint_sign(1,0)==0){std::cerr<<"FAIL boundary root n="<<n<<"\n";return 1;}
        double sec=std::chrono::duration<double>(std::chrono::steady_clock::now()-st).count();
        std::cout<<n<<" degree="<<cert.degree<<" roots="<<roots<<" sign_leaves="<<cert.signcert<<" monotone_leaves="<<cert.monocert<<" nodes="<<cert.nodes<<" depth="<<cert.maxdepth<<" seconds="<<sec<<std::endl;
    }
}
