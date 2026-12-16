// Independent exact residual enumeration using bounded gaps, not leg recurrence.
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <vector>
using U = __uint128_t;
using P = std::vector<U>;
const int NMAX=60;
P H[NMAX+1], K[NMAX+1], J[NMAX+1];
std::array<uint64_t,5> counts{}, lcfails{};
void trim(P& p) {while(p.size()>1 && p.back()==0)p.pop_back();}
P multiply(const P& a,const P& b){
    P c(a.size()+b.size()-1);
    for(size_t i=0;i<a.size();++i) for(size_t j=0;j<b.size();++j)c[i+j]+=a[i]*b[j];
    trim(c);return c;
}
U get(const P& a,int j){return j>=0 && j<(int)a.size()?a[j]:0;}
void tables(){
    P t[NMAX+1];t[0]={1};
    for(int s=1;s<=NMAX;++s)t[s]=multiply(t[s-1],{1,1,1});
    H[1]={1,1};K[1]={1};J[1]={0};
    for(int l=2;l<=NMAX;++l){
        H[l].resize(l);K[l].resize(l);J[l].resize(l);
        for(int j=0;j<l;++j){int s=l-j;
            H[l][j]=get(t[s],j)+get(t[s],j-1);
            K[l][j]=get(t[s-1],j)+2*get(t[s-1],j-1)+get(t[s-1],j-2);
            J[l][j]=get(t[s-1],j-1)+get(t[s-1],j-2);
        }
        trim(H[l]);trim(K[l]);trim(J[l]);
    }
}
void scan(int n,int cat,const P& a,const P& b,const P& c){
    if(!n)return;
    bool falling=false, lc_bad=false;
    U prev=0,prevprev=0;
    for(int i=0;i<=n+1;++i){
        U k=get(b,i-1),j=get(c,i-1);
        if(j>k)throw std::runtime_error("J exceeds K");
        U r=get(a,i)+k-j;
        if(r<prev)falling=true;
        if(falling && r>prev)throw std::runtime_error("strict valley");
        if(i>=2 && (__uint128_t)prev*prev<(__uint128_t)prevprev*r)lc_bad=true;
        prevprev=prev;prev=r;
    }
    ++counts[cat];if(lc_bad)++lcfails[cat];
}
void dfs(int n,int cap,int hi,int cat,const P& a,const P& b,const P& c){
    scan(n,cat,a,b,c);
    for(int l=3;l<=hi && n+l<=cap;++l)
        dfs(n+l,cap,l,cat,multiply(a,H[l]),multiply(b,K[l]),multiply(c,J[l]));
}
int main(){
    tables();
    const int caps[]={60,60,38,27,9};
    for(int h=0;h<=NMAX;++h)for(int r=0;2*r+h<=NMAX;++r){
        int cat=h>=2?4:h==1?3:std::min(r,2),cap=caps[cat];
        int n=h+2*r;if(n>cap)continue;
        P a={1},b={1},c={1};
        for(int k=0;k<h;++k){a=multiply(a,H[1]);b=multiply(b,K[1]);c=multiply(c,J[1]);}
        for(int k=0;k<r;++k){a=multiply(a,H[2]);b=multiply(b,K[2]);c=multiply(c,J[2]);}
        dfs(n,cap,cap-n,cat,a,b,c);
    }
    std::array<uint64_t,5> expected={251246,188397,12310,2436,45};
    if(counts!=expected)throw std::runtime_error("partition coverage mismatch");
    std::cout<<"PASS 454434 partitions, category counts:";
    for(uint64_t v:counts)std::cout<<' '<<v;
    std::cout<<"\nLC diagnostic failures:";
    for(uint64_t v:lcfails)std::cout<<' '<<v;
    std::cout<<'\n';
}
