// Independent exact central-size sieve under m<2^1840. Agent20.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <algorithm>
#include <boost/multiprecision/cpp_int.hpp>
using boost::multiprecision::cpp_int;
using namespace std;
constexpr unsigned D=9, B=19683, LMAX=1838;
struct Block { int high; array<unsigned char,2> count,out; };
vector<Block> tab(B);
using Num=vector<unsigned>;

Num twice(Num a) {
    unsigned carry=0;
    for(auto &x:a){unsigned s=2*x+carry;x=s%B;carry=s/B;}
    if(carry) a.push_back(carry);
    return a;
}
Num minusOne(Num a){size_t i=0;while(!a[i])a[i++]=B-1;--a[i];return a;}
void table(){
    for(unsigned x=0;x<B;++x){
        auto &z=tab[x];z.high=-1;
        unsigned y=x;
        for(unsigned i=0;i<D;++i,y/=3)if(y%3==2)z.high=i;
        for(unsigned c=0;c<2;++c){
            unsigned y=x,k=c,v=0;
            for(unsigned i=0;i<D;++i,y/=3){k=(2*(y%3)+k>=3);v+=k;}
            z.count[c]=v;z.out[c]=k;
        }
    }
}
int test3(const Num &a,const Num &b,bool residue2){
    unsigned carry=0,dc=0,v=0;int h=-1;
    for(unsigned i=0;i<a.size()||i<b.size()||carry;++i){
        unsigned s=carry+(i<a.size()?a[i]:0)+(i<b.size()?b[i]:0);
        carry=s/B;unsigned z=s%B;const auto &w=tab[z];
        if(w.high>=0){if(!residue2)return 1;h=int(D*i)+w.high;}
        v+=w.count[dc];dc=w.out[dc];
    }
    return h>=0&&v<=unsigned(h)?2:0;
}
int literal(cpp_int n,unsigned p,bool c3=false){
    int i=0,h=-1,v=0,c=0; bool res=n%3==2;
    while(n){unsigned d=(n%p).convert_to<unsigned>();n/=p;
      if(2*d>=p)h=i;
      c=(2*d+c>=p);v+=c;++i;
    }
    if(c3&&h>=0&&!res)return 1;
    return h>=0&&v<=h?2:0;
}
int main(){
    table();vector<Num> two(LMAX+1),low(LMAX+1);two[0]={1};low[0]={0};
    for(unsigned i=1;i<=LMAX;++i){two[i]=twice(two[i-1]);low[i]=minusOne(two[i]);}
    uint64_t c[3]={};vector<pair<unsigned,unsigned>> survive;
    for(unsigned L=1;L<=LMAX;++L){
        for(unsigned j=0;j<=L;++j){
            bool res=(L%2)!=(j%2);
            int ans=test3(two[L],low[j],res);++c[ans];
            if(L<=150){cpp_int n=(cpp_int(1)<<L)+(cpp_int(1)<<j)-1;assert(ans==literal(n,3,true));}
            if(!ans)survive.push_back({L,j});
        }
    }
    cout<<"C3/augmentation counts "<<c[1]<<' '<<c[2]<<' '<<c[0]<<" total "<<c[0]+c[1]+c[2]<<'\n';
    assert(c[0]+c[1]+c[2]==uint64_t(LMAX)*(LMAX+3)/2);
    assert(survive.size()==56);
    vector<cpp_int> rest;array<unsigned,4> rejected{};array<unsigned,4> ps={5,7,11,13};
    for(auto [L,j]:survive){
        cpp_int n=(cpp_int(1)<<L)+(cpp_int(1)<<j)-1;
        unsigned k=0;for(;k<ps.size();++k)if(literal(n,ps[k])){++rejected[k];break;}
        if(k==ps.size())rest.push_back(n);
    }
    sort(rest.begin(),rest.end());
    cout<<"other primes rejected ";for(auto z:rejected)cout<<z<<' ';cout<<"\nremaining ";for(auto n:rest)cout<<n<<' ';cout<<'\n';
    assert((rest==vector<cpp_int>{2,3,4,5,8,9,11,23,32,39}));
}
