// Exact, solver-free replay for the minimum positive C5 blow-up companion.
// g++ -O3 -std=c++17 c5_dnf_agent15.cpp -o c5_dnf_agent15
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <string>
#include <vector>
using namespace std;
using U = uint64_t;
struct Term { U p, n; };
vector<Term> terms;
vector<vector<int>> clauses;
U nodes=0;
int maxd=0;
inline bool consistent(Term t,U p,U n) { return !(t.p&n) && !(t.n&p); }
inline bool satisfied(Term t,U p,U n) { return (t.p&p)==t.p && (t.n&n)==t.n; }
// Every clause is a disjunction of partial assignments. Choose an unsatisfied
// clause with fewest surviving terms; branch on every surviving term.
bool dfs(U p,U n,int d) {
    assert(!(p&n));
    ++nodes; maxd=max(maxd,d);
    int best=-1, bc=numeric_limits<int>::max();
    for(int i=0;i<(int)clauses.size();++i) {
        int c=0; bool sat=false;
        for(int j:clauses[i]) {
            Term t=terms[j];
            if(consistent(t,p,n)) {
                if(satisfied(t,p,n)) {sat=true;break;}
                ++c;
            }
        }
        if(sat) continue;
        if(c==0) return false;
        if(c<bc) {bc=c;best=i;if(c==1)break;}
    }
    if(best<0) {cout<<"SAT "<<p<<" "<<n<<"\n";return true;}
    for(int j:clauses[best]) {
        Term t=terms[j];
        if(consistent(t,p,n)) {
            assert(((p|t.p)!=(p))||((n|t.n)!=(n)));
            if(dfs(p|t.p,n|t.n,d+1)) return true;
        }
    }
    return false;
}
// Independent witness verification by source deletion on every t-set.
// Does not use any of the directed-cycle/lex constraints in the exclusion.
int witness() {
    int n,t,m;cin>>n>>t>>m;
    assert(1<=t && t<=n && n<31);
    vector<uint32_t> in(n,0);
    for(int j=0;j<m;++j) {
        int u,v;cin>>u>>v;
        assert(0<=u && u<n && 0<=v && v<n && u!=v);
        assert(!(in[v]&(1u<<u)) && !(in[u]&(1u<<v)));
        in[v]|=1u<<u;
    }
    U count=0;
    uint32_t limit=1u<<n;
    for(uint32_t s=(1u<<t)-1;s<limit;) {
        uint32_t left=s;
        while(left) {
            uint32_t old=left;
            for(uint32_t x=left;x;x&=x-1) {
                unsigned v=__builtin_ctz(x);
                if(!(in[v]&left)){left^=1u<<v;break;}
            }
            if(left==old) break; // a nonempty subdigraph with no source
        }
        if(!left){cerr<<"acyclic forbidden subset mask "<<s<<"\n";return 1;}
        ++count;
        uint32_t a=s&-s,b=s+a;
        s=b+(((s^b)/a)>>2);
    }
    cout<<"witness n="<<n<<" t="<<t<<" checked="<<count<<" PASS\n";
    return 0;
}
int main(int argc,char**argv) {
    if(argc==2 && string(argv[1])=="witness") return witness();
    int E,T,C;cin>>E>>T>>C;
    assert(E>0 && E<=64 && T>0 && C>0);
    terms.resize(T);
    for(auto &t:terms) {cin>>t.p>>t.n;assert(!(t.p&t.n));}
    clauses.resize(C);
    for(auto &cl:clauses) {
        int k;cin>>k;assert(k>0);cl.resize(k);
        for(int &x:cl){cin>>x;assert(0<=x && x<T);}
    }
    assert(cin);
    // Canonical full orientation can have its first edge bit zero.
    bool res=dfs(0,1,0);
    cout<<"result="<<res<<" nodes="<<nodes<<" maxd="<<maxd<<"\n";
    return res?1:0;
}
