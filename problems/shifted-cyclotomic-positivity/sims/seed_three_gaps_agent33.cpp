// Exact seed certificate for three deficient pairs. C++17, no external libs.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
using i64 = int64_t;
using i128 = __int128_t;
static void check_regular(i64 C, const vector<i64>& W) {
    set<i64> mods;
    for (i64 w : W) for(i64 t=1;t*t<=w;++t) if(w%t==0) {
        mods.insert(t);mods.insert(w/t);
    }
    for(i64 t:mods) {
        int count=0;
        for(i64 w:W) count+=(C-w)%t==0, count-=w%t==0;
        assert(count>=0);
    }
}
static bool in_pair(i64 n,i64 a,i64 b) {
    for(i64 i=0;i*a<=n;++i) if((n-i*a)%b==0) return true;
    return false;
}
static i64 midpoint(i64 C,const vector<i64>& W, int mask) {
    check_regular(C,W);
    i64 D=(i64)W.size()*C-2*accumulate(W.begin(),W.end(),i64(0));
    assert(D>=0);i64 M=D/2;
    i128 B=1;
    for(i64 w:W) B*=1+M/w;
    if(!W.empty())B*=i128(1)<<(W.size()-1);
    // Each denominator coefficient is bounded by the product of coordinate
    // ranges; at every subsequent stage the positive and negative binomial
    // terms are bounded separately by 2^(k-1) times that product.
    assert(B<=numeric_limits<i64>::max());
    vector<i64> F(M+1);F[0]=1;
    for(i64 w:W)for(i64 i=w;i<=M;++i)F[i]+=F[i-w];
    for(i64 w:W) {
        i64 n=C-w;
        for(i64 i=M;i>=n;--i)F[i]-=F[i-n];
    }
    auto mm=minmax_element(F.begin(),F.end());
    assert(*mm.first>=0);
    cout<<"PASS mask="<<mask<<" degree="<<D<<" coefficients="<<M+1
        <<" min="<<*mm.first<<" max="<<*mm.second
        <<" bound="<<(i64)B<<"\n";
    return M+1;
}
int main() {
    const i64 x=100,y=539,z=39,n=910,T=x*y*z,d=T/n,C=T+d;
    assert(T==n*d && C==2104410);
    vector<i64> A={T/x,T/y,T/z}, V={C/11,C/15,C/14};
    vector<i64> W=A;W.push_back(d);W.insert(W.end(),V.begin(),V.end());
    vector<i64> N;for(i64 w:W) N.push_back(C-w);
    for(i64 w:W)assert(0<w && 2*w<C);
    for(i64 w:A) {
        assert(T%w==0 && C%w!=0);
        vector<i64> matches;
        for(i64 k:N)if(k%w==0)matches.push_back(k);
        assert(matches==vector<i64>{T});
    }
    for(i64 v:V)assert(C%v==0);
    assert(C%d==0);
    for(int i=0;i<3;++i) {
        int j=(i+1)%3,k=(i+2)%3;
        i64 g=gcd(A[j],A[k]);
        assert(C%g!=0 && (C-V[i])%g==0 && lcm(A[j],A[k])==T);
        vector<i64> matches, represented;
        for(i64 nn:N) {
            if(nn%g==0)matches.push_back(nn);
            if(in_pair(nn,A[j],A[k]))represented.push_back(nn);
        }
        assert(matches.size()==2);
        assert(find(matches.begin(),matches.end(),T)!=matches.end());
        assert(find(matches.begin(),matches.end(),C-V[i])!=matches.end());
        assert(represented==vector<i64>{T});
    }
    i64 total=0;
    for(int mask=0;mask<8;++mask) {
        vector<i64> U={d};U.insert(U.end(),V.begin(),V.end());
        for(int i=0;i<3;++i)if(mask&(1<<i))U.push_back(A[i]);
        total+=midpoint(C,U,mask);
    }
    cout<<"TOTAL "<<total<<" exact midpoint coefficients\n";
}
