// Exact low-difference census in F_5^2. No external dependencies.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using U=std::uint32_t;
int p(int a,int b){return ((a%5+5)%5)*5+(b%5+5)%5;}
int sub(int a,int b){return p(a/5-b/5,a%5-b%5);}
std::vector<U> masks(int k){
    std::vector<U> v;
    for(U m=(1u<<k)-1;m<(1u<<25);){
        v.push_back(m);U low=m&-m,r=m+low;m=(((r^m)>>2)/low)|r;
    }
    return v;
}
int main(){
    std::vector<std::array<int,25>> maps;
    for(int a=0;a<5;a++)for(int b=0;b<5;b++)for(int c=0;c<5;c++)for(int d=0;d<5;d++)if((a*d-b*c)%5)
    for(int e=0;e<5;e++)for(int f=0;f<5;f++){
        std::array<int,25> M;
        for(int i=0;i<25;i++)M[i]=p(a*(i/5)+b*(i%5)+e,c*(i/5)+d*(i%5)+f);
        maps.push_back(M);
    }
    assert(maps.size()==12000);
    // These are all pairs with 6<=k<=l and k+l<=15.
    std::uint64_t total=0,small_total=0;
    for(int k=6;k<=7;k++)for(int l=k;l<=15-k;l++){
        auto xs=masks(k),ys=masks(l);std::vector<char> seen(1u<<25);
        std::uint64_t reps=0,tests=0,small=0;
        for(U x:xs){
            if(seen[x])continue;
            reps++;
            for(const auto &M:maps){
                U z=0;for(U w=x;w;w&=w-1)z|=1u<<M[__builtin_ctz(w)];seen[z]=1;
            }
            U tr[25]={};
            for(int j=0;j<25;j++)for(U w=x;w;w&=w-1)tr[j]|=1u<<sub(__builtin_ctz(w),j);
            for(U y:ys){
                if(!(y&1))continue;
                tests++;U z=0;
                for(U w=y;w;w&=w-1){z|=tr[__builtin_ctz(w)];if(__builtin_popcount(z)>14)break;}
                if(__builtin_popcount(z)>14)continue;
                small++;bool ok=false;
                for(int d=0;d<6;d++){
                    int counts[5]={};
                    for(U w=z;w;w&=w-1){int i=__builtin_ctz(w);int v=d==5?i/5:((i%5)-d*(i/5)+25)%5;counts[v]++;}
                    int full=0,nonzero=0;
                    for(int v:counts){full+=v==5;nonzero+=v!=0;}
                    if(full==2 && nonzero==3){ok=true;break;}
                }
                if(!ok){std::cerr<<"FAIL "<<k<<' '<<l<<' '<<x<<' '<<y<<' '<<z<<'\n';return 1;}
            }
        }
        for(U x:xs)assert(seen[x]);
        total+=tests;small_total+=small;
        std::cout<<k<<','<<l<<" reps="<<reps<<" pairs="<<tests<<" small="<<small<<'\n';
    }
    assert(total==61864825 && small_total==890);
    std::cout<<"PASS total="<<total<<" low_difference="<<small_total<<'\n';
}
