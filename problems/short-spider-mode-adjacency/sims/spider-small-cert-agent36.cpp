/* Exact enumeration of all unordered positive leg-length partitions, 1<=N<=74.
   Each coefficient of a state polynomial is at most 2^N, so unsigned
   128-bit arithmetic is more than sufficient. No determinant products used.
   Compile: c++ -O3 -std=c++17 spider-small-cert-agent36.cpp -o spider_small_cert
   Run: ./spider_small_cert [max_order=74] [min_largest_leg=1] [max_largest_leg=74]
*/
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using Z=__uint128_t;
constexpr int MAX=74;
struct Poly {
    int deg=0;
    std::array<Z,MAX+2> a{};
};
Poly add(const Poly& x,const Poly& y,int shift=0){
    Poly z=x;
    z.deg=std::max(x.deg,y.deg+shift);
    for(int i=0;i<=y.deg;i++)z.a[i+shift]+=y.a[i];
    return z;
}
Poly mul(const Poly& x,const Poly& y){
    Poly z;z.deg=x.deg+y.deg;
    assert(z.deg<=MAX+1);
    for(int j=0;j<=y.deg;j++){
        const Z c=y.a[j];if(c==0)continue;
        if(c==1){for(int i=0;i<=x.deg;i++)z.a[i+j]+=x.a[i];}
        else if(c==2){for(int i=0;i<=x.deg;i++)z.a[i+j]+=x.a[i]<<1;}
        else{for(int i=0;i<=x.deg;i++)z.a[i+j]+=x.a[i]*c;}
    }
    return z;
}
Poly H[MAX+1],K[MAX+1],J[MAX+1];
std::uint64_t count[MAX+1]={};
std::vector<int> legs;
void check(int n,const Poly& u,const Poly& k,const Poly& j,bool has_j){
    int d=std::max(u.deg,k.deg+1);Z prev=0;bool falling=false;
    for(int r=0;r<=d;r++){
        const Z ur=r<=u.deg?u.a[r]:0;
        const Z kr=(r>0&&r-1<=k.deg)?k.a[r-1]:0;
        const Z jr=(has_j&&r>0&&r-1<=j.deg)?j.a[r-1]:0;
        assert(kr>=jr);
        const Z cur=ur+(kr-jr);
        if(cur<prev)falling=true;
        if(falling&&cur>prev){
            std::cerr<<"NONUNIMODAL N="<<n<<" rank="<<r<<" legs=";
            for(int L:legs)std::cerr<<L<<',';
            std::cerr<<'\n';std::abort();
        }
        prev=cur;
    }
    ++count[n];
}
int limit;
void dfs(int n,int cap,const Poly& u,const Poly& k,const Poly& j,bool has_j){
    check(n,u,k,j,has_j);
    for(int L=1;L<=cap&&n+L<=limit;L++){
        legs.push_back(L);
        Poly uu=mul(u,H[L]);
        Poly kk=(L==1?k:mul(k,K[L]));
        const bool hj=has_j&&L!=1;
        Poly jj=hj?mul(j,J[L]):Poly{};
        dfs(n+L,L,uu,kk,jj,hj);
        legs.pop_back();
    }
}
int main(int argc,char** argv){
    limit=argc>=2?std::atoi(argv[1]):MAX;
    int lo=argc>=3?std::atoi(argv[2]):1,hi=argc>=4?std::atoi(argv[3]):limit;
    assert(1<=limit&&limit<=MAX&&1<=lo&&lo<=hi&&hi<=limit);
    H[0].a[0]=1;H[1]=H[0];H[1].deg=1;H[1].a[1]=1;H[2]=H[1];H[2].a[1]=2;
    K[1]=H[0];
    for(int L=3;L<=limit;L++)H[L]=add(add(H[L-1],H[L-2],1),H[L-3],2);
    for(int L=2;L<=limit;L++){
        K[L]=add(H[L-1],H[L-2],1);J[L]=add(Poly{},H[L-2],1);
    }
    for(int L=lo;L<=hi;L++){
        legs.push_back(L);dfs(L,L,H[L],K[L],J[L],L!=1);legs.pop_back();
    }
    std::uint64_t small[MAX+1]={},before[MAX+1]={};small[0]=1;
    for(int L=1;L<=hi;L++){
        if(L==lo)for(int n=0;n<=limit;n++)before[n]=small[n];
        for(int n=L;n<=limit;n++)small[n]+=small[n-L];
    }
    std::uint64_t total=0;
    for(int n=1;n<=limit;n++){
        assert(count[n]==small[n]-before[n]);total+=count[n];
    }
    std::cout<<"PASS N<= "<<limit<<" largest_leg="<<lo<<".."<<hi<<" partitions="<<total<<" final_order_count="<<count[limit]<<'\n';
}
