#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <string>
#include <vector>
using U=uint64_t;
using I=int32_t;
static U mix(U x) { x += 0x9e3779b97f4a7c15ULL; x=(x^(x>>30))*0xbf58476d1ce4e5b9ULL; x=(x^(x>>27))*0x94d049bb133111ebULL; return x^(x>>31); }
struct Map {
    std::vector<U> keys; std::vector<I> vals; size_t mask;
    explicit Map(size_t m) {size_t cap=1;while(cap < m+m/2+1)cap*=2;mask=cap-1;keys.assign(cap,0);vals.resize(cap);}
    size_t locate(U key) const {size_t i=mix(key)&mask;while(keys[i]&&keys[i]!=key)i=(i+1)&mask;return i;}
    I get(U key) const {size_t i=locate(key);return keys[i]?vals[i]:-1;}
    void put(U key,I v) {size_t i=locate(key);keys[i]=key;vals[i]=v;}
};
// Enumerate every allowed child, in a reproducibly pseudorandom order.
// A weak-final extension allows any nonempty subset of unused coordinates.
template<class F> bool candidates(U a,U full,U seed,bool weak,F fn) {
    U avail=full^a, bits=avail;
    while(bits) {
        seed=mix(seed); unsigned r=seed%__builtin_popcountll(bits); U t=bits;
        for(unsigned j=0;j<r;++j)t&=t-1;
        U bit=t&-t;bits^=bit;
        if(fn(a|bit))return true;
    }
    if(weak)for(U s=avail;s;s=(s-1)&avail)if((s&(s-1)) && fn(a|s))return true;
    return false;
}
struct Stats {uint64_t bfs=0,visits=0,maxqueue=0;};
bool next_level(const std::vector<U>& parents,std::vector<U>& child,int n,U seed,bool weak,Stats& st){
    const size_t M=parents.size()*2;
    if(M>size_t(std::numeric_limits<I>::max()))throw std::runtime_error("too many slots");
    U full=(U(1)<<n)-1;
    Map match(M);child.assign(M,0);
    std::vector<I> seen(M,0),prev(M,-1),queue;
    I stamp=0;
    for(I root=0;root<I(M);++root) {
        U a=parents[root/2];U random=mix(seed^a^mix(U(root)));
        bool free=candidates(a,full,random,weak,[&](U x){if(match.get(x)>=0)return false;match.put(x,root);child[root]=x;return true;});
        if(free)continue;
        ++st.bfs; ++stamp;queue.clear();queue.push_back(root);seen[root]=stamp;prev[root]=-1;
        bool found=false;U end=0;I last=-1;
        for(size_t h=0;h<queue.size()&&!found;++h){I u=queue[h];++st.visits;U p=parents[u/2];
            candidates(p,full,mix(seed^p^mix(U(u))),weak,[&](U x){I v=match.get(x);if(v<0){end=x;last=u;found=true;return true;}if(seen[v]!=stamp){seen[v]=stamp;prev[v]=u;queue.push_back(v);}return false;});
        }
        st.maxqueue=std::max(st.maxqueue,U(queue.size()));
        if(!found){std::cerr<<"  Hall obstruction in this parent family: root="<<root<<" reachable slots="<<queue.size()<<"\n";return false;}
        while(last>=0){U old=child[last];child[last]=end;match.put(end,last);end=old;last=prev[last];}
        if(end)throw std::runtime_error("augment root already matched");
    }
    return true;
}
int main(int argc,char** argv){
    if(argc<5){std::cerr<<"usage: construct n d seed oriented|weak-final [certificate.bin]\n";return 2;}
    int n=std::stoi(argv[1]),d=std::stoi(argv[2]);U seed=std::stoull(argv[3]);std::string mode=argv[4];bool weak=mode=="weak-final";
    if(n<1||n>63||d<0||d>30||d>n||(mode!="weak-final"&&mode!="oriented"))return 2;
    std::vector<U> parents{0},children;U full=(U(1)<<n)-1,digest=mix(U(n)^U(d)^seed^(weak?1:0));
    std::ofstream out;if(argc>=6){out.open(argv[5],std::ios::binary);if(!out)return 2;out.write(reinterpret_cast<const char*>(parents.data()),sizeof(U));}
    for(int k=0;k<d;++k){Stats s;auto start=std::chrono::steady_clock::now();bool lastweak=weak&&k==d-1;
        if(!next_level(parents,children,n,mix(seed^U(k)),lastweak,s)){std::cerr<<"FAIL n="<<n<<" d="<<d<<" seed="<<seed<<" rank="<<k+1<<" mode="<<mode<<"\n";return 1;}
        // Independent local verification: sort the assigned masks, check rank and parent inclusion.
        for(size_t i=0;i<children.size();++i){U c=children[i],p=parents[i/2];int pc=__builtin_popcountll(c);if((c&~full)||(p&c)!=p||p==c||(!lastweak&&pc!=k+1)||(lastweak&&pc<d))throw std::runtime_error("invalid child");digest=mix(digest^c);}
        std::vector<U> sorted=children;std::sort(sorted.begin(),sorted.end());if(std::adjacent_find(sorted.begin(),sorted.end())!=sorted.end())throw std::runtime_error("duplicate child");
        if(out)out.write(reinterpret_cast<const char*>(children.data()),children.size()*sizeof(U));
        double elapsed=std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count();
        std::cerr<<"rank="<<k+1<<" vertices="<<children.size()<<" bfs="<<s.bfs<<" visited="<<s.visits<<" maxq="<<s.maxqueue<<" sec="<<elapsed<<"\n";
        parents.swap(children);
    }
    std::cout<<"PASS n="<<n<<" d="<<d<<" seed="<<seed<<" mode="<<mode<<" digest="<<std::hex<<digest<<std::dec<<"\n";
}
