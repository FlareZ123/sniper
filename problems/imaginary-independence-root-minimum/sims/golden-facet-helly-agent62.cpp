#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <string>
#include <vector>
using namespace std;
using U=uint64_t;
using Q=__uint128_t;
constexpr int M=7,L=1<<M;
vector<int> F;
vector<U> adj;
long long total=0;
set<vector<int>> profiles;
Q down[L];
bool bad(int inter,U candidates) {
    if(!inter) return true;
    while(candidates) {
        int i=__builtin_ctzll(candidates);
        candidates &= candidates-1;
        int n=inter&F[i];
        if(n==inter) continue;
        if(bad(n,candidates&adj[i])) return true;
    }
    return false;
}
void rec(int start,Q face) {
    ++total;
    vector<int> fv(M);
    for(int s=1;s<L;++s) if((face>>s)&1) ++fv[__builtin_popcount(s)-1];
    profiles.insert(fv);
    for(int s=start;s<L;++s) {
        bool ok=true; U a=0;
        for(int i=0;i<int(F.size());++i) {
            int t=F[i];
            if((s&t)==s || (s&t)==t) {ok=false;break;}
            if(s&t) a |= U(1)<<i;
        }
        if(!ok||bad(s,a)) continue;
        int i=F.size();
        assert(i<64);
        for(int j=0;j<i;++j) if((a>>j)&1) adj[j] |= U(1)<<i;
        F.push_back(s); adj.push_back(a);
        rec(s+1,face|down[s]);
        adj.pop_back(); F.pop_back();
        for(int j=0;j<i;++j) adj[j] &= ~(U(1)<<i);
    }
}
int main(int argc,char** argv) {
    for(int s=1;s<L;++s) for(int t=s;t;t=(t-1)&s) down[s]|=Q(1)<<t;
    rec(1,0);
    assert(total==60793728 && profiles.size()==781);
    set<vector<int>> filtered;
    for(const auto& f:profiles) {
        int chi=0; for(int j=0;j<M;++j) chi+=(j%2?-1:1)*f[j];
        if(chi!=1 && (chi-1)%5==0) filtered.insert(f);
    }
    const set<vector<int>> expected={
        {6,0,0,0,0,0,0},{7,1,0,0,0,0,0},{7,11,0,0,0,0,0}};
    assert(filtered==expected);
    cout<<"Helly antichains "<<total<<", face-count vectors "<<profiles.size()<<'\n';
    for(const auto& f:filtered) {
        for(int a:f) cout<<a<<' ';
        cout<<'\n';
    }
    if(argc>1 && string(argv[1])=="--profiles") for(const auto& f:profiles) {
        cout<<"P"; for(int a:f) cout<<" "<<a; cout<<"\n";
    }
    cout<<"PASS\n";
}
