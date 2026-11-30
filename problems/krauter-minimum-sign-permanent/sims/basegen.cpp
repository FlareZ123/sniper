#include <cassert>
#include <iostream>
#include <random>
#include <string>
int main(int argc,char**argv){assert(argc==4);int n=std::stoi(argv[1]),k=std::stoi(argv[2]);std::mt19937_64 rng(std::stoull(argv[3]));for(int i=0;i<n-2-k;i++){std::string r;for(int j=0;j<n;j++)r+=(i==k||(rng()&1))?'+':'-';std::cout<<r<<'\n';if(i<k)std::cout<<r<<'\n';}}
