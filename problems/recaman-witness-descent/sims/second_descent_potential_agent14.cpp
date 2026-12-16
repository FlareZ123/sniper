// Exact finite-state potential for W <= (10/7)D. C++17, no external packages.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
constexpr int K=5;
struct Symbol { int d,w; bool good() const { return w==d+1; } };
vector<Symbol> sym;
int S,S3;
// State: four symbols at q-4,...,q-1, and two flags for q-2,q-1.
// Return -1 for a forbidden append, otherwise the new encoded state.
int append(int state,int ei) {
    int code=state/4, flags=state%4;
    auto d=sym[code%S]; code/=S;
    auto c=sym[code%S]; code/=S;
    auto b=sym[code%S]; code/=S;
    auto a=sym[code%S]; auto e=sym[ei];
    if(e.w>0 && c.d==0) return -1; // A
    if(e.w>=2 && c.d==1 && b.d==0) return -1; // B0
    if(e.w>=2 && c.d==1 && d.w>=2 && b.d==1 && c.good() && a.d==1) return -1; // C
    if(e.good() && c.d==1 && d.d<min(3*e.d,K)) return -1; // B1
    if(d.d==0 && c.d<K && e.w>c.d) return -1; // Z
    if(e.good() && e.d>=2 && c.d==2 && d.d<=2 && (d.d==0 || b.d==0)) return -1; // T1
    if(e.good() && e.d>=3 && c.d==2 && d.d<=2) return -1; // T2
    if(a.d==2 && b.d==2 && c.d==2 && d.d==2 && e.d>=2 && c.good() && d.good() && e.good()) return -1; // N
    if(e.good() && e.d==1 && c.d==1 && d.d==3) { // E
        int m=max(0,d.w-1);
        if(b.d<m) return -1;
        if(a.d<K && b.d<K && b.d+2*a.d<3*m-2) return -1;
    }
    if((flags&2) && e.good() && e.d>=2) return -1; // R, flag q-2
    int flag=(a.d==2 && b.d==2 && c.d==2 && d.d==1 && e.d==2 && c.good() && d.good() && e.good());
    int next=(state/4%S3)*S+ei;
    return 4*next+((flags&1)<<1)+flag;
}
int main(){
    for(int d=0;d<=K;d++)for(int w=0;w<=d+1;w++)sym.push_back({d,w});
    S=sym.size();S3=S*S*S;
    vector<int> states{0},idx(4*S3*S,-1);idx[0]=0;
    uint64_t edges=0;
    for(size_t u=0;u<states.size();u++)for(int ei=0;ei<S;ei++){
        int v=append(states[u],ei);if(v<0)continue;edges++;
        if(idx[v]<0){idx[v]=states.size();states.push_back(v);}
    }
    vector<int64_t>h(states.size(),0);
    bool converged=false;size_t sweeps=0;
    for(size_t k=0;k<states.size();k++){
        bool changed=false;sweeps++;
        for(size_t u=0;u<states.size();u++)for(int ei=0;ei<S;ei++){
            int v=append(states[u],ei);if(v<0)continue;
            int i=idx[v];auto e=sym[ei];int wt=7*e.w-10*e.d;
            if(h[i]<h[u]+wt){h[i]=h[u]+wt;changed=true;}
        }
        if(!changed){converged=true;break;}
    }
    if(!converged){cerr<<"not converged\n";return 1;}
    uint64_t checked=0;
    for(size_t u=0;u<states.size();u++)for(int ei=0;ei<S;ei++){
        int v=append(states[u],ei);if(v<0)continue;
        auto e=sym[ei];if(idx[v]<0 || h[idx[v]]<h[u]+7*e.w-10*e.d){cerr<<"bad inequality\n";return 2;}checked++;
    }
    if(checked!=edges){cerr<<"edge census mismatch\n";return 3;}
    cout<<states.size()<<" states, "<<edges<<" edges, "<<sweeps<<" sweeps, max potential "<<*max_element(h.begin(),h.end())<<"; all inequalities verified\n";
}
