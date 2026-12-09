// Exact relative-cover classification on S(3,4,10), for the 144-block exclusion.
// g++ -O3 -std=c++17 b12-tight-pair-agent30.cpp -o check && ./check
#include <bitset>
#include <cassert>
#include <iostream>
#include <string>
#include <vector>
using namespace std;
using Mask=bitset<252>;
struct Block { int mask; vector<int> targets; bool special; };
vector<Block> blocks;
vector<vector<int>> inc;
vector<Mask> conflict;
vector<int> chosen;
vector<vector<int>> exact;
unsigned long long nodes=0;
void dfs(Mask uncovered,Mask allowed) {
    ++nodes;
    if(uncovered.none()) { exact.push_back(chosen); return; }
    vector<int> choices;
    int best=253;
    for(int t=0;t<(int)inc.size();++t) if(uncovered[t]) {
        vector<int> v;
        for(int j:inc[t]) if(allowed[j]) v.push_back(j);
        if(v.empty()) return;
        if((int)v.size()<best) { best=v.size(); choices=v; if(best==1) break; }
    }
    for(int j:choices) {
        Mask u=uncovered;
        for(int t:blocks[j].targets) u.reset(t);
        chosen.push_back(j);
        dfs(u,allowed & ~conflict[j]);
        chosen.pop_back();
    }
}
int main() {
    // Classical cyclic SQS(10), written on digits 0 through 9.
    const vector<string> st={"1245","2356","3467","4578","5689","6790","1780","1289","2390","1340",
        "1237","2348","3459","4560","1567","2678","3789","4890","1590","1260",
        "1358","2469","3570","1468","2579","3680","1479","2580","1369","2470"};
    vector<bool> A(1024);
    for(const auto& s:st) { int m=0; for(char c:s) m|=1<<(c-'0'); assert(__builtin_popcount(m)==4 && !A[m]); A[m]=true; }
    for(int t=0;t<1024;++t) if(__builtin_popcount(t)==3) {
        int n=0; for(int a=0;a<1024;++a) if(A[a]&&(a&t)==t) ++n; assert(n==1);
    }
    vector<int> T;
    for(int m=0;m<1024;++m) if(__builtin_popcount(m)==4&&!A[m]) T.push_back(m);
    assert(T.size()==180); inc.resize(T.size());
    for(int m=0;m<1024;++m) if(__builtin_popcount(m)==5) {
        Block b{m,{},false};
        for(int t=0;t<(int)T.size();++t) if((T[t]&m)==T[t]) { b.targets.push_back(t); inc[t].push_back(blocks.size()); }
        assert(b.targets.size()==4||b.targets.size()==5);
        b.special=(b.targets.size()==4); blocks.push_back(b);
    }
    assert(blocks.size()==252); conflict.resize(blocks.size());
    for(int j=0;j<(int)blocks.size();++j) for(int t:blocks[j].targets) for(int i:inc[t]) conflict[j].set(i);
    Mask u,a; for(int t=0;t<(int)T.size();++t) u.set(t); a.set(); dfs(u,a);
    int hist[46]={}; vector<vector<int>> possible;
    for(auto& f:exact) { ++hist[f.size()]; if(f.size()>=40&&f.size()<=44) possible.push_back(f); }
    cout<<"nodes "<<nodes<<"; exact covers "<<exact.size()<<"\n";
    for(int s=36;s<=45;++s) cout<<s<<": "<<hist[s]<<"\n";
    int tested=0,compatible=0;
    for(size_t i=0;i<possible.size();++i) for(size_t j=i;j<possible.size();++j) {
        ++tested; bool bad=false;
        for(int p:possible[i]) for(int q:possible[j]) {
            if((blocks[p].mask^blocks[q].mask)==1023 || (p==q&&blocks[p].special)) bad=true;
        }
        if(!bad) ++compatible;
    }
    cout<<"pairs "<<tested<<"; compatible "<<compatible<<"\n";
    // These counts are convenient regression checks, not additional prunes.
    assert(exact.size()==14 && hist[36]==2 && hist[42]==12 && tested==78 && compatible==0);
}
