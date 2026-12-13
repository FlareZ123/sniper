#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <cstdint>
#include <cassert>
using namespace std;using A=array<int,4>;struct B{uint64_t x,y;B operator&(B b)const{return {x&b.x,y&b.y};}B operator|(B b)const{return{x|b.x,y|b.y};}B operator~()const{return {~x,~y&((1ull<<56)-1)};}int count()const{return __builtin_popcountll(x)+__builtin_popcountll(y);}};
int main(){vector<array<int,5>> ranks;array<int,5>p={0,1,2,3,4};do{array<int,5>r;for(int i=0;i<5;i++)r[p[i]]=i;ranks.push_back(r);}while(next_permutation(p.begin(),p.end()));vector<vector<B>> masks;for(int omit=1;omit<5;omit++){A e;int j=0;for(int u=0;u<5;u++)if(u!=omit)e[j++]=u;vector<B>mm;do{B b{0,0};for(int i=0;i<120;i++){int d=0;for(int z=0;z<3;z++)d+=ranks[i][e[z]]>ranks[i][e[z+1]];if(d<=1){if(i<64)b.x|=1ull<<i;else b.y|=1ull<<(i-64);}}mm.push_back(b);}while(next_permutation(e.begin(),e.end()));masks.push_back(mm);}int best=0;long long cnt=0;for(B a:masks[0])for(B b:masks[1])for(B c:masks[2])for(B d:masks[3]){int k=(a&b&c&d).count()+(~a&~b&~c&~d).count();if(k>best){best=k;cnt=0;}if(k==best)cnt++;}assert(ranks.size()==120&&masks.size()==4);for(auto&m:masks)assert(m.size()==24);assert(best==58&&cnt==48);cout<<best<<" /120 "<<cnt<<"\n";}
