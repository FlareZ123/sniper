// Exact finite quarter-cap certificate via homogeneous central-factorial expansion
// and Euclidean carries. Requires GMP: g++ -O3 -std=c++17 QuarterExact12.cpp -lgmpxx -lgmp
#include <gmpxx.h>
#include <cassert>
#include <iostream>
#include <vector>
#include <algorithm>
#include <cstdlib>
using Z=mpz_class;
using V=std::vector<Z>;

V secants(int N) {
    V E(N+1); E[0]=1;
    for(int m=1;m<=N;++m){
        Z b=1,s=0;
        for(int j=0;j<m;++j){
            if((m-j)&1) s+=b*E[j]; else s-=b*E[j];
            b*=static_cast<unsigned long>(2*m-2*j)*(2*m-2*j-1);
            unsigned long den=static_cast<unsigned long>(2*j+1)*(2*j+2);
            assert(mpz_divisible_ui_p(b.get_mpz_t(),den));
            mpz_divexact_ui(b.get_mpz_t(),b.get_mpz_t(),den);
        }
        assert(s>0); E[m]=std::move(s);
    }
    return E;
}

// C_j here includes the common odd-square product W. This avoids rational arithmetic.
V tails(int m,const V&E,const V&f){
    V C(m); Z s=0;
    for(int h=m;h>=1;--h){
        Z q=f[h-1]; if(h<m)q-=(2*m-1)*f[h];
        s+=E[h]*q; assert(s>0); C[h-1]=s;
    }
    assert(s==(2*m-1)*f[0]);
    return C;
}

// t=X, t+1=Y, so Q=(X+Y)^2 and a degree deficit is supplied by (Y-X)^2.
// Output the signed integral multiplicities of X^a Y^(d-a).
V signed_basis(const V&C){
    int l=static_cast<int>(C.size())-1;
    V h(1,C[l]), p(1,Z(1));
    for(int k=1;k<=l;++k){
        V nh(2*k+1),np(2*k+1);
        for(int j=0;j<=2*k-2;++j){
            nh[j]+=h[j]; nh[j+1]+=2*h[j]; nh[j+2]+=h[j];
            np[j]+=p[j]; np[j+1]-=2*p[j]; np[j+2]+=p[j];
        }
        for(int j=0;j<=2*k;++j)nh[j]+=C[l-k]*np[j];
        h.swap(nh);p.swap(np);
    }
    for(auto&v:h){
        assert(mpz_divisible_2exp_p(v.get_mpz_t(),2*l));
        mpz_tdiv_q_2exp(v.get_mpz_t(),v.get_mpz_t(),2*l);
    }
    return h;
}

// Carry A(t+1)=(A-1)t+(t+A). The Euclidean remainders are nonnegative,
// including for negative signed multiplicities. Store just the current row.
bool carry(const V&h,unsigned long A){
    int d=static_cast<int>(h.size())-1;
    if(A==1)return std::all_of(h.begin(),h.end(),[](const Z&x){return x>=0;});
    V v(d+1),w(d+1);v[0]=h[0]; Z q;
    for(int b=d;b>=1;--b){
        int last=d-b;
        for(int a=0;a<=last+1;++a)w[a]=0;
        for(int a=0;a<=last;++a){
            unsigned long r=mpz_fdiv_q_ui(q.get_mpz_t(),v[a].get_mpz_t(),A);
            assert(r<A);
            w[a]+=q;
            mpz_addmul_ui(w[a+1].get_mpz_t(),q.get_mpz_t(),A-1);
        }
        w[last+1]+=h[last+1];v.swap(w);
    }
    return std::all_of(v.begin(),v.end(),[](const Z&x){return x>=0;});
}
int main(int argc,char**argv){
    int M=argc>1?std::atoi(argv[1]):500, start=argc>2?std::atoi(argv[2]):1;
    V E=secants(M),f(1,Z(1));int passed=0;
    for(int m=1;m<=M;++m){
        if(m>1){unsigned long r=2*m-3;f.push_back(0);for(int j=m-1;j>=0;--j){f[j]*=r*r;if(j)f[j]+=f[j-1];}}
        if(m<start)continue;
        V C=tails(m,E,f);V h=signed_basis(C);
        if(!carry(h,(m+1)/2)){std::cerr<<"FAIL m="<<m<<"\n";return 1;}
        ++passed;if(m%25==0||m==M)std::cout<<"PASS through m="<<m<<" cases="<<passed<<std::endl;
    }
    std::cout<<"EXACT PASS m="<<start<<".."<<M<<" ("<<passed<<" cases)\n";
}
