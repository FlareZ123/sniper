#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <iostream>
#include <map>
#include <set>
#include <tuple>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using U=uint64_t;
using V=std::vector<U>;
int pop(U x){return __builtin_popcountll(x);}
U low(U x){return x&-x;}
uint64_t mix(uint64_t x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}
struct State {
    std::array<U,11> rows{};
    int budget=0;
    bool operator==(const State &o)const{return rows==o.rows&&budget==o.budget;}
};
struct StateHash {size_t operator()(const State &s)const{uint64_t h=mix(s.budget);for(U x:s.rows)h=mix(h^x);return h;}};
struct Solver {
    int r,n,flag,t; State start; std::array<U,2> tar{};V forced;std::unordered_set<U> known;
    std::set<V> seen;
    uint64_t nodes=0,states=0;int maxdepth=0,maxunknown=0;
    bool verbose=false;
    Solver(int r_,int f,int t_):r(r_),flag(f),t(t_){
        int a=r-(flag!=0),b=r-1;n=2+a+b-t;
        assert(n<=11 && n*r<=64);
        U u=1,v=1ULL<<r;
        for(int j=0;j<n;++j){start.rows[j]=((1ULL<<r)-1)<<(r*j);known.insert(start.rows[j]);}
        auto add=[&](int i,int j,U y,U bad){tar[i]|=y;forced.push_back((start.rows[j]^y)|bad);};
        for(int j=2;j<2+a;++j)add(0,j,1ULL<<(r*j),u);
        for(int j=2;j<2+t;++j)add(1,j,1ULL<<(r*j+1),v);
        for(int j=2+a;j<n;++j)add(1,j,1ULL<<(r*j),v);
        if(flag)add(0,1,flag==2?v:v<<1,u);
        add(1,0,u,v);
        assert(pop(tar[0])==r&&pop(tar[1])==r&&!(tar[0]&tar[1]));
        known.insert(tar[0]);known.insert(tar[1]);
        std::sort(forced.begin(),forced.end());
        assert((int)forced.size()==2*r);
        for(int i=0;i<2*r;++i){assert(!known.count(forced[i])&&pop(forced[i])==r);for(int j=0;j<i;++j)assert(pop(forced[i]&forced[j])<=r-2);}
    }
    struct Move {int cost,neg_gain,i,j;U x,y,s,d;int cs,cd;
        bool operator<(const Move&o)const{return std::tie(cost,neg_gain,i,j,x,y)<std::tie(o.cost,o.neg_gain,o.i,o.j,o.x,o.y);}
    };
    bool attempt(const V& F,V &path){
        std::unordered_map<U,int> classes;
        std::unordered_set<State,StateHash> failed;
        auto cls=[&](U x){auto it=classes.find(x);if(it!=classes.end())return it->second;int c=1;
            if(std::binary_search(F.begin(),F.end(),x))c=-1;
            else if(known.count(x))c=0;
            else for(U f:F)if(pop(x&f)==r-1){c=0;break;}
            classes.emplace(x,c);return c;};
        auto dfs=[&](auto&& self,State s)->bool{
            ++states;
            if(s.rows[0]==tar[0]&&s.rows[1]==tar[1])return true;
            if(failed.count(s))return false;
            std::vector<Move> moves;
            for(int i=0;i<2;++i){U missing=tar[i]&~s.rows[i],wrong=s.rows[i]&~tar[i];
                for(U y;missing;missing^=y){y=low(missing);int j=0;while(!(s.rows[j]&y))++j;assert(j<n&&j!=i);
                    for(U x,ww=wrong;ww;ww^=x){x=low(ww);U a=s.rows[i]^x^y,b=s.rows[j]^x^y;int ca=cls(a),cb=cls(b);
                        if(ca<0||cb<0||ca+cb>s.budget)continue;
                        int gain=1+(j<2&&bool(tar[j]&x));
                        moves.push_back({ca+cb,-gain,i,j,x,y,a,b,ca,cb});
                    }
                }
            }
            std::sort(moves.begin(),moves.end());
            for(auto &m:moves){State z=s;z.rows[m.i]=m.s;z.rows[m.j]=m.d;z.budget-=m.cost;
                size_t old=path.size();if(m.cs)path.push_back(m.s);if(m.cd)path.push_back(m.d);
                if(self(self,z))return true;
                path.resize(old);
            }
            failed.insert(s);return false;
        };
        // Heuristic low-unknown route first; 4r is the unconditional bound on
        // unknown occurrences in at most 2r progress moves, so completeness
        // does not depend on the heuristic budgets.
        for(int b:{0,1,2,3,4,4*r}){State s=start;s.budget=b;path.clear();if(dfs(dfs,s)){std::sort(path.begin(),path.end());path.erase(std::unique(path.begin(),path.end()),path.end());return true;}}
        return false;
    }
    bool visit(const V& F,int depth){
        if(!seen.insert(F).second)return true;
        ++nodes;maxdepth=std::max(maxdepth,depth);
        V path;
        if(!attempt(F,path)){
            std::cerr<<"OBSTRUCTION r="<<r<<" flag="<<flag<<" overlap="<<t<<" forced=";for(U f:F)std::cerr<<f<<",";std::cerr<<"\n";return false;
        }
        maxunknown=std::max(maxunknown,(int)path.size());
        for(U x:path){assert(!std::binary_search(F.begin(),F.end(),x));for(U f:F)assert(pop(x&f)<=r-2);
            V G=F;G.insert(std::lower_bound(G.begin(),G.end(),x),x);if(!visit(G,depth+1))return false;
        }
        return true;
    }
    bool run(){bool ok=visit(forced,0);std::cout<<r<<" "<<flag<<" "<<t<<" "<<(ok?"PASS":"FAIL")<<" nodes="<<nodes<<" depth="<<maxdepth<<" states="<<states<<" max_unknown="<<maxunknown<<std::endl;return ok;}
};
int main(int argc,char**argv){
    int r=argc>1?std::atoi(argv[1]):4;assert(r==4||r==5);
    int f0=argc>2?std::atoi(argv[2]):0,f1=argc>3?std::atoi(argv[3]):2;
    int t0=argc>4?std::atoi(argv[4]):0,t1=argc>5?std::atoi(argv[5]):r-1;
    assert(0<=f0&&f0<=f1&&f1<=2&&0<=t0&&t0<=t1&&t1<r);
    for(int f=f0;f<=f1;++f)for(int t=t0;t<=t1;++t)if(!Solver(r,f,t).run())return 1;
}
