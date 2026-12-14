// Exhaustive natural-order posets on 7 vertices, modulo isomorphism.
// g++ -O3 -std=c++17 posets7.cpp -o posets7 && ./posets7 > posets7.txt
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
using namespace std;
constexpr int N=7;
array<unsigned,N> pred{},cover{};
set<uint64_t> canon;
uint64_t total=0;
using Sig=array<int,6>;
uint64_t code(const array<int,N>& order){
    uint64_t z=0;
    for(int i=0;i<N;i++)for(int j=0;j<N;j++)
        if(cover[order[j]]>>order[i]&1u) z|=1ull<<(i*N+j);
    return z;
}
void permute_groups(array<int,N>& order,const array<Sig,N>&sig,int lo,uint64_t &best){
    if(lo==N){best=min(best,code(order));return;}
    int hi=lo+1;while(hi<N&&sig[order[hi]]==sig[order[lo]])hi++;
    do{permute_groups(order,sig,hi,best);}while(next_permutation(order.begin()+lo,order.begin()+hi));
}
void finish(){
    total++;
    for(int j=0;j<N;j++){
        unsigned z=pred[j];
        for(int i=0;i<j;i++)if(pred[j]>>i&1u)z&=~pred[i];
        cover[j]=z;
    }
    array<Sig,N> sig{};
    for(int i=0;i<N;i++){
        sig[i][0]=__builtin_popcount(pred[i]);
        sig[i][1]=__builtin_popcount(cover[i]);
        for(int j=0;j<N;j++){
            sig[i][2]+=pred[j]>>i&1u;sig[i][3]+=cover[j]>>i&1u;
            if(cover[j]>>i&1u)sig[i][4]+=__builtin_popcount(cover[j]);
            if(cover[i]>>j&1u)sig[i][5]+=__builtin_popcount(pred[j]);
        }
    }
    array<int,N> o{};for(int i=0;i<N;i++)o[i]=i;
    sort(o.begin(),o.end(),[&](int a,int b){return sig[a]<sig[b]||(sig[a]==sig[b]&&a<b);});
    uint64_t best=~0ull;permute_groups(o,sig,0,best);canon.insert(best);
}
void enumerate(int k){
    if(k==N){finish();return;}
    for(unsigned a=0;a<(1u<<k);a++){
        bool ok=true;
        for(int i=0;i<k;i++)if((a>>i&1u)&&(pred[i]&a)!=pred[i]){ok=false;break;}
        if(ok){pred[k]=a;enumerate(k+1);}
    }
}
int main(){enumerate(0);assert(total==96428);assert(canon.size()==2045);
    cerr<<"natural="<<total<<" iso="<<canon.size()<<"\n";
    for(auto z:canon)cout<<z<<"\n";}
