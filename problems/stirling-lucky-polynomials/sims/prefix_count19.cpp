// Independent exact fixed-defect DP, no full Dyck-state table.
// g: old positions preceding pair. mask bit i: high position i+1.
#include <cassert>
#include <cstdint>
#include <iostream>
#include <unordered_map>
#include <vector>
using U=std::uint64_t;
U first_bits(U mask,int r){
    if(__builtin_popcountll(mask)<=r) return mask;
    U z=0;
    for(int i=0;i<r;++i){U bit=mask&(-mask);z|=bit;mask^=bit;}
    return z;
}
U count_defect(int n,int d){
    assert(n>=0 && n<=15 && d>=0 && d<=n);
    using Map=std::unordered_map<U,U>;
    Map states{{U(d)<<32,1}};
    for(int m=0;m<n;++m){
        Map next;
        for(auto [key,v]:states){
            int r=int(key>>32);
            U mask=key&0xffffffffULL;
            int h=mask?__builtin_ctzll(mask)+1:2*m+1;
            assert(h<=2*m+1);
            if(r<=n-m-1){
                // A: g precedes first high, new high at g+2.
                for(int g=0;g<h;++g){
                    U z=first_bits((mask<<2)|(1ULL<<(g+1)),r+1);
                    next[(U(r)<<32)|z]+=v;
                }
            }
            if(r>0){
                U tail=mask&(mask-1);
                for(int g=h;g<=2*m;++g){
                    U lo=(1ULL<<g)-1;
                    U z=first_bits((tail&lo)|((tail&~lo)<<2)|(3ULL<<g),r);
                    next[(U(r-1)<<32)|z]+=v;
                }
            }
        }
        states.swap(next);
    }
    U ans=0;
    for(auto [key,v]:states){assert((key>>32)==0);ans+=v;}
    return ans;
}
int main(int argc,char**argv){
    int N=argc>1?std::stoi(argv[1]):15; assert(N>=1 && N<=15);
    U expected=1;
    for(int n=1;n<=N;++n){
        expected*=2*n-1;
        U total=0;
        std::cout<<n<<" 0";
        for(int k=1;k<=n;++k){U c=count_defect(n,n-k);total+=c;std::cout<<" "<<c;}
        assert(total==expected);std::cout<<"\n"<<std::flush;
    }
}
