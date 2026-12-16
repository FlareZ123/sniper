// Exact fixed-point largest-part multiset coefficient majorant.
// All rounding is upwards; floating sqrt merely seeds an exactly corrected root.
#include <cstdint>
#include <vector>
#include <cmath>
#include <limits>
#include <cassert>
#include <algorithm>
using U=uint64_t; using W=__uint128_t;
static U cast(W x){assert(x<=std::numeric_limits<U>::max());return U(x);}
static U add(U x,U y){return cast(W(x)+y);}
static U divup(W x,W y){assert(y);return cast(x/y+(x%y!=0));}
static U ratio(U n,U r,U scale){
    W A=W(scale)*scale*n*n*n, B=W(r)*r*r;
    W a=A/B;
    U x=U(std::sqrt((long double)a));
    while(W(x)*x>a)--x;
    while(W(x+1)*(x+1)<=a)++x;
    return x+(W(x)*x*B<A);
}
extern "C" U dyck_finite69(const U *w,const int *cut,int N,U Q){
    assert(N<=10000 && Q<=1000000000000ULL);
    std::vector<U> f(N+1),q(N+1),err(N+1);
    f[0]=Q;
    for(int r=1;r<=N;++r){
        std::fill(q.begin(),q.end(),0);
        U v=Q;
        for(int k=1;k*r<=N;++k){
            if(k>1)v=divup(W(v)*w[r],W(Q)*k);
            int o=k*r;
            for(int i=0;i+o<=N;++i)if(f[i])q[i+o]=add(q[i+o],divup(W(v)*f[i],Q));
        }
        for(int n=r+1;n<=N;++n)if(n-r>cut[n] && q[n])
            err[n]=add(err[n],divup(W(ratio(n,r,Q))*q[n],Q));
        for(int n=r;n<=N;++n)if(q[n])f[n]=add(f[n],divup(W(w[r])*q[n],Q));
    }
    return *std::max_element(err.begin(),err.end());
}
