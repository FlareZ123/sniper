#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <stdexcept>
using U=uint64_t;
int main(int argc,char**argv){int maxd=argc>1?std::stoi(argv[1]):27;if(maxd>31||maxd<1)throw std::runtime_error("1<=d<=31");std::array<U,33> total{};for(int d=1;d<=maxd;d++){std::array<U,33> counts{};const U full=(U(1)<<(d+1))-1, end=U(1)<<(d-1);for(U b=0;b<end;b++){U A=(b<<1)|1|(U(1)<<d);U D=0,S=0,x=A;while(x){int i=std::countr_zero(x);D|=A>>i;if(D==full)break;x&=x-1;}if(D==full)continue;for(x=A;x;x&=x-1)S|=A<<std::countr_zero(x);if(std::popcount(S)<=2*std::popcount(D)-1)continue;int g=d;for(x=A&~U(1);x&&g!=1;x&=x-1)g=std::gcd(g,std::countr_zero(x));if(g!=1)continue;counts[std::popcount(A)]++;}for(int k=0;k<=d+1;k++){if(counts[k]%2)throw std::runtime_error("reflection parity");total[k]+=counts[k]/2;}std::cout<<d<<":";for(int k=8;k<=d+1;k++)std::cout<<" "<<k<<"="<<total[k];bool fell=false,unimodal=true;for(int k=1;k<=d+1;k++){if(total[k]<total[k-1])fell=true;if(fell&&total[k]>total[k-1])unimodal=false;}std::cout<<" unimodal="<<unimodal<<std::endl;if(!unimodal) return 1;}}
