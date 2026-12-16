// Exact finite certificate for the sharp quadratic mean threshold.
// Input: one residual length per line, as printed by sharp_quadratic.py.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
int main() {
    vector<int> lengths;
    int n;
    while (cin >> n) lengths.push_back(n);
    assert(!lengths.empty() && is_sorted(lengths.begin(), lengths.end()));
    assert(adjacent_find(lengths.begin(), lengths.end()) == lengths.end());
    assert(lengths.front() > 0 && lengths.back() < 2048);
    auto upper = [](int l) {
        return int((84LL*l*l + 121LL*(l-1))/242);
    };
    int M = max(upper(lengths.back()), 4000);
    vector<int> spf(M+1);
    for (int p=2;p<=M;++p) if (!spf[p]) {
        spf[p]=p;
        if (1LL*p*p<=M)
            for (int j=p*p;j<=M;j+=p) if (!spf[j]) spf[j]=p;
    }
    vector<vector<int>> factors(M+1);
    for (int i=2;i<=M;++i) {
        int x=i;
        while (x>1) {
            int p=spf[x];
            assert(p>=2 && x%p==0 && spf[p]==p);
            factors[i].push_back(p);
            do { x/=p; } while (x%p==0);
        }
    }
    vector<int> count(M+1);
    uint64_t windows=0, violations=0;
    for (int l:lengths) {
        fill(count.begin(),count.end(),0);
        int distinct=0;
        for (int b=1;b<=upper(l);++b) {
            for (int p:factors[b]) if (++count[p]==1) ++distinct;
            if (b>l) for (int p:factors[b-l]) if (--count[p]==0) --distinct;
            if (b>=l) {
                ++windows;
                assert(121LL*(2LL*b-l+1)<=84LL*l*l);
                if (distinct>l) {
                    ++violations;
                    cout<<"Violation: L="<<l<<", start="<<b-l+1<<", end="<<b<<", omega="<<distinct<<"\n";
                    assert(l==11 && b==47 && distinct==12);
                }
            }
        }
    }
    assert(violations==1);
    cout<<"PASS: "<<windows<<" windows; unique violation at equality.\n";
    // Independently check all original square-band centers for odd L<=119.
    // The manuscript's original strict primorial obstruction covers L>=121.
    vector<int> equality;
    uint64_t original=0;
    for (int c=1;c<=59;++c) {
        for (int k=c*c+1;k<=(c+1)*(c+1);++k) {
            ++original;
            set<int> primes;
            for (int i=k-c;i<=k+c;++i)
                primes.insert(factors[i].begin(), factors[i].end());
            assert(primes.size()<=size_t(2*c+1));
            if (primes.size()==size_t(2*c+1)) equality.push_back(k);
        }
    }
    assert((equality==vector<int>{4,9,14,16,34,36,64}));
    cout<<"PASS: "<<original<<" original centers; equalities 4,9,14,16,34,36,64.\n";
}
