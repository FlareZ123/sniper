// Independent exact verification of the direct-ratio proof finite core.
// Compile: g++ -O3 -std=c++17 short-spider-direct-core-agent41.cpp -lgmpxx -lgmp -o core
#include <gmpxx.h>
#include <vector>
#include <iostream>
#include <cstdlib>
#include <stdexcept>
using Z=mpz_class;
using Vec=std::vector<Z>;

// log-derivative recurrence for U=(1+x)^(m+c)(1+2x)^c,
// or for B^c=(1+3x+x^2)^c. W is the linear coefficient;
// q is the quadratic coefficient of the logarithmic-derivative denominator.
Vec coeff(int W,int n,int q) {
    Vec p(n+4);
    p[0]=1;
    if(n>=1) p[1]=W;
    for(int k=2;k<=n;k++) {
        Z num=(W-3*(k-1))*p[k-1]+q*(n-k+2)*p[k-2];
        if(!mpz_divisible_ui_p(num.get_mpz_t(),k)) throw std::runtime_error("division not exact");
        mpz_divexact_ui(p[k].get_mpz_t(),num.get_mpz_t(),k);
        if(p[k]<=0) throw std::runtime_error("bad coefficient");
    }
    return p;
}
const Z zero=0;
const Z &at(const Vec& p,int i){return i<0||i>=(int)p.size()?zero:p[i];}
int main(int argc,char**argv){
    int N=argc>1?std::atoi(argv[1]):512;
    int start=argc>2?std::atoi(argv[2]):0;
    if(N>512||start<0||start>N)return 2;
    std::vector<Vec> B;
    for(int c=0;c<=N/2;c++)B.push_back(coeff(3*c,2*c,1));
    long long pairs=0,rows=0,slack=0,exceptions=0;
    for(int n=start;n<N;n++){
        for(int c=0;c<=n/2;c++){
            int m=n-2*c;
            Vec u=coeff(m+3*c,n,2),v(n+4),p(n+4),f(n+4),g(n+4);
            for(int i=0;i<n+4;i++){
                v[i]=at(B[c],i-1);
                p[i]=u[i]+v[i];
                f[i]=p[i]+at(u,i-1); // P_(m+1,c)
                g[i]=p[i]+2*at(p,i-1); // G*P
            }
            for(int i=0;i<=n+2;i++){
                Z Du=u[i]*u[i]-at(u,i-1)*u[i+1];
                Z Dp=p[i]*p[i]-at(p,i-1)*p[i+1];
                Z D1=f[i]*p[i]-f[i+1]*at(p,i-1);
                Z D2=f[i]*g[i+1]-f[i+1]*g[i];
                if(D1<0||Dp<0||D2<0){
                    if(D1>=0&&Dp>=0&&c==0&&i==2&&(m==2||m==3)&&D2==-(m-1))exceptions++;
                    else {std::cerr<<"FAIL n,m,c,i "<<n<<","<<m<<","<<c<<","<<i<<" D1="<<D1<<" D2="<<D2<<" Dp="<<Dp<<"\n";return 1;}
                }
                if(m==0&&i<=n){
                    if(4*D1<Du||4*D2<Du||4*Dp<Du||p[i]>3*u[i]){std::cerr<<"FAIL slack c,i "<<c<<","<<i<<"\n";return 1;}
                    slack++;
                }
                rows++;
            }
            pairs++;
        }
        if(n%64==63)std::cerr<<"n through "<<n<<", pairs "<<pairs<<", rows "<<rows<<"\n";
    }
    std::cout<<"PASS direct core "<<start<<"<=n<"<<N<<" pairs="<<pairs<<" rows="<<rows<<" slack="<<slack<<" exceptions="<<exceptions<<"\n";
}
