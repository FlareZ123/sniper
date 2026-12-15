// Exact enumeration of the rank-one necessary heads of a rank-four failure.
// g++ -O3 -std=c++17 bayonet_dfs121.cpp -o bayonet121 && ./bayonet121 22
#include <array>
#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <stdexcept>
#include <vector>
using U=uint64_t;
using P=std::pair<int,int>;
constexpr int MAX=64;
struct State {
    std::array<U,MAX> e{};
    std::array<P,MAX> p{};
    U reachable=1;
    int size=0;
    bool symmetric=true;
};
// A positive-length path from 0 back to 0 is equivalent to ambiguity.
// Ignore positive self-loops: they cannot change reachability.
bool add(State& s,int i,int j){
    U work=0;
    for(int k=0;k<s.size;k++){
        auto [u,v]=s.p[k]; int a=std::abs(i-u),b=std::abs(j-v);
        if(a==b) continue;
        U bit=U(1)<<b;
        if((s.e[a]&bit)==0){s.e[a]|=bit;if((s.reachable>>a)&1)work|=U(1)<<a;}
    }
    while(work){
        int a=__builtin_ctzll(work);work&=work-1;
        U adj=s.e[a];if(adj&1)return false;
        U more=adj&~s.reachable;s.reachable|=more;work|=more;
    }
    if(s.size>=MAX)throw std::runtime_error("too many words");
    s.p[s.size++]={i,j};s.symmetric&=(i==j);return true;
}
struct Stats { uint64_t full=0, hole=0, calls=0; std::array<int,3> best{}; };
std::array<Stats,MAX> stats;
std::array<int,3> best{};
int LIMIT;
void witness(const State&s,int n,int typ){
    std::cerr<<"UNEXPECTED WITNESS N="<<n<<" type="<<typ<<" pairs:";
    for(int k=0;k<s.size;k++)std::cerr<<" "<<s.p[k].first<<","<<s.p[k].second;
    std::cerr<<"\n";std::exit(2);
}
void clique(const State&s,int n,int typ,U cand,int used,int& hi){
    hi=std::max(hi,used);if(used>=(typ==2?7:6))witness(s,n,typ);
    while(used+__builtin_popcountll(cand)>hi){
        int i=__builtin_ctzll(cand);cand&=cand-1;
        State t=s;if(add(t,i,n-i))clique(t,n,typ,cand,used+1,hi);
    }
}
void check(const State&s,int depth,int n,int typ){
    int target=typ==2?7:6;if(n+1<target)return;
    ++stats[depth].calls;
    U cand=0;
    for(int i=0;i<=n;i++){State t=s;if(add(t,i,n-i))cand|=U(1)<<i;}
    if(__builtin_popcountll(cand)>best[typ])clique(s,n,typ,cand,0,best[typ]);
    stats[depth].best[typ]=std::max(stats[depth].best[typ],best[typ]);
}
// All diagonals below n have exactly one pair except possibly one hole.
// Reversal swaps the coordinates of EVERY pair, so select i<=j at the
// first non-symmetric pair, and never quotient any later pair independently.
void dfs(const State&s,int n,bool hole){
    if(hole){
        ++stats[n].hole;
        check(s,n,n+1,0); // skip n, top n+1
        check(s,n,n+2,2); // skip n,n+1, top n+2
        for(int i=0;i<=n+1;i++){
            if(s.symmetric && i>n+1-i)break;
            State t=s;if(add(t,i,n+1-i))check(t,n,n+2,1); // skip n, fill n+1
        }
    }else ++stats[n].full;
    if(n==LIMIT)return;
    if(!hole)dfs(s,n+1,true);
    for(int i=0;i<=n;i++){
        if(s.symmetric && i>n-i)break;
        State t=s;if(add(t,i,n-i))dfs(t,n+1,hole);
    }
}
int main(int argc,char**argv){
    LIMIT=argc>1?std::atoi(argv[1]):18;
    if(LIMIT<4||LIMIT>MAX-3)return 1;
    dfs(State{},0,false);
    uint64_t calls=0;
    for(int n=0;n<=LIMIT;n++){
        calls+=stats[n].calls;
        std::cout<<"n="<<n<<" full="<<stats[n].full<<" hole="<<stats[n].hole
                 <<" terminal_checks="<<stats[n].calls<<" cumulative="<<calls<<"\n";
    }
    std::cout<<"PASS heads through n="<<LIMIT<<" maxima="<<best[0]<<","<<best[1]<<","<<best[2]<<"\n";
    // These are actual maxima among terminal calls (tiny rows with fewer
    // positions than the requested overload are skipped).
    if(best!=std::array<int,3>{3,3,4})return 3;
}
