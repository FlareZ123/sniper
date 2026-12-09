// Exact Bellman-Ford potential for the row-transfer graph. C++17.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
using namespace std;
using U=uint64_t;
using I=int32_t;
int main(int argc,char **argv){
    assert(argc==3);
    int w,m;assert(scanf("%d %d",&w,&m)==2);
    assert(w==2||w==4||w==6);
    int M=1<<w;uint32_t S=1u<<(4*w),suf=1u<<(3*w);
    vector<U> clauses(m);
    for(U &q:clauses){unsigned long long a;assert(scanf("%llu",&a)==1);q=a;}
    int num=atoi(argv[1]),den=atoi(argv[2]);
    U all=M==64?~U(0):(U(1)<<M)-1;
    vector<U> hit(M);
    for(int j=0;j<M;++j)
        for(int a=0;a<M;++a)if(a&j)hit[j]|=U(1)<<a;
    vector<int> weight(M);
    for(int a=0;a<M;++a)weight[a]=den*__builtin_popcount(a)-num*w;
    vector<U> allowed(S);
    vector<pair<uint32_t,U>> C;
    for(U q:clauses)C.push_back({uint32_t(q&(S-1)),hit[q>>(4*w)]});
    for(uint32_t s=0;s<S;++s){
        U a=all;
        for(auto [c,h]:C)if(!(s&c)){a&=h;if(!a)break;}
        allowed[s]=a;
    }
    // State is a + M*s where a is oldest row and s the three-row suffix.
    // Successor is s + b*suf for an allowed new row b.
    // All states initially have potential zero (a super-source).
    vector<I> h(S,0),next(S);
    for(int it=1;it<=1000;++it){
        next=h;
        for(uint32_t s=0;s<suf;++s){
            uint32_t start=s*M;
            // Monotonicity: with fixed suffix, every b permitted for some
            // oldest row a is permitted when a consists entirely of ones.
            U rem=allowed[start+M-1];
            while(rem){
                I d=1000000000;int besta=-1;
                for(int a=0;a<M;++a)
                    if((allowed[start+a]&rem)&&h[start+a]<d){d=h[start+a];besta=a;}
                assert(besta>=0);
                U bits=allowed[start+besta]&rem;
                rem^=bits;
                // This a has the smallest potential among every possible
                // predecessor of every b in bits; process those b once.
                while(bits){
                    int b=__builtin_ctzll(bits);bits&=bits-1;
                    uint32_t dest=s+uint32_t(b)*suf;
                    next[dest]=min(next[dest],I(d+weight[b]));
                }
            }
        }
        if(next==h){
            printf("CERTIFICATE %d/%d width %d; passes %d, min %d\n",
                   num,den,w,it,*min_element(h.begin(),h.end()));
            return 0;
        }
        h.swap(next);
    }
    fprintf(stderr,"No fixed point within the specified passes.\n");
    return 1;
}
