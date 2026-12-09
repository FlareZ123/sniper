// Exact finite-region certificate for the equal-mass residual separation theorem.
// g++ -std=c++17 -O3 check_residual_general_agent48.cpp -o check_residual_general
// Uses Boost.Multiprecision only for the small exact incomplete-beta fallback.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using boost::multiprecision::cpp_int;
using U = __uint128_t;
constexpr U SCALE = U(1) << 96;
uint64_t C[64][64];

// Saturation is exact for the only test used: is the upper sum < limit?
static inline void addcap(U &sum, U val, uint64_t count, U limit) {
    if (!val || !count || sum == limit) return;
    if (val > (limit-sum)/count) sum=limit;
    else sum += val*count;
}

vector<U> product_bounds(int N,int L) {
    const int k=(N+1)/2-L, maxd=N-2*L;
    assert(k>=2 && k<=maxd);
    vector<U> H(maxd+1,0);
    U p=SCALE;
    for(int d=1;d<=maxd;++d) {
        if(d<=k) {
            unsigned a=L+d,b=N+2-L-d;
            assert(a<=b);
            p=(p*a+b-1)/b;
            assert(p<=SCALE);
        }
        if(d>=2) H[d]=U(d-1)*p;
    }
    return H;
}

// Max over all d>=dmin with specified parity, ignoring d=0,1.
struct Envelope {
    vector<U> s;
    explicit Envelope(const vector<U>& H):s(H) {
        s.push_back(0);s.push_back(0);
        for(int d=int(H.size())-1;d>=0;--d) s[d]=max(s[d],s[d+2]);
    }
    U operator()(int d,int parity) const {
        d=max(d,2); if((d&1)!=parity) ++d;
        return d<int(s.size())?s[d]:0;
    }
};

// Uses an upper bound on the number of nonminimal cycles; padding only
// increases the number of subsets of each specified cardinality.
bool universal_bound(int N,int L,const vector<U>& H) {
    Envelope E(H);
    const int R=N/L,bmax=N/(L+1);
    assert(R<=63);
    U ub=0;
    for(int q=1;q<=bmax;++q)
        addcap(ub,E(q*(L+1)-L,q&1),C[bmax][q],U(R)*SCALE);
    for(int m=1;m<=R;++m) {
        U limit=U(m)*SCALE,sum=min(ub,limit);
        int kmax=(N-m*L)/(L+1);
        for(int a=0;a<=m && sum<limit;++a) {
            if(a>=2) {
                int d=(a-1)*L;
                if(d<int(H.size()) && ((d+a-1)&1)==0)
                    addcap(sum,H[d],C[m][a],limit);
            }
            for(int b=1;b<=kmax && sum<limit;++b) {
                int q=a+b,d=q*L+b-L;
                // h+q-L-1 even iff d+q-1 even.
                uint64_t cnt=C[m][a]*C[kmax][b];
                addcap(sum,E(d,(q-1)&1),cnt,limit);
            }
        }
        if(sum>=limit) return false;
    }
    return true;
}

vector<cpp_int> binomial_tails(int n) {
    vector<cpp_int> a(n+2),b(n+1);b[0]=1;
    for(int i=1;i<=n;++i)b[i]=b[i-1]*(n-i+1)/i;
    for(int i=n;i>=0;--i)a[i]=a[i+1]+b[i];
    return a;
}
U toU(const cpp_int& x) {
    assert(x>=0 && x<(cpp_int(1)<<128));
    uint64_t lo=(x&((cpp_int(1)<<64)-1)).convert_to<uint64_t>();
    uint64_t hi=(x>>64).convert_to<uint64_t>();
    return (U(hi)<<64)|lo;
}
vector<U> exact_bounds(int N,int L) {
    auto t0=binomial_tails(N+1),t1=binomial_tails(N+3);
    vector<cpp_int> f(N+3);f[0]=1;
    for(int i=1;i<N+3;++i)f[i]=f[i-1]*i;
    vector<cpp_int> A(N+1),B(N+1);
    for(int h=L;h<=N-L;++h) {
        A[h]=t0[h+1]*f[h]*f[N-h]*(N+3)*(N+2);
        B[h]=t1[h+2]*f[h+1]*f[N+1-h];
    }
    cpp_int den=A[L]*B[L+1]-B[L]*A[L+1];assert(den>0);
    vector<U> H(N-2*L+1,0);
    for(int h=L+2;h<=N-L;++h) {
        cpp_int num=B[h]*A[L+1]-A[h]*B[L+1];assert(num>0);
        H[h-L]=toU(((num<<96)+den-1)/den);
    }
    return H;
}

