// Exhaustive certificate generator for t=5 or 6, prescribed maximal mixed leaves.
// Output: fixed-width binary witness records on stdout, JSON statistics on stderr.
// A record is offsets[0..t-1], mixed_mask, then x_0,y_0,...,x_{t-1},y_{t-1}.
// All fields are unsigned bytes. Records follow base / lexicographic gap / mask order.
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;

struct Solver {
    int t, n, mask;
    const vector<int>& a;
    vector<pair<int,int>> pairs;
    uint64_t nodes=0;
    Solver(const vector<int>& offsets, int prescribed):
        t(offsets.size()), n(2*t), mask(prescribed), a(offsets), pairs(t) {}
    bool dfs(int i, uint32_t used, uint64_t finals) {
        ++nodes;
        if(i==t) return true;
        for(int x=1;x<=n;++x) if(!(used & (1u<<(x-1))))
            for(int y=x+1;y<=n;++y) if(!(used & (1u<<(y-1)))) {
                int value=a[i]+x+y;
                if(value%3 || ((x%3!=y%3)!=bool(mask&(1<<i)))) continue;
                int q=value/3;
                if(q<0 || q>=64) abort();
                if(finals & (1ull<<q)) continue;
                pairs[i]={x,y};
                if(dfs(i+1,used|(1u<<(x-1))|(1u<<(y-1)),finals|(1ull<<q)))
                    return true;
            }
        return false;
    }
    void validate(int expected_mixed) const {
        vector<int> labels, finals;
        int mixed=0;
        for(int i=0;i<t;++i) {
            auto [x,y]=pairs[i];
            if(!(1<=x && x<y && y<=n)) abort();
            labels.push_back(x); labels.push_back(y);
            int value=a[i]+x+y;
            if(value%3) abort();
            finals.push_back(value);
            bool m=(x%3!=y%3);
            if(m!=bool(mask&(1<<i))) abort();
            mixed+=m;
        }
        sort(labels.begin(),labels.end());
        for(int i=0;i<n;++i) if(labels[i]!=i+1) abort();
        sort(finals.begin(),finals.end());
        if(adjacent_find(finals.begin(),finals.end())!=finals.end()) abort();
        if(mixed!=expected_mixed) abort();
    }
};

int main(int argc,char**argv) {
    ios::sync_with_stdio(false);
    int t=argc>1?atoi(argv[1]):5;
    if(t!=5 && t!=6) { cerr<<"Only t=5 or t=6 are supported.\n"; return 2; }
    int n=2*t, W=4*t-4, gmax=W+3;
    array<int,3> r{};
    for(int x=1;x<=n;++x) ++r[x%3];
    vector<int> a(t);
    uint64_t raw=0,compatible=0,instances=0,nodes=0,max_nodes=0;
    for(int base=0;base<3;++base) {
        a[0]=base;
        function<void(int)> enumerate=[&](int i) {
            if(i<t) {
                for(int gap=0;gap<=gmax;++gap) { a[i]=a[i-1]+gap; enumerate(i+1); }
                return;
            }
            ++raw;
            if((accumulate(a.begin(),a.end(),0)+t*(2*t+1))%3) return;
            ++compatible;
            array<int,3> c{},quota{};
            for(int value:a) ++c[(3-value%3)%3];
            int X=t;
            for(int j=0;j<3;++j) X=min(X,r[(2*j)%3]+c[j]);
            for(int j=0;j<3;++j) {
                int numerator=2*c[j]+X-r[(2*j)%3];
                if(numerator<0 || numerator%3) abort();
                quota[j]=numerator/3;
                if(quota[j]>c[j]) abort();
            }
            for(int mask=0;mask<(1<<t);++mask) {
                array<int,3> selected{};
                for(int j=0;j<t;++j) if(mask&(1<<j)) ++selected[(3-a[j]%3)%3];
                if(selected!=quota) continue;
                Solver s(a,mask);
                if(!s.dfs(0,0,0)) {
                    cerr<<"{\"status\":\"FAIL\",\"t\":"<<t<<",\"mask\":"<<mask<<",\"offsets\":[";
                    for(int j=0;j<t;++j) { if(j) cerr<<','; cerr<<a[j]; }
                    cerr<<"]}\n"; exit(1);
                }
                s.validate(X);
                ++instances; nodes+=s.nodes; max_nodes=max(max_nodes,s.nodes);
                for(int value:a) cout.put(static_cast<char>(value));
                cout.put(static_cast<char>(mask));
                for(auto [x,y]:s.pairs) { cout.put(static_cast<char>(x)); cout.put(static_cast<char>(y)); }
            }
        };
        enumerate(1);
    }
    cerr<<"{\"status\":\"PASS\",\"t\":"<<t
        <<",\"pair_sum_span\":"<<W<<",\"max_gap\":"<<gmax
        <<",\"raw_vectors\":"<<raw<<",\"compatible_vectors\":"<<compatible
        <<",\"prescribed_mask_instances\":"<<instances<<",\"nodes\":"<<nodes
        <<",\"max_nodes\":"<<max_nodes<<",\"record_bytes\":"<<3*t+1<<"}\n";
}
