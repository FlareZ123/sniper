#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <utility>
#include <vector>
using namespace std;
using U=uint32_t;
using V=uint16_t;
constexpr int INF=1000000;
int pc(U x){return __builtin_popcount(x);}
int sb(U x){assert(x);return __builtin_ctz(x);}

// Enumerate every intersection-closed family of subsets of q<=5 points.
// A family is a 2^q-bit mask; descending subset masks make every forced
// intersection occur at the current or a later recursion position.
template<class F> void enumerate(U inc,U rem,const F& f){
    if(!rem){f(inc);return;}
    int x=31-__builtin_clz(rem);U bit=U(1)<<x;rem^=bit;
    if(inc&bit){enumerate(inc,rem,f);return;}
    enumerate(inc,rem,f);
    U next=inc|bit;
    for(U m=inc;m;m&=m-1)next|=U(1)<<(x&sb(m));
    enumerate(next,rem,f);
}
int dp0[65536],dp1[65536];
vector<pair<U,int>> fam;
int main(){
    fill(dp0,dp0+65536,INF);fill(dp1,dp1+65536,INF);
    enumerate(U(0),U(65535),[](U F){
        int s=0;
        for(U m=F;m;m&=m-1)s+=3-2*pc(sb(m));
        fam.push_back({F,s});dp0[F]=s;if(F&1)dp1[F]=s;
    });
    assert(fam.size()==4960);
    // min-over-submasks transform: exact minimal score of a closed fiber
    // contained in the allowed mask, without/with the empty set mandatory.
    for(int i=0;i<16;i++)for(int x=0;x<65536;x++)if(x>>i&1){
        dp0[x]=min(dp0[x],dp0[x^(1<<i)]);
        dp1[x]=min(dp1[x],dp1[x^(1<<i)]);
    }
    U base=1;for(int i=0;i<5;i++)base|=U(1)<<(1<<i);
    uint64_t all=0,n=0,penalty=0,cross=0,fail=0;
    int minimum=INF;U worst=0;
    enumerate(U(0),~U(0),[&](U H){
        ++all;if((H&base)!=base)return;++n;
        // H lives on the parent r (bit 0) and four free roots.
        U A=0;
        for(int x=0;x<32;x++){
            bool ok=true;
            for(U m=H;m;m&=m-1)if(!(H>>(x&sb(m))&1)){ok=false;break;}
            if(ok)A|=U(1)<<x;
        }
        V A0=0,A1=0,H0=0,H1=0;
        for(int x=0;x<16;x++){
            if(A>>(2*x)&1)A0|=V(1)<<x;
            if(A>>(2*x+1)&1)A1|=V(1)<<x;
            if(H>>(2*x)&1)H0|=V(1)<<x;
            if(H>>(2*x+1)&1)H1|=V(1)<<x;
        }
        int phiH=0;
        for(U m=H;m;m&=m-1)phiH+=5-2*pc(sb(m)>>1);
        // The target is phi_r(r+R)+2*(|H|-|C|).
        // Independent root extension fibers and maximal child size give a lower bound.
        int v=phiH+dp1[A0]+dp0[A1]+2*(pc(H)-pc(A1));
        if(v<0){
            ++penalty;
            // An absent r-present trace cannot appear in both root and child
            // extension families, because their intersection would belong to H.
            int low=INF;
            for(auto [E,s]:fam)if(!(E&~U(A1)))
                low=min(low,s+2*pc(E&~U(H1)));
            v+=low-dp0[A1];
        }
        if(v<0){
            ++cross;
            // Enumerate the actual child fiber C, then impose its cross
            // intersections on both root-extension fibers independently.
            V compat0[16]={},compat1[16]={};
            for(int c=0;c<16;c++)for(int x=0;x<16;x++){
                if(H0>>(x&c)&1)compat0[c]|=V(1)<<x;
                if(H1>>(x&c)&1)compat1[c]|=V(1)<<x;
            }
            int low=INF;
            for(auto [C,unused]:fam)if((C&1)&&!(C&~U(A1))){
                V v0=A0,v1=A1;
                for(U m=C;m;m&=m-1){v0&=compat0[sb(m)];v1&=compat1[sb(m)];}
                assert(dp1[v0]<INF&&dp0[v1]<INF);
                low=min(low,phiH+dp1[v0]+dp0[v1]+2*(pc(H)-pc(C)));
            }
            assert(low<INF);v=max(v,low);
        }
        if(v<minimum){minimum=v;worst=H;}
        if(v<0)++fail;
    });
    cout<<"all five-point families "<<all<<"\n";
    cout<<"singleton baseline families "<<n<<"\n";
    cout<<"absent-trace refinements "<<penalty<<"\n";
    cout<<"cross-intersection refinements "<<cross<<"\n";
    cout<<"minimum "<<minimum<<" failures "<<fail<<" worst "<<hex<<worst<<dec<<"\n";
    assert(all==2771104&&n==1405050&&fail==0&&minimum>=0);
    cout<<"PASS parent trace inequality\n";
}
