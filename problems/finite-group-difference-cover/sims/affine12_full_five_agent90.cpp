// Exhaustive independent F_2^5 census for the single-orbit assertion.
// c++ -O3 -std=c++17 affine12_full_five_agent90.cpp -o census && ./census
// Enumerate all C(31,11)=84,672,315 twelve-sets containing zero.
#include <cstdint>
#include <cstdio>
using namespace std;
int main() {
    int a[12]={0,1,2,3,4,5,6,7,8,9,10,11};
    uint64_t total=0,even=0,periodic=0,aperiodic=0;
    while(true) {
        ++total;
        uint32_t parity=0;
        for(int i=1;i<12;++i){
            parity^=1u<<a[i]; // difference with zero
            for(int j=1;j<i;++j)
                parity^=1u<<(a[i]^a[j]);
        }
        if(!parity) {
            ++even;
            uint32_t set=1;
            for(int i=1;i<12;++i)set|=1u<<a[i];
            bool hasperiod=false;
            for(int d=1;d<32 && !hasperiod;++d){
                bool ok=true;
                for(int i=0;i<12;++i)
                    if(!(set & (1u<<(a[i]^d)))){ok=false;break;}
                if(ok)hasperiod=true;
            }
            if(hasperiod)++periodic;else ++aperiodic;
        }
        int z=11;
        while(z>=1 && a[z]==31-(11-z))--z;
        if(z<1)break;
        ++a[z];
        for(int j=z+1;j<12;++j)a[j]=a[j-1]+1;
    }
    printf("total %llu even %llu periodic %llu aperiodic %llu\n",
       (unsigned long long)total,(unsigned long long)even,
       (unsigned long long)periodic,(unsigned long long)aperiodic);
    if(total!=84672315 || even!=399063 || periodic!=86583
       || aperiodic!=312480)return 1;
    return 0;
}
