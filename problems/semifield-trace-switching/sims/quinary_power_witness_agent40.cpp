// Exact p=5 all-extension trace-switching certificate.
// Compile: g++ -O3 -std=c++17 quinary_power_witness_agent40.cpp -o /tmp/q5
// Replay: /tmp/q5 5 15
// Keep assertions enabled. Bounds n<=15 keep shifts and all exponents in range.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
using U = uint64_t;

int n;
vector<U> pw;
U N;
unordered_map<U,unsigned> C;
vector<U> E;

vector<int> digits(U t) {
    vector<int> d(n);
    for (int i=0;i<n;++i) { d[i]=t%5; t/=5; }
    return d;
}
U integer(const vector<int>& d) {
    U t=0;
    for (int i=0;i<n;i++) t+=pw[i]*d[i];
    return t;
}
bool count_positive(U t) { return C.find(t)!=C.end(); }

// One recursion leaf per unordered multiset of four interval exponents.
void count_reps(int depth,int start,U t) {
    if (depth==4) { ++C[t]; return; }
    for (int i=start;i<(int)E.size();++i)
        count_reps(depth+1,i,t+E[i]);
}

// Overapproximation of every alternate's lowest base-five plane, uniformly
// for every q=5^h, using a constant plane with highest digit zero.
bool uniform_low(U t) {
    auto d=digits(t);
    vector<int> w(n);
    for (int h=0;h<=3;h++) for (int r=0;r<5;r++) {
        for (int i=0;i<n;i++)
            w[i]=(d[i]+r+(d[(i+n-1)%n]>=4-h))%5;
        if (count_positive(integer(w))) return false;
    }
    for (int h=1;h<=3;h++) {
        int c=0;
        for (int i=0;i<n;i++) {
            int v=d[i]+h+c;
            w[i]=v%5; c=v/5;
        }
        assert(c==0);
        if (count_positive(integer(w))) return false;
    }
    return true;
}
bool prime_witness(U t) {
    if (!(0<t&&t<N)) return false;
    for (int s=1;s<=3;s++)
        if (count_positive(t+s*N)) return false;
    return true;
}

struct Tr { U out; unsigned c,f; };
vector<Tr> trans(U t,unsigned c) {
    auto d=digits(t);
    vector<Tr> z;
    for (int r=0;r<5;r++) {
        U out=0; unsigned nc=0;
        for (int i=0;i<n;i++) {
            int v=d[i]+r+((c>>i)&1);
            out+=(v%5)*pw[i];
            nc|=(v/5)<<i;
        }
        z.push_back({out,nc,unsigned((r!=0)|((r!=4)<<1))});
    }
    return z;
}

// Exhaust the finite directed graph, not a bounded number of extension
// exponents. A occurs once; B occurs at every subsequent layer.
bool noalias(U A,U B,int minDepth) {
    for (unsigned c0=0;c0<(1u<<n);c0+=2) {
        unsigned target=c0>>1;
        set<array<unsigned,3>> seen;
        vector<array<unsigned,3>> q;
        for (auto [o,c,f]:trans(A,c0))
            if (count_positive(o)) q.push_back({c,f,1});
        for (size_t j=0;j<q.size();j++) {
            auto [c,f,h]=q[j];
            if (!seen.insert({c,f,h}).second) continue;
            if (h>=unsigned(minDepth)&&f==3&&c==target) return false;
            for (auto [o,c2,f2]:trans(B,c))
                if (count_positive(o)) q.push_back({c2,f|f2,2});
        }
    }
    return true;
}

int main(int argc,char** argv) {
    if (argc!=3) {
        cerr<<"Usage: q5 first_degree last_degree (5..15)\n";
        return 2;
    }
    int first=stoi(argv[1]),last=stoi(argv[2]);
    if (first<5||last>15||first>last) return 2;
    for (n=first;n<=last;++n) {
        pw={1};
        for (int i=0;i<n;i++) pw.push_back(5*pw.back());
        N=(pw[n]-1)/4;
        vector<vector<U>> I(n);
        I[0]={0};
        for (int d=1;d<n;d++) for (int i=0;i<n;i++) {
            U t=0;
            for (int j=0;j<d;j++) t+=pw[(i+j)%n];
            I[d].push_back(t);
        }
        unsigned tested=0,low=0,autom=0,skip=0;
        for (unsigned mask=2;mask<(1u<<n);mask++) {
            // The analytic pair obstruction is proved in the manuscript.
            bool excluded=false;
            for (int d=2;d<n-1;d++) if (mask>>d&1)
                for (int e=d+1;e<n-1;e++) if (mask>>e&1)
                    if (e<2*d||2*e-d<n) excluded=true;
            if (excluded) { skip++; continue; }
            ++tested;
            E.clear();
            for (int d=0;d<n;d++) if (mask>>d&1)
                E.insert(E.end(),I[d].begin(),I[d].end());
            C.clear();
            count_reps(0,0,0);
            vector<U> W;
            bool prime=false;
            for (auto [t,c]:C) if (c==1) {
                if (prime_witness(t)) prime=true;
                if (0<t&&t<pw[n-1]) W.push_back(t);
            }
            if (!prime) {
                cerr<<"PRIME FAIL n="<<n<<" mask="<<mask<<"\n";
                return 1;
            }
            sort(W.begin(),W.end());
            bool ok=false;
            for (U t:W) if (uniform_low(t)) {
                ++low;ok=true;break;
            }
            if (!ok) for (U t:W) if (noalias(t,t,1)) {
                ++autom;ok=true;break;
            }
            if (!ok) for (U a:W) {
                for (U b:W) if (noalias(a,b,2)) {
                    ++autom;ok=true;break;
                }
                if (ok) break;
            }
            if (!ok) {
                cerr<<"FAIL n="<<n<<" mask="<<mask<<"\n";
                return 1;
            }
        }
        assert(tested==low+autom);
        assert(tested+skip==(1u<<n)-2);
        cout<<"n="<<n<<" analytic="<<skip<<" low-plane="<<low
            <<" automaton="<<autom<<" total="<<tested+skip<<" PASS"<<endl;
    }
}
