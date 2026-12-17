// Exact coefficientwise certificate for MO515934, three active labels, k=2.
// Build: g++ -O3 -std=c++17 early_certificate.cpp -lgmpxx -lgmp -o early
// Run: ./early 5 50  (inclusive threshold interval)
#include <gmpxx.h>
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <vector>
using Z=mpz_class;
using Bytes=std::vector<unsigned char>;
struct Packed {Z a,b;};
static int top2(int r,std::array<int,3> x){
    std::array<int,4> v{r,x[0],x[1],x[2]};
    std::sort(v.begin(),v.end());return v[2]+v[3];
}
static void put(Bytes& out,size_t pos,size_t width,const Z& z){
    if(z==0)return;
    if(mpz_sizeinbase(z.get_mpz_t(),2)>8*width)throw std::runtime_error("coefficient overflow");
    size_t written=0;
    mpz_export(out.data()+pos*width,&written,-1,1,0,0,z.get_mpz_t());
    if(written>width)throw std::runtime_error("export overflow");
}
static Z load(const Bytes& data){Z z;mpz_import(z.get_mpz_t(),data.size(),-1,1,0,0,data.data());return z;}
static Packed make(int r,int t,int stride,size_t width,const std::vector<std::vector<Z>>& choose){
    // The final sample has t+1 labels. For each resulting count vector z,
    // the literal norm comparison decides which possible last labels qualify.
    int n=t+1;
    size_t cells=(size_t)n*stride+n+1;
    Bytes a(cells*width),b(cells*width);
    for(int i=0;i<=n;++i)for(int j=0;j<=n-i;++j){
        std::array<int,3> z{i,j,n-i-j};
        int good=0,bad=0;
        for(int k=0;k<3;++k)if(z[k]){
            auto x=z;--x[k];int delta=top2(r,z)-top2(r+1,x);
            if(delta==1)good+=z[k];else if(delta==-1)bad+=z[k];else if(delta!=0)throw std::runtime_error("bad delta");
        }
        Z m=choose[n][i]*choose[n-i][j];
        size_t pos=(size_t)j*stride+i;
        if(good){Z q=m*good;if(!mpz_divisible_ui_p(q.get_mpz_t(),n))throw std::runtime_error("noninteger A");q/=n;put(a,pos,width,q);}
        if(bad){Z q=m*bad;if(!mpz_divisible_ui_p(q.get_mpz_t(),n))throw std::runtime_error("noninteger B");q/=n;put(b,pos,width,q);}
    }
    return {load(a),load(b)};
}
static Bytes bytes(const Z& z,size_t len){
    Bytes out(len);size_t written=0;
    if(z!=0&&mpz_sizeinbase(z.get_mpz_t(),2)>8*len)throw std::runtime_error("product overflow");
    mpz_export(out.data(),&written,-1,1,0,0,z.get_mpz_t());
    if(written>len)throw std::runtime_error("product export overflow");return out;
}
static bool ge(const unsigned char* a,const unsigned char* b,size_t width){
    for(size_t q=width;q>0;--q)if(a[q-1]!=b[q-1])return a[q-1]>b[q-1];return true;
}
int main(int argc,char** argv){
    int lo=argc>1?std::stoi(argv[1]):5,hi=argc>2?std::stoi(argv[2]):50;
    if(lo<5||hi<lo||hi>1000)throw std::runtime_error("bad range");
    const int M=3*hi+2;
    std::vector<std::vector<Z>> C(M+1);
    for(int n=0;n<=M;++n){C[n].resize(n+1);C[n][0]=C[n][n]=1;for(int k=1;k<n;++k)C[n][k]=C[n-1][k-1]+C[n-1][k];}
    uint64_t cases=0,coeffs=0;
    for(int r=lo;r<=hi;++r){
        for(int t=2*r+2;t<=3*r-3;++t){
            // Each product has total degree 2t+3.  At p=(1,1,1),
            // both factors count subsets of all possible words, so each
            // product coefficient is <=3^(2t+3)<2^(4t+8).  Thus no base carry.
            int deg=2*t+3,stride=deg+1;size_t width=(4*t+8+7)/8;
            auto u=make(r,t,stride,width,C),v=make(r,t+1,stride,width,C);
            Z lhs=v.a*u.b,rhs=u.a*v.b;
            size_t len=((size_t)deg*stride+deg+1)*width;
            auto L=bytes(lhs,len),R=bytes(rhs,len);
            for(int j=0;j<=deg;++j)for(int i=0;i<=deg-j;++i){
                size_t pos=((size_t)j*stride+i)*width;
                if(!ge(L.data()+pos,R.data()+pos,width)){
                    std::cerr<<"negative coefficient r="<<r<<" t="<<t<<" exponents="<<i<<","<<j<<","<<deg-i-j<<"\n";return 1;
                }++coeffs;
            }
            // No wrapped or out-of-degree exponents can occur, as stride
            // exceeds the sum of the first exponents in any product term.
            ++cases;
        }
        std::cout<<"r="<<r<<" cumulative_cases="<<cases<<" coefficients="<<coeffs<<std::endl;
    }
    std::cout<<"PASS "<<cases<<" exact polynomial determinants, "<<coeffs<<" coefficients\n";
}
