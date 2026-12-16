// Exact finite checks of uniform log-convexity, using GMP integer arithmetic.
// g++ -O3 -std=c++17 logconvex_all99.cpp -lgmpxx -lgmp -o logconvex_all99
#include <gmpxx.h>
#include <cassert>
#include <iostream>
#include <vector>
#include <map>
#include <chrono>
#include <cstdlib>
using Z=mpz_class;
using Vec=std::vector<Z>;
struct Counts {Vec f,t;};
void addmul(Z& v,const Z& a,const Z& b){mpz_addmul(v.get_mpz_t(),a.get_mpz_t(),b.get_mpz_t());}
Z exactdiv(Z v,unsigned d){assert(mpz_divisible_ui_p(v.get_mpz_t(),d));mpz_divexact_ui(v.get_mpz_t(),v.get_mpz_t(),d);return v;}
Counts counts(int N,int m){
    Vec f(N+1),t(N+2),p(N+1),q(N+1),b_inf(N+1);
    f[0]=1;t[1]=1;b_inf[0]=1;
    std::vector<Vec> b;
    if(m){b.assign(m+1,Vec(N+1));b[0][0]=1;}
    for(int n=1;n<=N;++n){
        Z nt=n*t[n];
        for(int j=n;j<=N;j+=n)p[j]+=nt;
        Z v=0;for(int j=1;j<=n;++j)addmul(v,p[j],f[n-j]);
        f[n]=exactdiv(v,n);
        if(!m){
            // B_inf is the Euler product of nonempty forest types, one group per type.
            Z nf=n*f[n];for(int j=n;j<=N;j+=n)q[j]+=nf;
            v=0;for(int j=1;j<=n;++j)addmul(v,q[j],b_inf[n-j]);
            b_inf[n]=exactdiv(v,n);t[n+1]=b_inf[n];
        }else{
            for(int k=1;k<=std::min(n,m);++k){
                // k b[k,n] = sum_i sum_d f[d] b[k-i,n-id].
                if(k==1){b[k][n]=f[n];t[n+1]+=b[k][n];continue;}
                v=0;
                for(int i=1;i<k;++i){
                    const Vec& prev=b[k-i];
                    for(int d=1;d<=(n-k+i)/i;++d)addmul(v,f[d],prev[n-i*d]);
                }
                if(n%k==0)v+=f[n/k];
                b[k][n]=exactdiv(v,k);t[n+1]+=b[k][n];
            }
        }
    }
    return {f,t};
}
void check_single(const Counts& c,int m,int N){
    std::map<int,Z> want;
    if(m==2)want={{3,-2},{5,-21},{7,-21}};
    else if(m==3)want={{3,-1}};
    else if(m==4)want={{3,-1},{5,-17}};
    else want={{3,-1},{5,-9}};
    for(int n=1;n<N;++n)assert(c.f[n-1]*c.f[n+1]>c.f[n]*c.f[n]);
    for(int n=2;n<N;++n){
        Z d=c.t[n-1]*c.t[n+1]-c.t[n]*c.t[n];
        if(want.count(n))assert(d==want[n]);else assert(d>0);
    }
    std::cout<<"m="<<m<<" exact determinant signs PASS through n="<<N-1<<std::endl;
}
int main(int argc,char**argv){
    // m=0 denotes infinity. Optional single cap for timing.
    int N=argc>1?std::atoi(argv[1]):750;
    int M=argc>2?std::atoi(argv[2]):20;
    if(argc>3){int m=std::atoi(argv[3]); auto c=counts(N,m);check_single(c,m,N);return 0;}
    auto upper=counts(N,0);check_single(upper,0,N);
    auto lower=counts(N,M);check_single(lower,M,N);
    int failsF=0,failsT=0;
    for(int n=1;n<N;++n)if(lower.f[n-1]*lower.f[n+1]<=upper.f[n]*upper.f[n])++failsF;
    for(int n=2;n<N;++n)if(n!=3&&n!=5&&lower.t[n-1]*lower.t[n+1]<=upper.t[n]*upper.t[n])++failsT;
    std::cout<<"cross endpoint m>="<<M<<" fail F="<<failsF<<" T="<<failsT<<std::endl;
    assert(failsF==0&&failsT==0);
    // Low-index tree determinants stabilize since m>=M>=6.
    assert(M>=6);for(int n:{3,5}){
        assert(lower.t[n-1]==upper.t[n-1]&&lower.t[n]==upper.t[n]&&lower.t[n+1]==upper.t[n+1]);
    }
    for(int m=3;m<M;++m)check_single(counts(N,m),m,N);
    std::cout<<"all finite caps and infinity PASS, cutoff "<<N<<std::endl;
}
