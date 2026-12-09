// Exact finite-state exclusion; no bound on graph order or vertex degrees.
#include <cassert>
#include <cstdint>
#include <iostream>
#include <unordered_set>
#include <vector>
using namespace std;
using U = uint64_t;
struct State { int M,N,cm,pm,pn,ppn,v,pv; };
struct Result { size_t states; bool accepted; };
Result check(int k, int h) {
    const int E=k*k/4, V=(k+E)/(h+1);
    auto encode = [&](State s) -> U {
        U z=s.M;
        z=z*(E+1)+s.N; z=z*(k+1)+s.cm; z=z*(k+1)+s.pm;
        z=z*(E+1)+s.pn; z=z*(E+1)+s.ppn;
        z=z*(2*V+1)+(s.v+V); z=z*(2*V+1)+(s.pv+V);
        return z;
    };
    auto decode = [&](U z) -> State {
        State s{};
        s.pv=int(z%(2*V+1))-V; z/=2*V+1;
        s.v=int(z%(2*V+1))-V; z/=2*V+1;
        s.ppn=z%(E+1); z/=E+1; s.pn=z%(E+1); z/=E+1;
        s.pm=z%(k+1); z/=k+1; s.cm=z%(k+1); z/=k+1;
        s.N=z%(E+1); z/=E+1; s.M=z;
        return s;
    };
    unordered_set<U> seen;
    vector<U> queue;
    auto transitions = [&](State s, bool first) {
        for (int m=0;m+s.M<=k;++m) {
            int M=s.M+m, cap=min(E,M*M/4);
            for (int n=0;n+s.N<=cap;++n) {
                int numerator=int(first)+s.cm-s.pm+n-2*s.pn+s.ppn
                    +2*h*s.v-(h+1)*s.pv;
                if (numerator%h) continue;
                int v=numerator/h;
                if (v<-V || v>V) continue;
                U z=encode({M,s.N+n,m,s.cm,n,s.pn,v,s.v});
                if (seen.insert(z).second) queue.push_back(z);
            }
        }
    };
    for (int m1=0;m1<=k;++m1) transitions({m1,0,m1,0,0,0,0,0},true);
    for (size_t i=0;i<queue.size();++i) {
        State s=decode(queue[i]);
        assert(encode(s)==queue[i]);
        if (s.M==k && !s.cm && !s.pm && !s.pn && !s.ppn && !s.v && !s.pv)
            return {queue.size(),true};
        transitions(s,false);
    }
    return {queue.size(),false};
}
int main(int argc,char**argv) {
    int lo=1, hi=7, hlo=2;
    if(argc>1) lo=hi=stoi(argv[1]);
    if(argc>2) hlo=stoi(argv[2]);
    assert(lo>=1 && hi<=9 && hlo>=2);
    size_t sum=0; int cases=0;
    for(int k=lo;k<=hi;++k) for(int h=hlo;h<=1+k+k*k/4;++h) {
        Result r=check(k,h); sum+=r.states; ++cases;
        cout<<k<<' '<<h<<' '<<r.states<<' '<<r.accepted<<'\n';
        if(k<=7 || (k==8 && h>=3)) assert(!r.accepted);
    }
    cout<<"TOTAL "<<cases<<' '<<sum<<'\n';
}
