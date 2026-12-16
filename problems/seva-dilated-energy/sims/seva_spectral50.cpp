#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <array>
using I = std::int64_t;
using U = std::uint64_t;
constexpr int M=33, H=M/2;
constexpr I C=100000000;
constexpr U MASK=(U(1)<<M)-1;
std::array<I,H+1> kernel{}, best{}, count{};
void visit(U bits,int n){
    I score=kernel[0]*n;
    for(int d=1;d<=H;++d){
        U rot=((bits<<d)&MASK)|(bits>>(M-d));
        score+=2*kernel[d]*__builtin_popcountll(bits&rot);
    }
    ++count[n]; if(score>best[n]) best[n]=score;
}
void enumerate(int i,int last,int gap,int zeros,U bits,int n){
    if(n>H)return;
    if(i==last){if(n+1<=H)visit(bits|(U(1)<<i),n+1);return;}
    enumerate(i+1,last,gap,0,bits|(U(1)<<i),n+1);
    if(zeros<gap)enumerate(i+1,last,gap,zeros+1,bits,n);
}
int main(){
    int m=0; std::cin>>m;assert(m==M);
    for(auto& k:kernel){std::cin>>k;assert(k>=-8*C&&k<=8*C);}
    assert(kernel[0]==8*C);assert(std::cin);
    best.fill(std::numeric_limits<I>::min());
    for(int gap=1;gap<M;++gap){
        int len=M-gap;
        if(len==1)visit(1,1);else enumerate(1,len-1,gap,0,1,1);
    }
    I total=0;
    for(int n=1;n<=H;++n){
        assert(count[n]>0);
        assert(1000*best[n]<=917*C*n*(M-n));
        std::cout<<n<<" "<<count[n]<<" "<<best[n]<<"\n";
        total+=count[n];
    }
    assert(total==170539770);
    std::cout<<"PASS "<<total<<"\n";
}
