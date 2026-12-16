#include <gmpxx.h>
#include <cassert>
#include <cstring>
#include <iostream>
#include <vector>
using Z = mpz_class;
Z powz(const Z& x, unsigned long n) {
    Z y;
    mpz_pow_ui(y.get_mpz_t(), x.get_mpz_t(), n);
    return y;
}
int check(const Z& value, unsigned shift, unsigned degree, unsigned width) {
    std::vector<unsigned char> data((degree+1)*width, 0);
    size_t n = 0;
    mpz_export(data.data(), &n, -1, width, 1, 0, value.get_mpz_t());
    assert(n == degree+1);
    auto cmp = [&](unsigned a, unsigned b) {
        return std::memcmp(data.data()+a*width, data.data()+b*width, width);
    };
    bool falling = false;
    unsigned max = 0;
    for (unsigned i=1; i<n; ++i) {
        int c = cmp(i,i-1);
        if (c<0) falling=true;
        if (c>0) assert(!falling);
        if (cmp(i,max)>0) max=i;
    }
    for (unsigned i=0; i<n; ++i)
        if (i!=max) assert(cmp(i,max)<0);
    return int(max+shift);
}
int main() {
    const unsigned a=127,b=517,m=a+b,n=1+10*a+11*b,width=(n+1+7)/8;
    const Z R=powz(Z(2),8*width),S=1+R;
    auto P=[&](unsigned t)->Z { return powz(S,t+1)+powz(R,t-1)*S; };
    auto Q=[&](unsigned t)->Z { return powz(S,t+1)+powz(R,t); };
    Z p=powz(P(8),a)*powz(P(9),b),q=powz(Q(8),a)*powz(Q(9),b);
    Z w=powz(S,8*a+9*b);
    Z d=R*p+q-w,e=R*S*p+R*q;
    int x=check(d,m,n-m,width),y=check(e,m,n+1-m,width);
    assert(x==3805 && y==3807 && y-x>=2);
    std::cout<<"orders "<<n<<" "<<n+1<<"; unique modes "<<x<<" "<<y
             <<"; exact unimodality and gap verified\n";
}
