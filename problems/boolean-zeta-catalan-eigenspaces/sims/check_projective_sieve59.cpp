// Exact projective rank certificates for the odd eigenvalue-three sieve.
// No external libraries or probabilistic computations.
// Build: g++ -O3 -std=c++17 -Wall -Wextra -Werror check_projective_sieve59.cpp -o sieve59
// Run: ./sieve59 2003 4001
#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdlib>
#include <iostream>
#include <stdexcept>
#include <tuple>
#include <vector>
using namespace std;

static int p;
static vector<int> invs;
static int mod(int x) { x %= p; return x < 0 ? x + p : x; }
static int power(int x, int a) {
    int r = 1;
    while (a) {
        if (a & 1) r = r*x % p;
        x = x*x % p;
        a >>= 1;
    }
    return r;
}
static bool prime(int x) {
    if (x < 2) return false;
    for (int q = 2; q*q <= x; ++q) if (x%q == 0) return false;
    return true;
}

// Exact Gaussian elimination. Row and column support counts choose a
// sparse pivot; they affect only speed, not the rank identity. The
// active submatrix after each step is its pivot Schur complement.
static int rank_exact(vector<vector<int>> a) {
    int n = int(a.size()), rank = 0;
    vector<int> rc(n), cc(n);
    vector<char> ar(n,1), ac(n,1);
    for (int i=0; i<n; ++i)
        for (int j=0; j<n; ++j)
            if (a[i][j]) { ++rc[i]; ++cc[j]; }
    while (true) {
        int i=-1;
        for (int u=0; u<n; ++u)
            if (ar[u] && rc[u]>0 && (i<0 || rc[u]<rc[i])) i=u;
        if (i<0) break;
        int j=-1;
        for (int v=0; v<n; ++v)
            if (ac[v] && a[i][v] && (j<0 || cc[v]<cc[j])) j=v;
        assert(j>=0);
        const int iv=invs[a[i][j]];
        assert(a[i][j]*iv % p == 1);
        vector<int> nz;
        for (int v=0; v<n; ++v)
            if (ac[v] && a[i][v]) nz.push_back(v);
        for (int u=0; u<n; ++u) if (u!=i && ar[u] && a[u][j]) {
            int f=a[u][j]*iv % p;
            for (int v : nz) {
                int old=a[u][v], z=old-f*a[i][v]%p;
                if (z<0) z+=p;
                if (!old && z) { ++rc[u]; ++cc[v]; }
                else if (old && !z) { --rc[u]; --cc[v]; }
                a[u][v]=z;
            }
            assert(a[u][j]==0);
        }
        for (int v : nz) --cc[v];
        ar[i]=0; ac[j]=0;
        assert(cc[j]==0);
        ++rank;
    }
    // Independently check the terminal active submatrix really is zero.
    for (int i=0; i<n; ++i) if (ar[i])
        for (int j=0; j<n; ++j) if (ac[j]) assert(a[i][j]==0);
    return rank;
}

// Projective homogeneous degree residue a, reversal character e.
// Representatives (1,t), t=0,...,p-1, and (0,1), indexed by p.
// J(v)_t=t^a v_(1/t) for t nonzero, and J swaps 0 and infinity.
// An orbit with a disallowed fixed point is forced to zero.
static vector<vector<int>> matrix(int a, int e) {
    vector<int> repr, which(p+1,-1), factor(p+1,0), powers(p);
    for (int x=1; x<p; ++x) powers[x]=power(x,a);
    for (int t=0; t<=p; ++t) {
        if (which[t]!=-1) continue;
        int s=t==0 ? p : t==p ? 0 : invs[t];
        if (s==t) {
            if (powers[t]!=mod(e)) { which[t]=-2; continue; }
            which[t]=int(repr.size()); factor[t]=1; repr.push_back(t);
        } else {
            assert(s>t);
            which[t]=which[s]=int(repr.size()); factor[t]=1;
            factor[s]=mod(e)*invs[t==0 ? 1 : powers[t]] % p;
            repr.push_back(t);
        }
    }
    int n=int(repr.size());
    assert(n==(p+1)/2);  // a odd, exactly one of +/-1 allowed.
    vector<vector<int>> M(n,vector<int>(n));
    auto term=[&](int i,int x,int y) {
        x=mod(x); y=mod(y);
        assert(x || y);
        int t=x ? y*invs[x]%p : p;
        int c=x ? powers[x] : powers[y];
        if (which[t]>=0)
            M[i][which[t]]=mod(M[i][which[t]]+c*factor[t]);
    };
    for (int i=0; i<n; ++i) {
        int t=repr[i], x=t==p ? 0 : 1, y=t==p ? 1 : t;
        term(i,x,x+y);       // U evaluation
        term(i,x+y,y);       // L evaluation
        M[i][i]=mod(M[i][i]-3);
    }
    return M;
}

int main(int argc,char** argv) {
    if (argc<2) throw runtime_error("Usage: sieve59 2003 [4001]");
    for (int z=1; z<argc; ++z) {
        p=atoi(argv[z]);
        assert(p==2003 || p==4001);
        assert(prime(p));
        invs.assign(p,0); invs[1]=1;
        for (int i=2; i<p; ++i) invs[i]=mod(-(p/i)*invs[p%i]);
        for (int i=1; i<p; ++i) assert(i*invs[i]%p==1);
        auto start=chrono::steady_clock::now();
        vector<tuple<int,int,int>> bad;
        int checked=0;
        for (int a=1; a<p-1; a+=2) for (int e : {1,-1}) {
            // With original m=1 mod 4, dividing by D_p changes
            // degree by p+1 and sign by -1. For p=1 mod 4, only
            // a=1 mod 4, e=+1 and a=3 mod 4, e=-1 are relevant.
            // For p=3 mod 4, p-1=2 mod 4 so all odd residues matter.
            if (p%4==1 && e!=(a%4==1 ? 1 : -1)) continue;
            auto M=matrix(a,e);
            int k=int(M.size())-rank_exact(M);
            ++checked;
            if (k) bad.emplace_back(a,e,k);
        }
        vector<tuple<int,int,int>> expected={{1,1,1},{p-2,-1,1}};
        assert(bad==expected);
        assert(checked==(p%4==1 ? (p-1)/2 : p-1));
        cout<<"PASS p="<<p<<" exact relevant projective ranks "<<checked
            <<"; only (residue,sign,nullity):";
        for (auto [a,e,k] : bad) cout<<" ("<<a<<","<<e<<","<<k<<")";
        cout<<"; elapsed="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"s"<<endl;
    }
    return 0;
}
