// Exact full-degree root certificates for dyadic sign nodes.
// Build: g++ -O3 -std=c++17 joint_saddle_cert15.cpp -lgmpxx -lgmp -o cert
#include <gmpxx.h>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <algorithm>
using Z=mpz_class;
using Vec=std::vector<Z>;

Z choose(unsigned long n,unsigned long k){Z z;mpz_bin_uiui(z.get_mpz_t(),n,k);return z;}
Z choose(const Z&n,unsigned long k){Z z;mpz_bin_ui(z.get_mpz_t(),n.get_mpz_t(),k);return z;}
Z pack(const Vec&v,size_t block){
    std::vector<uint64_t> a(v.size()*block,0);
    for(size_t i=0;i<v.size();++i){
        size_t used=0;assert(v[i]>=0);assert(mpz_sizeinbase(v[i].get_mpz_t(),2)<=64*block);
        mpz_export(a.data()+i*block,&used,-1,sizeof(uint64_t),0,0,v[i].get_mpz_t());
        assert(used<=block);
    }
    Z result;mpz_import(result.get_mpz_t(),a.size(),-1,sizeof(uint64_t),0,0,a.data());return result;
}
Vec unpack(const Z&z,size_t n,size_t block){
    size_t words=(mpz_sizeinbase(z.get_mpz_t(),2)+63)/64;
    std::vector<uint64_t> a(std::max(words,n*block),0);size_t used=0;
    mpz_export(a.data(),&used,-1,sizeof(uint64_t),0,0,z.get_mpz_t());
    Vec v(n);for(size_t i=0;i<n;++i)mpz_import(v[i].get_mpz_t(),block,-1,sizeof(uint64_t),0,0,a.data()+i*block);
    return v;
}
Vec coeffs(int t,int d){
    int E=t*(d-1),M=t*d;Vec p(M+1),ke(M+1),ko(M+1);
    size_t bp=0,bk=0;
    for(int n=0;n<=M;++n){p[n]=choose(choose(t+n,t),d);bp=std::max(bp,mpz_sizeinbase(p[n].get_mpz_t(),2));
        Z k=choose(M+1,n);bk=std::max(bk,mpz_sizeinbase(k.get_mpz_t(),2));(n%2?ko:ke)[n]=k;}
    size_t lg=0;for(size_t n=1;n<(size_t)M+1;n*=2)++lg;
    size_t block=(bp+bk+lg+2+63)/64;
    Z P=pack(p,block),A=P*pack(ke,block),B=P*pack(ko,block);
    Vec a=unpack(A,M+1,block),b=unpack(B,M+1,block);
    for(int n=0;n<=M;++n)a[n]-=b[n];
    for(int n=E+1;n<=M;++n)assert(a[n]==0);
    a.resize(E+1);
    // Independently check the first 12 coefficients by literal convolution.
    for(int n=0;n<=std::min(E,11);++n){Z w=0;for(int j=0;j<=n;++j)w+=(ke[j]-ko[j])*p[n-j];assert(w==a[n]);}
    return a;
}
int sign_at(const Vec&h,const Z&a,const Z&b){
    assert(a>0 && a<=b && mpz_popcount(b.get_mpz_t())==1);
    unsigned long k=mpz_scan1(b.get_mpz_t(),0);
    int deg=(int)h.size()-1,s=0;while(deg>0&&h[deg]==0)--deg;
    while(s<deg&&h[s]==0)++s;
    // Exact integer interval Horner, scaled by 2^prec. Since |z|<=1,
    // rounding error is at most 2 per step. At prec=k*(deg-s) all
    // divisions are exact, so this always terminates even at a zero.
    unsigned long cap=k*(deg-s),prec=0;
    for(;;){
        Z lo,hi,c,tmp,newlo,newhi;
        mpz_mul_2exp(lo.get_mpz_t(),h[deg].get_mpz_t(),prec);hi=lo;
        for(int n=deg-1;n>=s;--n){
            mpz_mul_2exp(c.get_mpz_t(),h[n].get_mpz_t(),prec);
            tmp=-a*hi;mpz_fdiv_q_2exp(newlo.get_mpz_t(),tmp.get_mpz_t(),k);newlo+=c;
            tmp=-a*lo;mpz_cdiv_q_2exp(newhi.get_mpz_t(),tmp.get_mpz_t(),k);newhi+=c;
            lo.swap(newlo);hi.swap(newhi);
        }
        int sg=lo>0?1:hi<0?-1:0;
        if(sg || lo==hi)return (s%2?-1:1)*sg;
        assert(prec<cap);prec=std::min(cap,prec?2*prec:64UL);
    }
}
int main(){
    int t,d,s,J,N,pass=0,total=0,nodes=0;
    while(std::cin>>t>>d>>s>>J>>N){
        ++total;int E=t*(d-1);assert(t%2==0&&d>=3&&s>=1&&s<J&&N==E/2-s+1);
        Vec h=coeffs(t,d);assert(h[s]>0);
        for(int i=0;i<=E;++i){assert(h[i]==h[E-i]);if(i<s||i>E-s)assert(h[i]==0);}
        Z a,b,ap=0,bp=1;int fails=0,first=-1;
        for(int j=s;j<=E/2;++j){assert(bool(std::cin>>a>>b));assert(a>0&&a<=b&&a*bp>ap*b);ap=a;bp=b;
            if(sign_at(h,a,b)!=((j%2)?-1:1)){if(first<0)first=j;++fails;}++nodes;}
        assert(a==b);
        if(fails==0)++pass;
        std::cout<<"t="<<t<<" d="<<d<<" s="<<s<<" J="<<J<<" nodes="<<N<<" failures="<<fails<<" first="<<first<<std::endl;
    }
    std::cout<<"PASS "<<pass<<"/"<<total<<" full-degree certificates, "<<nodes<<" exact signs"<<std::endl;
    return total>0&&pass==total?0:1;
}
