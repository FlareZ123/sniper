// Exact anchored linear-quotient DP. No floating point, no isomorphism pruning.
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using Mask=uint32_t;
struct Layer {
    int n,d,m; Mask top; std::vector<Mask> mon;
    std::vector<std::vector<Mask>> witness,cover;
    std::vector<uint8_t> good;
    Layer(int n_,int d_):n(n_),d(d_) {
        for(Mask v=0;v<(1u<<n);++v)if(__builtin_popcount(v)==d)mon.push_back(v);
        m=mon.size(); assert(m<=20);top=(1u<<m)-1;
        witness.assign(m,std::vector<Mask>(n));cover=witness;
        for(int b=0;b<m;++b)for(int a=0;a<m;++a)if(a!=b){
            Mask q=mon[a]&~mon[b];
            for(int j=0;j<n;++j)if((q>>j)&1)cover[b][j]|=1u<<a;
            if(__builtin_popcount(q)==1)witness[b][__builtin_ctz(q)]|=1u<<a;
        }
        good.assign(top+1,0);good[0]=1;
        for(Mask s=1;s<=top;++s)for(Mask v=s;v;v&=v-1){
            int b=__builtin_ctz(v);Mask p=s^(1u<<b);
            if(good[p]&&ok(b,p)){good[s]=1;break;}
        }
    }
    bool ok(int b,Mask p)const{
        Mask covered=0;
        for(int j=0;j<n;++j)if(p&witness[b][j])covered|=cover[b][j];
        return (p&~covered)==0;
    }
};
void verify(const Layer& low,const Layer& high){
    std::vector<Mask> shadow(low.m,0);
    for(int a=0;a<low.m;++a)for(int b=0;b<high.m;++b)
        if((low.mon[a]&high.mon[b])==low.mon[a])shadow[a]|=1u<<b;
    std::vector<uint8_t> isShadow(high.top+1,0);
    uint64_t lowerCount=0,upperCount=0;
    for(Mask p=0;p<=low.top;++p)if(low.good[p]){
        ++lowerCount;Mask a=0;
        for(Mask v=p;v;v&=v-1)a|=shadow[__builtin_ctz(v)];
        assert(high.good[a]);isShadow[a]=1;
    }
    for(auto g:high.good)upperCount+=g;
    std::vector<uint32_t> reach(high.top+1,0);
    uint32_t tag=0;uint64_t comparisons=0,states=0;
    for(Mask a=0;a<=high.top;++a)if(isShadow[a]){
        ++tag;reach[a]=tag;Mask rem=high.top^a;
        // Enumerate submasks v of rem in increasing numeric order. Every predecessor v-bit is earlier.
        for(Mask v=0;;v=(v-rem)&rem){
            ++states;Mask b=a|v;
            if(v)for(Mask w=v;w;w&=w-1){
                int j=__builtin_ctz(w);Mask p=b^(1u<<j);
                if(reach[p]==tag&&high.ok(j,p)){reach[b]=tag;break;}
            }
            if(high.good[b]){++comparisons;assert(reach[b]==tag);}
            if(v==rem)break;
        }
    }
    std::cout<<high.n<<' '<<high.d<<' '<<lowerCount<<' '<<upperCount<<' '<<tag<<' '<<states<<' '<<comparisons<<'\n';
}
int main(){
    std::cout<<"n d lower_LQ upper_LQ distinct_shadows relative_states LQ_supersets\n";
    for(int n=1;n<=6;++n){Layer low(n,0);for(int d=1;d<=n;++d){Layer high(n,d);verify(low,high);low=std::move(high);}}
    std::cout<<"PASS all anchored extensions for n<=6\n";
}
