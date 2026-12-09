#define main classifier_main
#include "classify.cpp"
#undef main
#include <immintrin.h>
#include <omp.h>
using Map=array<uint8_t,64>;
struct alignas(64) Bits {uint64_t a[256];};
static uint64_t xperm(uint64_t a,int x){
    if(x&1)a=((a&0x5555555555555555ULL)<<1)|((a>>1)&0x5555555555555555ULL);
    if(x&2)a=((a&0x3333333333333333ULL)<<2)|((a>>2)&0x3333333333333333ULL);
    if(x&4)a=((a&0x0f0f0f0f0f0f0f0fULL)<<4)|((a>>4)&0x0f0f0f0f0f0f0f0fULL);
    if(x&8)a=((a&0x00ff00ff00ff00ffULL)<<8)|((a>>8)&0x00ff00ff00ff00ffULL);
    if(x&16)a=((a&0x0000ffff0000ffffULL)<<16)|((a>>16)&0x0000ffff0000ffffULL);
    if(x&32)a=(a<<32)|(a>>32);return a;
}
static vector<Map> automorphisms(const Rep& src,int N,uint64_t* affine_count=nullptr){
    const A& b=src.mult;const auto& d=src.col;
    vector<int> p,span;uint64_t used=0;array<int,64> freq{};
    for(int x=0;x<N;x++)for(int y=0;y<N;y++)freq[x]+=(d[x]==d[y]&&b[x]==b[y]);
    while((int)span.size()<N){int best=-1;
        for(int x=0;x<N;x++)if(b[x]&&!(used>>x&1))if(best<0||freq[x]<freq[best]||(freq[x]==freq[best]&&b[x]>b[best]))best=x;
        assert(best>=0);p.push_back(best);
        if(span.empty()){span.push_back(best);used|=1ULL<<best;}else{int delta=best^p[0],k=span.size();for(int i=0;i<k;i++){int z=span[i]^delta;span.push_back(z);used|=1ULL<<z;}}
    }
    array<int,64> image{};set<Map> maps;uint64_t raw=0;
    function<void(int,uint64_t)> dfs=[&](int level,uint64_t mask){
        if(level==(int)p.size()){
            raw++;array<int,64> f{};for(int i=0;i<N;i++)f[span[i]]=image[i];Map m{};
            for(int x=0;x<N;x++){int y=0;for(int j=0;(1<<j)<N;j++)y|=__builtin_parity((unsigned)(x&(f[1<<j]^f[0])))<<j;m[x]=y;}
            maps.insert(m);return;
        }
        int x=p[level],sz=level?1<<(level-1):0;
        for(int y=0;y<N;y++)if(!(mask>>y&1)&&b[y]==b[x]&&d[y]==d[x]){
            if(!level){image[0]=y;dfs(1,1ULL<<y);continue;}
            int delta=y^image[0];bool ok=true;uint64_t newmask=mask;
            for(int i=0;i<sz;i++){int z=image[i]^delta,old=span[i+sz];if(b[z]!=b[old]||d[z]!=d[old]){ok=false;break;}image[i+sz]=z;newmask|=1ULL<<z;}
            if(ok)dfs(level+1,newmask);
        }
    };dfs(0,0);assert(!maps.empty());if(affine_count)*affine_count=raw;return vector<Map>(maps.begin(),maps.end());
}
static inline void intersect(Bits& out,const Bits& a,const Bits& b){
#if defined(__AVX512F__)
    for(int i=0;i<256;i+=8){auto x=_mm512_load_si512(a.a+i),y=_mm512_load_si512(b.a+i);_mm512_store_si512(out.a+i,_mm512_and_si512(x,y));}
#else
    for(int i=0;i<256;i++)out.a[i]=a.a[i]&b.a[i];
#endif
}
static inline int count3(const Bits& a,const Bits& b,const Bits& c,int cap){
    // Each group of four vectors permits an early exact rejection.
    int cnt=0;
#if defined(__AVX512VPOPCNTDQ__)
    for(int i=0;i<256;i+=32){__m512i z=_mm512_setzero_si512();for(int j=i;j<i+32;j+=8){auto v=_mm512_and_si512(_mm512_load_si512(a.a+j),_mm512_load_si512(b.a+j));v=_mm512_and_si512(v,_mm512_load_si512(c.a+j));z=_mm512_add_epi64(z,_mm512_popcnt_epi64(v));}cnt+=(int)_mm512_reduce_add_epi64(z);if(cnt>=cap)return cnt;}
#else
    for(int i=0;i<256;i++){cnt+=__builtin_popcountll(a.a[i]&b.a[i]&c.a[i]);if(cnt>=cap)return cnt;}
#endif
    return cnt;
}
struct Search{
    int r,N,best;uint64_t full;vector<uint16_t>w;vector<Map> aut;alignas(64) Bits mask[64],pref[5];array<int,7> sel{},witness{};uint64_t leaves=0,nodes=0;
    array<uint64_t,64> smallbit{};
    Search(const Rep&p,int R,int cap):r(R),N(1<<r),best(cap),full(N==64?~0ULL:(1ULL<<N)-1),w(words(p.basis)),aut(automorphisms(p,N)){
        memset(mask,0,sizeof(mask));for(int x=0;x<16384;x++){int v=x|(__builtin_parity((unsigned)x)<<14);for(int j=0;j<N;j++)if(v!=w[j]&&__builtin_popcount((unsigned)(v^w[j]))!=8)mask[j].a[x/64]|=1ULL<<(x%64);}
        for(int s=1;s<N;s++){int h=31-__builtin_clz(s);for(int x=0;x<N;x++)if(!(x>>h&1))smallbit[s]|=1ULL<<x;}
    }
    void eval(uint64_t span,int sum,uint64_t allow){
        if(!sum)return;uint64_t cs=allow&smallbit[sum];if(r==6)cs&=~span;
        while(cs){int x=__builtin_ctzll(cs);cs&=cs-1;int y=x^sum;if(!(allow>>y&1))continue;if(r!=6&&(span|xperm(span,x))!=full)continue;leaves++;int z=count3(pref[4],mask[x],mask[y],best);if(z<best){best=z;sel[5]=x;sel[6]=y;witness=sel;}}
    }
    void dfs(int depth,uint64_t span,int sum,uint64_t allow,const vector<int>& group){
        nodes++;if(depth==5){eval(span,sum,allow);return;}
        if(__builtin_popcountll(allow)<7-depth)return;
        // Min-orbit pruning uses only automorphisms fixing every chosen prefix point.
        array<int,64> omin{};if(group.size()>1){for(int i=0;i<N;i++)omin[i]=i;for(int g:group)for(int i=0;i<N;i++)omin[i]=min(omin[i],(int)aut[g][i]);}
        uint64_t cs=allow;if(r==6)cs&=~span;
        while(cs){int x=__builtin_ctzll(cs);cs&=cs-1;uint64_t next=allow&(~0ULL<<x)&~(1ULL<<x);if(__builtin_popcountll(next)<6-depth)break;
            if(group.size()>1){if(omin[x]!=x)continue;uint64_t q=next;while(q){int y=__builtin_ctzll(q);q&=q-1;if(omin[y]<x)next&=~(1ULL<<y);}if(__builtin_popcountll(next)<6-depth)continue;}
            uint64_t sp=span|xperm(span,x);if(r==6&&depth==4){int s=sum^x;if(!s||!(next&smallbit[s]&~sp))continue;}
            sel[depth]=x;if(depth==0)pref[0]=mask[x];else intersect(pref[depth],pref[depth-1],mask[x]);
            if(group.size()>1&&depth<3){vector<int> g2;for(int g:group)if(aut[g][x]==x)g2.push_back(g);assert(!g2.empty());dfs(depth+1,sp,sum^x,next,g2);}else{static const vector<int> empty;dfs(depth+1,sp,sum^x,next,empty);}
        }
    }
    void run(){vector<int> g(aut.size());iota(g.begin(),g.end(),0);dfs(0,1,0,full,g);}
};
int main(int argc,char**argv){
    if(argc>1&&string(argv[1])=="mass"){
        uint64_t fact[17]={1};for(int i=1;i<=16;i++)fact[i]=fact[i-1]*i;
        for(int r=1;r<=6;r++){auto codes=load(r);uint64_t total=0;for(auto& p:codes){uint64_t aff=0;auto maps=automorphisms(p,1<<r,&aff);uint64_t stab=aff;for(auto n:p.mult)stab*=fact[n];assert(fact[16]%stab==0);total+=fact[16]/stab;auto w=words(p.basis);for(auto& m:maps){uint64_t seen=0;for(int i=0;i<(1<<r);i++){seen|=1ULL<<m[i];int a=__builtin_popcount((unsigned)w[i]),b=__builtin_popcount((unsigned)w[m[i]]);assert(min(a,16-a)==min(b,16-b));}assert(__builtin_popcountll(seen)==(1<<r));}}
            uint64_t expected=1;for(int i=0;i<r;i++){__uint128_t x=(__uint128_t)expected*((1ULL<<(14-i))-1);uint64_t d=(1ULL<<(i+1))-1;assert(x%d==0);expected=x/d;}
            assert(total==expected);cout<<"MASS rank="<<r<<" reps="<<codes.size()<<" total="<<total<<" expected="<<expected<<'\n';}
        return 0;
    }
    int r=argc>1?atoi(argv[1]):6;int start=argc>2?atoi(argv[2]):0,end=argc>3?atoi(argv[3]):100000,cap=argc>4?atoi(argv[4]):258;auto codes=load(r);end=min(end,(int)codes.size());assert(start>=0&&start<end);auto t=chrono::steady_clock::now();atomic<int> global(cap);long long sumleaves=0,sumnodes=0;int done=0;vector<string> lines(end-start);
#pragma omp parallel for schedule(dynamic,1) reduction(+:sumleaves,sumnodes)
    for(int i=start;i<end;i++){Search s(codes[i],r,cap);s.run();sumleaves+=s.leaves;sumnodes+=s.nodes;ostringstream line;line<<r<<' '<<i<<' '<<s.best<<' '<<s.aut.size()<<' '<<s.leaves<<' '<<s.nodes; if(s.best<cap){line<<" witness";for(int x:s.witness)line<<' '<<s.w[x];int old=global.load();while(s.best<old&&!global.compare_exchange_weak(old,s.best)){} }lines[i-start]=line.str();
#pragma omp critical
        {done++;if(s.best<cap||done%10==0)cerr<<line.str()<<" completed "<<done<<'/'<<end-start<<" global="<<global.load()<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-t).count()<<'\n';}
    }
    for(auto& line:lines)cout<<line<<'\n';cerr<<"DONE rank="<<r<<" start="<<start<<" end="<<end<<" cap="<<cap<<" best="<<global.load()<<" leaves="<<sumleaves<<" nodes="<<sumnodes<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-t).count()<<'\n';}
