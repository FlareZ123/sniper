// Exact packed-polynomial certificate. g++ -O3 -std=c++17 wide_exact.cpp -lgmpxx -lgmp -o wide_exact
#include <gmpxx.h>
#include <array>
#include <vector>
#include <iostream>
#include <stdexcept>
#include <cstdint>
#include <algorithm>
using Z=mpz_class;
void req(bool ok,const char* s){if(!ok)throw std::runtime_error(s);}
Z powu(const Z&a,unsigned long n){Z z;mpz_pow_ui(z.get_mpz_t(),a.get_mpz_t(),n);return z;}
Z binom(unsigned long n,unsigned long k){Z z;mpz_bin_uiui(z.get_mpz_t(),n,k);return z;}
struct Spec{int m,r,k,S;int N()const{return m*r+k*S;}int E()const{return 2*r*S;}int s(int i)const{return (i+1)*S/m-i*S/m;}};
Z trace(const Spec&a,const Z&x){
    Z y=1+x,PA=powu(x,a.r),QA=powu(y,a.r)-PA;
    std::vector<std::array<Z,2>> sites;
    for(int i=0;i<a.m;i++){
        int s=a.s(i);Z PB=powu(powu(y,a.k)-1,s),QB=powu(y,a.k*s)-PB;
        sites.push_back({PA,QA});sites.push_back({PB,QB});
    }
    Z ans=0;
    for(int start=0;start<2;start++){
        Z u=start==0?1:0,v=start==1?1:0;
        for(const auto& pq:sites){Z nu=(u+v)*pq[0],nv=u*pq[1];u=std::move(nu);v=std::move(nv);}
        ans+=start==0?u:v;
    }
    return ans;
}
std::vector<Z> digits(const Spec&a){
    int n=a.N();size_t w=(n+8)/8; // 8w >= n+1
    Z x=1;mpz_mul_2exp(x.get_mpz_t(),x.get_mpz_t(),8*w);
    Z z=trace(a,x);
    std::vector<unsigned char> data((n+1)*w,0);size_t count=0;
    mpz_export(data.data(),&count,-1,w,1,0,z.get_mpz_t());
    req(count==size_t(n+1),"wrong degree");
    std::vector<Z> p(n+1);
    for(int j=0;j<=n;j++)mpz_import(p[j].get_mpz_t(),1,1,w,1,0,data.data()+j*w);
    Z sum=0;for(auto&c:p)sum+=c;
    req(sum==trace(a,Z(1))&&p.back()==1,"scalar trace or full-set mismatch");
    return p;
}
// Independently construct all clause neighborhoods and enumerate a small G.
void small(){
    Spec a{2,1,2,2};int N=a.N(),E=a.E(),n=N+E+2;
    std::vector<std::vector<int>> clauses;std::vector<int> aa(a.m),bb(a.m);int pos=0;
    for(int i=0;i<a.m;i++){aa[i]=pos;pos+=a.r;bb[i]=pos;pos+=a.k*a.s(i);}
    req(pos==N,"variable count");
    for(int i=0;i<a.m;i++)for(int j:{i,(i+a.m-1)%a.m})for(int v=0;v<a.r;v++)for(int h=0;h<a.s(j);h++){
        std::vector<int> c{aa[i]+v};for(int l=0;l<a.k;l++)c.push_back(bb[j]+h*a.k+l);clauses.push_back(c);
    }
    req(int(clauses.size())==E,"clause count");std::vector<uint64_t> adj(n);
    auto edge=[&](int u,int v){adj[u]|=uint64_t(1)<<v;adj[v]|=uint64_t(1)<<u;};
    for(int e=0;e<E;e++)for(int v:clauses[e])edge(v,N+1+e);
    for(int v=0;v<=N;v++)edge(v,n-1);
    auto p=digits(a);std::vector<Z> counts(n+1),pred(n+1);
    for(uint64_t mask=0;mask<(uint64_t(1)<<n);mask++){
        bool ok=true;for(auto x:adj)if(!(x&mask)){ok=false;break;}
        if(ok)counts[__builtin_popcountll(mask)]++;
    }
    for(int j=0;j<=N;j++)for(int k=0;k<=E+1;k++)pred[1+j+k]+=p[j]*binom(E+1,k);
    req(counts==pred,"direct total domination enumeration mismatch");
}
int main(){try{
    small();Spec a{40,12,3,2492};int N=a.N(),E=a.E(),L=E+1;
    std::cerr<<"Computing packed polynomial with N="<<N<<" E="<<E<<"\n";
    auto p=digits(a);Z total=0;for(auto&c:p)total+=c;
    std::array<int,3> ix{34208,34267,34334};std::array<Z,3> d{},b{};
    for(int i=0;i<3;i++){req(ix[i]-1<=L&&ix[i]-1-N>=0,"binomial range");b[i]=binom(L,ix[i]-1);}
    for(int j=0;j<=N;j++)for(int i=0;i<3;i++){
        d[i]+=p[j]*b[i];
        if(j<N){int h=ix[i]-1-j;Z num=b[i]*h;req(mpz_divisible_ui_p(num.get_mpz_t(),L-h+1),"binomial recurrence division");mpz_divexact_ui(b[i].get_mpz_t(),num.get_mpz_t(),L-h+1);}
    }
    req(d[0]>d[1]&&d[2]>d[1],"not a strict valley");
    Z denom=total*binom(L,L/2);std::array<Z,3> low{};
    for(int i=0;i<3;i++)low[i]=d[i]*1000000000/denom;
    req(low[0]>low[1]+1&&low[2]>low[1]+1,"outward intervals overlap");
    std::cout<<"m,r,k,S="<<a.m<<","<<a.r<<","<<a.k<<","<<a.S<<" N="<<N<<" E="<<E<<" order="<<N+E+2<<"\n";
    for(int i=0;i<3;i++)std::cout<<ix[i]<<": ["<<low[i]<<","<<low[i]+1<<") / 10^9\n";
    // Remove the universal right vertex and its private left leaf. The left
    // cover polynomial is unchanged; right selections must meet every variable.
    std::array<int,3> iy{34206,34265,34332};std::array<Z,3> uncon{},q{};
    for(int i=0;i<3;i++){req(iy[i]<=E&&iy[i]-N>=0,"incidence binomial range");q[i]=binom(E,iy[i]);}
    for(int j=0;j<=N;j++)for(int i=0;i<3;i++){
        uncon[i]+=p[j]*q[i];
        if(j<N){int h=iy[i]-j;Z num=q[i]*h;req(mpz_divisible_ui_p(num.get_mpz_t(),E-h+1),"incidence binomial recurrence division");mpz_divexact_ui(q[i].get_mpz_t(),num.get_mpz_t(),E-h+1);}
    }
    Z err=a.k*a.S*binom(E-2*a.r,(E-2*a.r)/2);
    for(int i=0;i<a.m;i++){
        int deg=a.s(i)+a.s((i+a.m-1)%a.m);
        err+=a.r*binom(E-deg,(E-deg)/2);
    }
    err*=total;
    req(uncon[0]-err>uncon[1]&&uncon[2]-err>uncon[1],"incidence strict valley failure");
    Z norm=total*binom(E,E/2);Z errup=err*1000000000/norm+1;
    std::cout<<"Pure incidence graph order="<<N+E<<", normalized deletion upper="<<errup<<" / 10^9\n";
    for(int i=0;i<3;i++){
        Z lo=(uncon[i]-err)*1000000000/norm,hi=uncon[i]*1000000000/norm+1;
        std::cout<<iy[i]<<": ["<<lo<<","<<hi<<") / 10^9\n";
    }
    std::cout<<"PASS direct small graph enumeration, scalar trace, exact hub and pure-incidence strict valleys\n";
}catch(const std::exception&e){std::cerr<<e.what()<<"\n";return 1;}}
