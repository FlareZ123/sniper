// Exhaustive low-deletion-prime remainder for square constant discriminant.
// RankTwoEdge5.cpp supplies the exact Runge interval and root checks.
#define main rank_two_edge_main
#include "RankTwoEdge5.cpp"
#undef main

int main(int argc,char**argv){
    U Kmax=argc>1?std::stoull(argv[1]):100;
    assert(Kmax>=2&&Kmax<=256);
    U shapes=0,maybe=0;
    for(U K=2;K<=Kmax;K+=2){
        U dmax=512*powu(K,3);
        U start=K+1;
        for(U s=start;;++s){
            // s(s-1)+1-K^2 > 0 here; s and K are small enough for uint64.
            U d=s*(s-1)+1-K*K;
            if(d>=dmax)break;
            if(d<=2048||s>=d-1)continue;
            ++shapes;
            if(!maybePrime(d))continue;
            ++maybe;
            assert(3*s<d);
            Shape(d,d-s).interval();
        }
        if(K%20==0||K+2>Kmax)std::cout<<"K<="<<K<<" shapes="<<shapes<<" possible_prime="<<maybe<<" quot="<<cnt.quot<<" large="<<cnt.large<<" linear="<<cnt.linear<<" disc="<<cnt.disc<<" square="<<cnt.square<<" roots="<<cnt.roots<<" digit="<<cnt.digit<<" scalar="<<cnt.scalar<<std::endl;
    }
}
