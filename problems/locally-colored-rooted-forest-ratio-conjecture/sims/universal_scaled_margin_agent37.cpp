#include <gmpxx.h>
#include <cassert>
#include <iostream>
#include <vector>
using Z=mpz_class;
using V=std::vector<Z>;

// Exact Euler transforms and resolvent. No floating point arithmetic.
static Z div_exact(const Z& s, unsigned n) {
    assert(mpz_divisible_ui_p(s.get_mpz_t(), n));
    Z out; mpz_divexact_ui(out.get_mpz_t(),s.get_mpz_t(),n);
    return out;
}
static void addmul(Z& s,const Z& a,const Z& b) {
    mpz_addmul(s.get_mpz_t(),a.get_mpz_t(),b.get_mpz_t());
}
static void addmul_ui(Z& s,const Z& a,unsigned b) {
    mpz_addmul_ui(s.get_mpz_t(),a.get_mpz_t(),b);
}
int main() {
    constexpr int N=3000;
    V t(N+2),f(N+2),h(N+2),bt(N+2),bf(N+2);
    t[1]=1;f[0]=1;h[0]=1;
    for(int n=1;n<=N+1;n++) {
        for(int k=n;k<=N+1;k+=n)addmul_ui(bt[k],t[n],n);
        Z s=0;for(int j=1;j<=n;j++)addmul(s,bt[j],f[n-j]);
        f[n]=div_exact(s,n);
        for(int k=n;k<=N+1;k+=n)addmul_ui(bf[k],f[n],n);
        s=0;for(int j=1;j<=n;j++)addmul(s,bf[j],h[n-j]);
        h[n]=div_exact(s,n);
        if(n<N+1)t[n+1]=h[n];
    }
    V w(N+1),m(N+1),tf(N+1),a(N+1),b(N+1);
    m[0]=a[0]=1;
    for(int i=1;i<=N;i++)for(int j=i;j<=N;j+=i)addmul_ui(w[j],f[i+1],i);
    for(int n=1;n<=N;n++){
        Z s=0;for(int j=1;j<=n;j++)addmul(s,w[j],m[n-j]);
        m[n]=div_exact(s,n);
    }
    for(int n=1;n<=N;n++)for(int j=1;j<=n;j++)addmul(tf[n],t[j],f[n-j]);
    for(int n=1;n<=N;n++){
        a[n]=m[n];for(int j=1;j<=n;j++)addmul(a[n],tf[j],a[n-j]);
    }
    for(int n=0;n<N;n++)for(int j=0;j<=n;j++)addmul(b[n],a[j],f[n-j]);
    const Z num("23218642647"),den("10000000000");
    Z p=1,q=1;
    for(int k=1;k<=N;k++){
        p*=477;q*=2000;
        if(!((den*a[k]-num*b[k-1])*p*1000000>den*q)){
            std::cerr<<"scaled margin failed k="<<k<<"\n";return 1;
        }
    }
    std::cout<<"UNIVERSAL_SCALED_MARGIN_PASS "<<N<<"\n";
}
