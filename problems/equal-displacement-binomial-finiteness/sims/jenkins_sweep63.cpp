#include <boost/multiprecision/cpp_int.hpp>
#include <cstdint>
#include <iostream>
using boost::multiprecision::cpp_int;
int main(int argc,char**argv){
    const int limit=argc>1?std::stoi(argv[1]):250;
    std::uint64_t cases=0,nontrivial=0;
    for(int t=2;t<=limit;++t){
        cpp_int r=1;
        for(int i=1;i<=2*t;++i) r*=i;
        cpp_int l=r;
        int k=0;
        for(int z=t;3LL*z<2LL*t*t;++z){
            if(z!=t){
                r*=z+t;r/=z-t;
                l*=k+z+t;l/=k+z;
            }
            while(l<r){
                ++k;
                l*=k+z+t;l*=k+t;
                l/=std::uint64_t(k+z)*k;
            }
            ++cases;
            if(l==r && !(z==t && k==0)){
                ++nontrivial;
                std::cout<<"collision t="<<t<<" z="<<z<<" k="<<k<<"\n";
            }
        }
        if(t%50==0 || t==limit) std::cout<<"t="<<t<<" z-count="<<cases<<" nontrivial="<<nontrivial<<std::endl;
    }
}
