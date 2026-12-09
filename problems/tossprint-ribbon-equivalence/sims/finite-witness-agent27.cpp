// Independent exceptional-size certificate; canonical witnesses, no DSU.
// g++ -O3 -std=c++17 tossprint-review.cpp -o tossprint-review
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <vector>
using namespace std;

// A word is read left to right as the low to high bits of its integer.
static unsigned rev(unsigned x, unsigned l) {
    unsigned y=0;
    for (unsigned j=0;j<l;++j) y=(y<<1)|((x>>j)&1);
    return y;
}
static unsigned inter(unsigned a,unsigned b,unsigned d,unsigned q) {
    unsigned x=0;
    for(unsigned j=0;j<q;++j) {
        x|=a<<(j*d);
        if(j+1<q) x|=((b>>j)&1)<<(j*d+d-1);
    }
    return x;
}
static vector<vector<unsigned>> cache(19);
// Every returned value is a genuinely equivalent word, by induction.
// We do NOT need to assume that the algorithm produces all equivalence
// representatives: a common witness suffices to prove equality.
static unsigned witness(unsigned n,unsigned x) {
    auto &v=cache.at(n);
    if(v.empty()) v.assign(1u<<(n-1),UINT32_MAX);
    auto &y=v.at(x);
    if(y!=UINT32_MAX) return y;
    y=min(x,rev(x,n-1));
    for(unsigned d=2;d<n;++d) if(n%d==0) {
        const unsigned q=n/d, mask=(1u<<(d-1))-1;
        unsigned a=x&mask, b=0;
        bool ok=true;
        for(unsigned j=0;j<q;++j) {
            if(((x>>(j*d))&mask)!=a) { ok=false;break; }
            if(j+1<q) b|=((x>>(j*d+d-1))&1)<<j;
        }
        if(ok) y=min(y,inter(witness(d,a),witness(q,b),d,q));
    }
    return y;
}
// All interval endpoints; prefix sum differences compute ones directly.
static string signature(unsigned n,unsigned x) {
    const unsigned l=n-1;
    vector<unsigned> prefix(n,0);
    for(unsigned j=0;j<l;++j) prefix[j+1]=prefix[j]+((x>>j)&1);
    string key(l*(l+3)/2,'\0');
    for(unsigned i=0;i<l;++i) for(unsigned j=i+1;j<=l;++j) {
        unsigned d=j-i,k=prefix[j]-prefix[i];
        unsigned offset=(d-1)*(d+2)/2;
        ++key.at(offset+k);
    }
    return key;
}
int main() {
    for(unsigned n: {1u,2u,8u,16u,18u}) {
        unsigned total=1u<<(n-1), mismatch=0;
        map<string,unsigned> sig_to_witness;
        set<unsigned> distinct;
        for(unsigned x=0;x<total;++x) {
            unsigned y=witness(n,x);
            string sig=signature(n,x);
            assert(sig==signature(n,y));
            distinct.insert(y);
            auto [it,inserted]=sig_to_witness.emplace(sig,y);
            if(!inserted && it->second!=y) ++mismatch;
        }
        cout<<"n="<<n<<" words="<<total<<" witnesses="<<distinct.size()
            <<" tossprints="<<sig_to_witness.size()<<" conflicts="<<mismatch<<"\n";
        assert(!mismatch);
    }
}
