// Exact horizon-prefix transfer for the Stirling lucky polynomial.
// C++17, GNU/Clang uint128, OpenMP optional. n <= 28 (57!! exceeds 128 bits).
#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>
using U=__uint128_t;
using Mask=uint32_t;
using std::vector;
using std::uint64_t;
static unsigned pc(Mask x){return __builtin_popcount(x);}
static unsigned high(Mask x){return 32-__builtin_clz(x);}
static unsigned low(Mask x){return 1+__builtin_ctz(x);}
static Mask trim(Mask x, unsigned s){while(pc(x)>s)x^=Mask(1)<<(high(x)-1);return x;}
static std::string dec(U x){if(!x)return "0";std::string s;while(x){s.push_back('0'+x%10);x/=10;}std::reverse(s.begin(),s.end());return s;}
static uint64_t choose[33][33];
static uint64_t ballot(unsigned L,unsigned r){if(r>L/2)return 0;return choose[L][r]-(r?choose[L][r-1]:0);}
// Numeric mask order, enumerating valid ballot prefixes with r highs in L places.
static void masks_rec(unsigned L,unsigned r,Mask top,vector<Mask>& a){
    if(!r){a.push_back(top);return;}
    for(unsigned p=2*r;p<=L;++p)masks_rec(p-1,r-1,top|(Mask(1)<<(p-1)),a);
}
struct Ranker{
    unsigned split, hi, maxr; Mask lowmask; vector<uint32_t> lo,up;
    Ranker(unsigned N):split(N/2),hi(N-split),maxr(N/2+1),lowmask((Mask(1)<<split)-1),lo(Mask(1)<<split),up((maxr+1)*(Mask(1)<<hi)){
        for(Mask x=1;x<lo.size();++x){unsigned p=high(x),j=pc(x);lo[x]=lo[x^(Mask(1)<<(p-1))]+ballot(p-1,j);}
        unsigned width=Mask(1)<<hi;
        for(unsigned b=0;b<=maxr;++b)for(Mask x=1;x<width;++x){unsigned p=high(x),j=b+pc(x);up[b*width+x]=up[b*width+(x^(Mask(1)<<(p-1)))]+ballot(split+p-1,j);}
    }
    uint32_t operator()(Mask x)const{Mask a=x&lowmask;return lo[a]+up[(pc(a)<<hi)+(x>>split)];}
};
struct Layer{
    unsigned r; bool wide; vector<uint64_t> small;vector<U> big;
    Layer(unsigned rr,uint64_t count,bool w):r(rr),wide(w){if(w)big.resize(count*(r+1));else small.resize(count*(r+1));}
};
// Compute every continuation polynomial at m from layer m+1.
template<class Cur,class Next> static void transfer(unsigned m,unsigned N,const Ranker& rank,const vector<Mask>& a,vector<Cur>& cur,const vector<Next>& next){
    const unsigned r=std::min(m,N-m),s=std::min(m+1,N-m-1),d=N-m;
    const unsigned stride=d+1;
    #pragma omp parallel for schedule(static)
    for(uint64_t i=0;i<a.size();++i){
        Mask x=a[i];unsigned h=x?low(x):2*m+1, last=x?high(x):0;
        Cur* dest=cur.data()+i*stride;
        auto add=[&](Mask y,unsigned ell,unsigned mult){
            uint64_t j=rank(y); const Next* src=next.data()+j*d;
            if(mult==1)for(unsigned k=0;k<d;++k)dest[k+ell]+=Cur(src[k]);
            else for(unsigned k=0;k<d;++k)dest[k+ell]+=Cur(src[k])*mult;
        };
        // Insert 01 before the first high: all known old highs shift by 2.
        for(unsigned g=0;g<h;++g)add(trim((x<<2)|(Mask(1)<<(g+1)),s),1,1);
        if(x){
            Mask rem=x&(x-1); // delete first old high
            // Gaps from h up to, but not including, last retained high.
            for(unsigned g=h;g<last;++g){
                Mask b=(Mask(1)<<g)-1;
                Mask y=(rem&b)|((rem&~b)<<2)|(Mask(3)<<g);
                add(trim(y,s),0,1);
            }
            // All remaining gaps either comprise the unique end gap of a full
            // word, or cannot affect the retained s highs of a truncated word.
            if(s<=r-1)add(trim(rem,s),0,2*m-last+1);
            else {assert(last==2*m);add(trim(rem|(Mask(3)<<last),s),0,1);}
        }
    }
}
static vector<U> solve(unsigned N,bool verify_rank=false){
    Ranker rank(N);vector<U> upper(N+1,1);for(unsigned m=N;m-->0;)upper[m]=upper[m+1]*(2*m+1);
    Layer next(0,1,false);next.small[0]=1;
    uint64_t total=1;
    for(unsigned m=N;m-->0;){
        auto start=std::chrono::steady_clock::now();unsigned r=std::min(m,N-m),L=m+r;uint64_t count=ballot(L,r);
        vector<Mask> a;a.reserve(count);masks_rec(L,r,0,a);assert(a.size()==count);total+=count;
        if(verify_rank)for(uint64_t i=0;i<count;++i)assert(rank(a[i])==i);
        Layer cur(N-m,count,upper[m]>U(UINT64_MAX));
        if(cur.wide){if(next.wide)transfer(m,N,rank,a,cur.big,next.big);else transfer(m,N,rank,a,cur.big,next.small);}
        else{assert(!next.wide);transfer(m,N,rank,a,cur.small,next.small);}
        // Check the coefficient sum for every state, not just the output.
        #pragma omp parallel for schedule(static)
        for(uint64_t i=0;i<count;++i){U sum=0;for(unsigned k=0;k<=N-m;++k)sum+=cur.wide?cur.big[i*(N-m+1)+k]:cur.small[i*(N-m+1)+k];assert(sum==upper[m]);}
        next=std::move(cur);
        if(N>=20)std::cerr<<"n="<<N<<" m="<<m<<" states="<<count<<" width="<<(next.wide?128:64)<<" seconds="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count()<<"\n";
    }
    vector<U> out(N+1);for(unsigned k=0;k<=N;++k)out[k]=next.wide?next.big[k]:next.small[k];
    std::cerr<<"n="<<N<<" total states="<<total<<"\n";
    return out;
}
int main(int argc,char**argv){
    for(unsigned i=0;i<=32;++i){choose[i][0]=choose[i][i]=1;for(unsigned j=1;j<i;++j)choose[i][j]=choose[i-1][j-1]+choose[i-1][j];}
    unsigned first=argc>1?std::stoul(argv[1]):1,last=argc>2?std::stoul(argv[2]):first;
    if(first>last||last>28)throw std::runtime_error("require 0 <= first <= last <= 28");
    for(unsigned n=first;n<=last;++n){auto a=solve(n,true);bool decreasing=false,unimodal=true;for(unsigned k=1;k<=n;++k){if(a[k]<a[k-1])decreasing=true;if(decreasing&&a[k]>a[k-1])unimodal=false;}
        std::cout<<n<<":";for(U x:a)std::cout<<" "<<dec(x);std::cout<<"\n"<<std::flush;
        std::cerr<<"n="<<n<<" unimodal="<<unimodal<<"\n";
        if(!unimodal)return 2;
    }
}
