// g++ -std=c++17 -O3 prime_cubic_critic.cpp -o check && ./check
#include <cassert>
#include <cstdlib>
#include <iostream>
#include <set>
#include <tuple>
#include <utility>
using namespace std;
using I = __int128_t;
I ab(I x) { return x < 0 ? -x : x; }
I disc(I u, I v, I w) {
    return u*u*v*v-4*w*u*u*u-4*v*v*v+18*w*u*v-27*w*w;
}
bool irreducible(long long u, long long v, long long w) {
    // Reciprocal is monic. A cubic is reducible iff it has an integer root.
    for (long long k=1; k*k<=llabs(w); ++k) if (w%k==0)
        for (long long q : {k,llabs(w)/k}) for (long long r : {-q,q})
            if (I(r)*r*r+I(u)*r*r+I(v)*r+w==0) return false;
    return true;
}
int main() {
    long long nunit=0;
    for (long long a=3; a<=39; ++a) {
        long long cap=4*a*a*a-27, best=cap, b=4;
        set<pair<long long,long long>> argmin;
        for (long long W=1; W<=cap/23; ++W) {
            while (a*(b+1)*(b+1)<24*W) ++b;
            for (long long A : {-W,W}) for (long long U=-b; U<=b; ++U) {
                long long V=U+a*A;
                if (llabs(U)>llabs(V)) continue;
                ++nunit;
                I d=disc(-a*U,U-a*A,A);
                assert(d==I(a)*a*U*U*V*V+I(4)*U*U*U-I(6)*U*U*V-I(6)*U*V*V+I(4)*V*V*V-I(27)*A*A);
                I prod=W*ab(d);
                if (ab(d)<23 || prod>best || !irreducible(-a*U,U-a*A,A)) continue;
                if (prod<best) { best=(long long)prod; argmin.clear(); }
                argmin.emplace(A,U);
            }
        }
        long long expected=cap;
        pair<long long,long long> arg={1,0};
        if (a<=9) {
            const long long mins[]={23,23,49,257,697,928,2777};
            expected=mins[a-3]; arg={-1,1};
            if (a==3) arg={-1,-1};
            if (a==8) arg={-2,1};
        }
        assert(best==expected && argmin.size()==1 && *argmin.begin()==arg);
    }
    assert(nunit==18207482);
    cout << "unit minima: " << nunit << " exact bounded triples PASS\n";
    const set<tuple<long long,long long,long long>> exceptions={
        {-9,20,49},{-7,12,23},{12,-7,23},{20,-9,49}};
    set<tuple<long long,long long,long long>> found;
    long long ncoeff=0;
    for (long long u=-199; u<=199; ++u) for (long long v=-199; v<=199; ++v) {
        ++ncoeff;
        if (!irreducible(u,v,1)) continue;
        long long d=(long long)ab(disc(u,v,1));
        assert(d>=23);
        if (d<4*max(llabs(u),llabs(v))) found.emplace(u,v,d);
    }
    assert(found==exceptions);
    cout << "monic coefficient lemma: " << ncoeff << " exact pairs PASS\n";
    long long npair=0;
    I maxnum=0,maxden=1;
    for (auto [u0,v,d] : exceptions) for (long long w : {-1LL,1LL}) {
        long long u=w*u0, M=max(llabs(u),llabs(v));
        for (long long a=3; a<=2*M; ++a) for (long long A : {-1LL,1LL}) {
            ++npair;
            I B=A-v-a*w, C=A*(u+a*v+a*a*w)-w;
            I R=A*B*B+A*a*B*C+C*C;
            I p=ab(1+I(u)*a+I(v)*a*a+I(w)*a*a*a);
            I den=d*ab(I(A)*A*a*a-4*A)*R*R;
            assert(den>0 && p<den);
            if (p*maxden>maxnum*den) { maxnum=p; maxden=den; }
        }
    }
    assert(npair==480 && maxnum*276==229*maxden);
    cout << "exceptional quadratic pair: " << npair << " exact cases PASS; max ratio 229/276\n";
}
