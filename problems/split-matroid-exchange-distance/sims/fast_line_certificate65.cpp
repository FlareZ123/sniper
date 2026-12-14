// A65: indexed first-failure certificate engine for simple rank-three line roots.
// Input: number of roots, then pattern, forced lines, known bases, and ordered
// literal template tests (each vector length followed by bit masks).
// Output: original P/B/E proof tree, with R header unless --single.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
using U=uint64_t; using V=std::vector<U>;
struct State {
    V lines,avail;
    std::vector<uint8_t> status; // 0 unknown, 1 basis, 2 dependent
    std::vector<uint16_t> unknown;
};
struct Engine {
    int n=0, nt=0, words=0;
    std::vector<int> id;
    V triples;
    std::vector<std::vector<int>> tests, uses;
    std::vector<V> incidence;
    long long nodes=0,leaves=0;
    int depth=0;
    std::ostream &out;
    Engine(std::ostream& f):out(f){}
    static int low(U x){return __builtin_ctzll(x);}
    static int pop(U x){return __builtin_popcountll(x);}
    int tid(U x) const {
        assert(pop(x)==3);int a=low(x);x&=x-1;int b=low(x);x&=x-1;int c=low(x);
        assert(c<n);return id[(a*n+b)*n+c];
    }
    void enumerate(U l, const auto& fn) const {
        for(U x=l;x;x&=x-1){int a=low(x);for(U y=x&(x-1);y;y&=y-1){int b=low(y);for(U z=y&(y-1);z;z&=z-1){int c=low(z);fn(id[(a*n+b)*n+c]);}}}
    }
    void init(const V& ls,const V& bs,const std::vector<V>& P,State& S){
        U all=0;for(U l:ls)all|=l;for(U b:bs)all|=b;for(auto& path:P)for(U t:path)all|=t;
        n=64-__builtin_clzll(all);id.assign(n*n*n,-1);
        for(int a=0;a<n;++a)for(int b=a+1;b<n;++b)for(int c=b+1;c<n;++c){id[(a*n+b)*n+c]=triples.size();triples.push_back((U(1)<<a)|(U(1)<<b)|(U(1)<<c));}
        nt=P.size();words=(nt+63)/64;tests.resize(nt);uses.resize(triples.size());incidence.assign(triples.size(),V(words));
        S.lines=ls;S.status.assign(triples.size(),0);S.unknown.assign(nt,0);S.avail.assign(words,~U(0));if(nt%64)S.avail.back()=(U(1)<<(nt%64))-1;
        for(U b:bs){int t=tid(b);assert(S.status[t]!=2);S.status[t]=1;}
        for(U l:ls)enumerate(l,[&](int t){assert(S.status[t]!=1);S.status[t]=2;});
        for(int j=0;j<nt;++j)for(U b:P[j]){int t=tid(b);assert(S.status[t]!=2);if(S.status[t]==1)continue;assert(std::find(tests[j].begin(),tests[j].end(),t)==tests[j].end());tests[j].push_back(t);uses[t].push_back(j);incidence[t][j/64]|=U(1)<<(j%64);++S.unknown[j];}
    }
    bool force(State& S,int t){
        assert(S.status[t]==0);U l=triples[t];
        for(size_t j=0;j<S.lines.size();){if(pop(l&S.lines[j])>=2){l|=S.lines[j];S.lines[j]=S.lines.back();S.lines.pop_back();j=0;}else ++j;}
        bool ok=true;enumerate(l,[&](int b){if(S.status[b]==1)ok=false;});if(!ok)return false;
        enumerate(l,[&](int b){if(S.status[b]!=2){S.status[b]=2;const auto& a=incidence[b];for(int w=0;w<words;++w)S.avail[w]&=~a[w];}});
        S.lines.push_back(l);return true;
    }
    void basis(State& S,int t){assert(S.status[t]==0);S.status[t]=1;for(int j:uses[t]){assert(S.unknown[j]);--S.unknown[j];}}
    int choose(const State& S) const {
        int best=-1,min=65536;
        for(int w=0;w<words;++w)for(U a=S.avail[w];a;a&=a-1){int j=64*w+low(a);if(S.unknown[j]<min){best=j;min=S.unknown[j];if(!min)return best;}}
        return best;
    }
    bool prove(State S,int d=0){
        ++nodes;depth=std::max(depth,d);if(nodes%100000==0)std::cerr<<nodes<<" nodes depth "<<d<<"\n";
        int j=choose(S);if(j<0){std::cerr<<"RESIDUAL at depth "<<d<<"\n";for(U l:S.lines)std::cerr<<l<<",";std::cerr<<"\n";return false;}
        out<<"P "<<j<<"\n";int branches=0;
        for(int t:tests[j]){if(S.status[t]==1)continue;assert(S.status[t]==0);State child=S;if(force(child,t)){++branches;out<<"B "<<triples[t]<<"\n";if(!prove(std::move(child),d+1))return false;}basis(S,t);}
        if(!branches)++leaves;out<<"E\n";return true;
    }
};
V read(std::istream& f){int n;f>>n;assert(f&&n>=0);V v(n);for(U& x:v)f>>x;assert(f);return v;}
int main(int argc,char** argv){
    assert(argc>=3);std::ifstream in(argv[1]);std::ofstream out(argv[2]);assert(in&&out);bool single=argc>3&&std::string(argv[3])=="--single";
    int roots;in>>roots;assert(!single||roots==1);long long nodes=0,leaves=0;int depth=0;
    for(int k=0;k<roots;++k){V pat=read(in),ls=read(in),bs=read(in);int m;in>>m;std::vector<V> P;for(int j=0;j<m;++j)P.push_back(read(in));assert(m>0);if(!single){out<<"R";for(U x:pat)out<<" "<<x;out<<"\n";}std::cerr<<"Root "<<k<<" templates "<<P.size()<<"\n";Engine E(out);State S;E.init(ls,bs,P,S);if(!E.prove(std::move(S)))return 1;nodes+=E.nodes;leaves+=E.leaves;depth=std::max(depth,E.depth);std::cerr<<"PASS cumulative nodes "<<nodes<<" leaves "<<leaves<<" depth "<<depth<<"\n";}
    std::string extra;assert(!(in>>extra));return 0;
}
