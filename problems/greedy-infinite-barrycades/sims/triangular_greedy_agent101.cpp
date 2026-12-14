// Exact singleton-tail certificates using triangular coordinates.
// Agent 101, 2026-12-14. No claim beyond successfully certified rows.
#include <algorithm>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <vector>
#include <chrono>
using U=uint32_t;
using I=uint64_t;
static I T(I t){return t*(t+1)/2;}
static U cell(I x){
    assert(x>0 && x<=T(10000000));
    U t=(U)std::sqrt(2.0*(double)x);
    while(T(t)<x)++t;
    while(t>0 && T(t-1)>=x)--t;
    return t;
}
struct Cover {
    std::vector<std::vector<U>> ex;
    std::vector<U> start; // offset c -> first triangular cell of exact tail
    I count=0;
    Cover(){ex.resize(2);start.resize(2);start[0]=1;}
    void grow(U m){if(ex.size()<=m)ex.resize((size_t)m+1);if(start.size()<=m)start.resize((size_t)m+1);}
    bool has(I x) const {
        U t=cell(x),c=(U)(T(t)-x);
        if(c<start.size()&&start[c]&&start[c]<=t)return true;
        if(t>=ex.size())return false;
        const auto &v=ex[t];
        return std::binary_search(v.begin(),v.end(),c);
    }
    void add(I x){
        U t=cell(x),c=(U)(T(t)-x);
        assert(t<ex.size()&&!has(x));
        auto &v=ex[t];
        v.insert(std::lower_bound(v.begin(),v.end(),c),c);
        ++count;
    }
    void tail(U c,U m){
        assert(c<m && m<start.size() && start[c]==0);
        // All prior exceptional points are in cells < m.
        // The entire new tail therefore avoids them and old diagonals.
        start[c]=m;
    }
};
struct Successor {
    std::vector<U> p;
    explicit Successor(U m):p((size_t)m+2){for(U a=0;a<=m+1;++a)p[a]=a;}
    U find(U a){
        U r=a;
        while(p[r]!=r)r=p[r];
        while(p[a]!=a){U b=p[a];p[a]=r;a=b;}
        return r;
    }
    void erase(U a){assert(find(a)==a);p[a]=find(a+1);}
};
int main(int argc,char**argv){
    U N=argc>1?(U)std::strtoul(argv[1],nullptr,10):1000;
    if(N<1||N>2000)return 2;
    Cover F;I mex=1;U old_m=1,old_c=0;
    std::cout<<"1 1 0 1\n"<<std::flush;
    auto begin=std::chrono::steady_clock::now();
    for(U i=2;i<=N;++i){
        while(F.has(mex))++mex;
        if(mex>10000000)return 2;
        U m=(U)mex,c=(i==3?2:m-1);
        assert(m>old_m&&c>old_c&&c<m);
        F.grow(m);
        Successor S(m);
        S.erase(m);I s=m;
        U remaining=m-1;
        while(remaining>1){
            F.add(s);
            U a=S.find(1);
            while(a<m && F.has(s+a))a=S.find(a+1);
            if(a==c||a>=m){
                std::cerr<<"UNEXPECTED i="<<i<<" m="<<m<<" remaining="<<remaining
                         <<" s="<<s<<" nextWithin="<<a<<"\n";
                return 1;
            }
            s+=a;S.erase(a);--remaining;
        }
        assert(S.find(1)==c&&s==T(m)-c&&!F.has(s));
        F.tail(c,m);
        old_m=m;old_c=c;
        std::cout<<i<<" "<<m<<" "<<c<<" "<<s<<"\n"<<std::flush;
        if(i%25==0){
            auto sec=std::chrono::duration<double>(std::chrono::steady_clock::now()-begin).count();
            std::cerr<<"row "<<i<<" m="<<m<<" exceptions="<<F.count<<" seconds="<<sec<<"\n";
        }
    }
}
