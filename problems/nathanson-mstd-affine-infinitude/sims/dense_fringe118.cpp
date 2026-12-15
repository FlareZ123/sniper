#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
#include <vector>
using U=uint32_t;using C=uint64_t;
U add(U a,U b,U mask){U s=0;for(;a;a&=a-1)s|=b<<std::countr_zero(a);return s&mask;}
struct F{U a,holes;int missing;};
int main(int argc,char**argv){int maxh=argc>1?std::stoi(argv[1]):8;if(maxh<1||maxh>9)return 2;for(int h=1;h<=maxh;h++){int m=2*h;U all=(U(1)<<m)-1;std::vector<std::vector<F>> v(h+1);for(U b=0;b<(U(1)<<(m-1));b++){int t=std::popcount(b);if(t>h)continue;U holes=b<<1,a=all^holes;v[t].push_back({a,holes,m-std::popcount(add(a,a,all))});}std::vector<C> ans(h+1);for(int i=0;i<=h;i++)for(int j=0;j+i<=h;j++)for(F a:v[i])for(F b:v[j]){if(2*std::popcount(a.holes&b.holes)<=a.missing+b.missing)continue;int miss=m-std::popcount(add(a.a,b.a,all));if(2*miss>a.missing+b.missing){ans[i+j]++;if(h<=7){std::cout<<"W "<<h<<" "<<i+j<<" "<<a.holes<<" "<<b.holes<<" "<<a.missing<<" "<<b.missing<<" "<<miss<<"\n";}}}std::cout<<"h="<<h;for(int t=0;t<=h;t++)std::cout<<" "<<t<<":"<<ans[t];std::cout<<std::endl;for(int t=0;t<=h;t++){C expected=t<7?0:t==7?4:t==8?(h==8?66:82):814;if(ans[t]!=expected)return 1;}}}
