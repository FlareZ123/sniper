#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>
#include <vector>
using U=uint32_t;
struct Graph {
    int n; std::vector<U> adj; U all;
    explicit Graph(const std::string& s) {
        n=(unsigned char)s.at(0)-63;
        assert(n>=4 && n<=28 && n%2==0);
        adj.resize(n); all=(U(1)<<n)-1;
        int p=0;
        for(int j=1;j<n;++j) for(int i=0;i<j;++i,++p) {
            unsigned char c=s.at(1+p/6); assert(c>=63&&c<=126);
            if((c-63)&(1<<(5-p%6))) {adj[i]|=U(1)<<j;adj[j]|=U(1)<<i;}
        }
        for(U a:adj) assert(std::popcount(a)==3);
        U reach=1;while(true){U r=reach;for(U x=reach;x;x&=x-1)r|=adj[std::countr_zero(x)];if(r==reach)break;reach=r;} assert(reach==all);
    }
    bool feasible(U s) const {for(int i=0;i<n;++i)if(std::popcount(s&adj[i])>1+int((s>>i)&1))return false;return true;}
    // Any feasible superset of s contains every vertex with >=2 selected neighbors.
    // A vertex with 3 selected neighbors makes all extensions impossible.
    // If the closure hits a forbidden vertex, no admissible extension exists.
    bool close(U& s,U forbidden,U pending) const {
        U check=0;
        for(U x=pending;x;x&=x-1)check|=adj[std::countr_zero(x)];
        while(check){int i=std::countr_zero(check);U b=U(1)<<i;check^=b;
            int d=std::popcount(s&adj[i]);if(d==3)return false;
            if(d==2 && !(s&b)){if(forbidden&b)return false;s|=b;check|=adj[i];}
        }
        return true;
    }
    bool large(U s,U forbidden,int k,U& witness) const {
        if(std::popcount(s)>=k){witness=s;assert(feasible(s));return true;}
        if(std::popcount(all&~forbidden)<k)return false;
        U free=all&~(s|forbidden);
        if(!free)return false;
        int i=std::countr_zero(free);U b=U(1)<<i,t=s|b;
        if(close(t,forbidden,b)&&large(t,forbidden,k,witness))return true;
        return large(s,forbidden|b,k,witness);
    }
    bool code(U covered,U s,U& witness) const {
        if(covered==all){witness=s;return true;}
        int v=std::countr_zero(all&~covered);
        U c=adj[v]|(U(1)<<v);
        for(U x=c;x;x&=x-1){int i=std::countr_zero(x);U nb=adj[i]|(U(1)<<i);if(!(nb&covered)&&code(covered|nb,s|(U(1)<<i),witness))return true;}
        return false;
    }
    bool diamond()const{for(int i=0;i<n;++i)for(U x=adj[i];x;x&=x-1){int j=std::countr_zero(x);if(j<i)continue;U c=adj[i]&adj[j];if(std::popcount(c)==2){int a=std::countr_zero(c),b=std::countr_zero(c&(c-1));if(!(adj[a]&(U(1)<<b)))return true;}}return false;}
    bool triangle_free()const{for(int i=0;i<n;++i)for(U x=adj[i];x;x&=x-1)if(adj[i]&adj[std::countr_zero(x)])return false;return true;}
};
int main(int argc,char**argv){
    const bool test=argc>1&&std::string(argv[1])=="--selftest";
    bool check23=argc>1&&std::string(argv[1])=="--two-thirds";
    uint64_t count=0,eq=0,nocode=0,df=0,two_bad=0;
    std::string s;int order=0;
    while(std::getline(std::cin,s)){
        if(s.empty()||s[0]=='>')continue;
        Graph g(s);if(order==0)order=g.n;assert(order==g.n);
        if(test&&g.n<=20){for(int k=1;k<=g.n;++k){U w=0;bool got=g.large(0,0,k,w);bool exp=false;for(U t=0;t<=g.all;++t)if(std::popcount(t)>=k&&g.feasible(t)){exp=true;break;}assert(got==exp);}}
        ++count; U w=0;
        if(g.n%4==0&&!g.large(0,0,g.n/4+1,w)){
            assert(g.large(0,0,g.n/4,w));
            ++eq;bool c=g.code(0,0,w),d=g.diamond();nocode+=!c;df+=!d;
            std::cout<<"EQUALITY "<<g.n<<" "<<s<<" code="<<c<<" diamond="<<d<<" witness="<<w<<"\n";
        }
        if(check23&&g.triangle_free()&&!g.large(0,0,(g.n+2)/3,w)){
            ++two_bad;std::cout<<"TWO_THIRDS_COUNTEREXAMPLE "<<s<<"\n";
        }
    }
    std::cout<<"SUMMARY n="<<order<<" count="<<count<<" equality="<<eq<<" nocode="<<nocode<<" diamond_free="<<df<<" two_bad="<<two_bad<<"\n";
}