void partitions(int total,int lo,vector<int>& prefix,vector<vector<int>>& out) {
    if(total==0){out.push_back(prefix);return;}
    for(int x=lo;x<=total;++x) {
        prefix.push_back(x);partitions(total-x,x,prefix,out);prefix.pop_back();
    }
}
bool disjoint(const vector<int>& a,const vector<int>& b) {
    size_t i=0,j=0;
    while(i<a.size()&&j<b.size()) {
        if(a[i]==b[j])return false;
        if(a[i]<b[j])++i;else ++j;
    }
    return true;
}
U positive_sum(const vector<int>& a,int L,const vector<U>& H,bool first,U limit) {
    U sum=0;assert(a.size()<63);
    const uint64_t all=(uint64_t(1)<<a.size())-1;
    for(uint64_t mask=1;mask<all && sum<limit;++mask) {
        int h=0,q=0;
        for(size_t i=0;i<a.size();++i)if((mask>>i)&1){h+=a[i];++q;}
        int d=h-L;
        if(d>=2 && ((d+q-1)&1)==(first?0:1)){
            assert(d<int(H.size()));addcap(sum,H[d],1,limit);
        }
    }
    return sum;
}
uint64_t exact_pairs(int N,int L,const vector<U>& H) {
    // The fallback is required only in this tiny region; assert this
    // rather than silently accepting a costly unexplored parameter case.
    assert(N<=20);
    vector<vector<int>> aa,bb;vector<int> pre{L};
    partitions(N-L,L,pre,aa);pre.clear();partitions(N,L+1,pre,bb);
    uint64_t cases=0;
    for(const auto& a:aa)for(const auto& b:bb) {
        if((a.size()&1)!=(b.size()&1) || !disjoint(a,b))continue;
        if(a.size()<4 && b.size()<4)continue; // separate A71 triple theorem
        int m=count(a.begin(),a.end(),L);assert(m>=1);
        U limit=U(m)*SCALE;
        U x=positive_sum(a,L,H,true,limit),y=positive_sum(b,L,H,false,limit);
        if(x>=limit || y>=limit-x) {
            cerr<<"Unresolved pair N="<<N<<" L="<<L<<" a:";
            for(int v:a)cerr<<' '<<v;cerr<<" b:";for(int v:b)cerr<<' '<<v;cerr<<'\n';
            abort();
        }
        ++cases;
    }
    return cases;
}
int main(){
    C[0][0]=1;
    for(int n=1;n<64;++n){C[n][0]=C[n][n]=1;for(int j=1;j<n;++j)C[n][j]=C[n-1][j-1]+C[n-1][j];}
    uint64_t params=0,product_fail=0,exact_fail=0,pairs=0;
    for(int L=2;L<32;++L){
        for(int N=4*L;N<64*L;++N){
            ++params;
            auto H=product_bounds(N,L);
            if(universal_bound(N,L,H))continue;
            ++product_fail;
            H=exact_bounds(N,L);
            if(universal_bound(N,L,H))continue;
            ++exact_fail;
            pairs+=exact_pairs(N,L,H);
        }
        cout<<"L="<<L<<" cumulative "<<params<<" parameters, "<<product_fail<<" beta fallbacks, "<<exact_fail<<" pair fallbacks, "<<pairs<<" pairs\n"<<flush;
    }
    assert(params==29700);
    cout<<"PASS "<<params<<" parameters; "<<product_fail<<" beta fallbacks; "<<exact_fail<<" pair fallbacks; "<<pairs<<" exact residual pairs.\n";
}
