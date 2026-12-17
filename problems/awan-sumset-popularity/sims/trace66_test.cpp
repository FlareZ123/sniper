#include "trace66.hpp"
#include <iostream>
int main(){int p,n;while(std::cin>>p>>n){trace66::V a(n+1),b(n),c(n-1);for(int&x:a)std::cin>>x;for(int&x:b)std::cin>>x;for(int&x:c)std::cin>>x;std::cout<<trace66::test(trace66::F(p),n,a,b,c)<<'\n';}}
