// Exact modular factor certificate for ordinary record PGFs of rooted forests.
// C++17; optional OpenMP. All integer coefficients are exact for n <= 20.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <deque>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <string>
#include <unordered_map>
#include <utility>
#include <vector>
using U=uint32_t; using W=uint64_t; using Poly=std::vector<U>;
struct Hash {
    size_t operator()(const std::vector<U>& a) const noexcept {
        W h=0x9e3779b97f4a7c15ULL;
        for(U x:a) {h^=W(x)+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);}
        return size_t(h);
    }
};
struct Peel {U k,r;};
constexpr U EMPTY=UINT32_MAX;
constexpr int MAX_N=20;
struct Node {
    int n;
    std::vector<U> children;
    std::vector<Peel> peels;
    std::array<W,MAX_N+1> a{};
};
struct Census {
    std::vector<Node> nodes;
    std::unordered_map<std::vector<U>,U,Hash> ids;
    std::array<W,MAX_N+1> fac{};
    Census() {fac[0]=1;for(int n=1;n<=MAX_N;++n)fac[n]=n*fac[n-1];}
    void add(int n,const std::vector<U>& cs) {
        Node x; x.n=n; x.children=cs; x.peels.push_back({U(n),EMPTY});
        for(size_t i=0;i<cs.size();++i){
            for(auto p:nodes[cs[i]].peels){
                std::vector<U> ys=cs;
                if(p.r==EMPTY) ys.erase(ys.begin()+i);
                else {ys[i]=p.r;std::sort(ys.begin(),ys.end());}
                auto it=ids.find(ys);
                if(it==ids.end())throw std::runtime_error("Missing pruned tree");
                x.peels.push_back({p.k,it->second});
            }
        }
        if(x.peels.size()!=size_t(n))throw std::runtime_error("Wrong peel count");
        for(auto p:x.peels){
            W f=fac[n-1]/fac[n-p.k];
            if(p.r==EMPTY)x.a[1]+=f;
            else for(int j=1;j<=nodes[p.r].n;++j)x.a[j+1]+=f*nodes[p.r].a[j];
        }
        if(std::accumulate(x.a.begin(),x.a.end(),W(0))!=fac[n]||x.a[n]==0)
            throw std::runtime_error("Bad exact polynomial");
        U id=U(nodes.size());
        if(!ids.emplace(cs,id).second)throw std::runtime_error("Duplicate tree");
        nodes.push_back(std::move(x));
    }
    void forests(int n,int rem,U low,std::vector<U>& cs){
        if(!rem){add(n,cs);return;}
        for(U i=low;i<nodes.size();++i){
            int k=nodes[i].n;
            if(k>rem)break;
            cs.push_back(i);forests(n,rem-k,i,cs);cs.pop_back();
        }
    }
    void build(int bound){
        for(int n=1;n<=bound;++n){
            size_t old=nodes.size();std::vector<U> cs;forests(n,n-1,0,cs);
            std::cout<<"order "<<n<<" trees "<<nodes.size()-old<<" cumulative "<<nodes.size()<<std::endl;
        }
    }
    std::string desc(U id)const{
        std::string s="(";bool first=true;
        for(U c:nodes[id].children){if(!first)s+=",";first=false;s+=desc(c);}return s+")";
    }
};

template<U P> struct Field {
    static U add(U a,U b){return U((W(a)+b)%P);}
    static U sub(U a,U b){return a>=b?a-b:U(W(a)+P-b);}
    static U mul(U a,U b){return U(W(a)*b%P);}
    static U power(U a,W n){U r=1;while(n){if(n&1)r=mul(r,a);a=mul(a,a);n>>=1;}return r;}
    static U inv(U a){if(!a)throw std::runtime_error("inverse of zero");return power(a,P-2);}
    static void trim(Poly& a){while(!a.empty()&&!a.back())a.pop_back();}
    static int deg(const Poly& a){return int(a.size())-1;}
    static Poly monic(Poly a){if(a.empty())return a;U z=inv(a.back());for(U& x:a)x=mul(x,z);return a;}
    static Poly diff(Poly a,const Poly& b){a.resize(std::max(a.size(),b.size()),0);for(size_t i=0;i<b.size();++i)a[i]=sub(a[i],b[i]);trim(a);return a;}
    static std::pair<Poly,Poly> divrem(Poly a,const Poly& b){
        if(b.empty())throw std::runtime_error("zero divisor");
        if(a.size()<b.size())return {{},a};
        Poly q(a.size()-b.size()+1,0);U z=b.back()==1?1:inv(b.back());
        while(a.size()>=b.size()){
            size_t off=a.size()-b.size();U u=mul(a.back(),z);q[off]=u;
            for(size_t j=0;j+1<b.size();++j)a[off+j]=sub(a[off+j],mul(u,b[j]));
            a.pop_back();trim(a);
        }
        trim(q);return {std::move(q),std::move(a)};
    }
    static Poly rem(Poly a,const Poly& b){return divrem(std::move(a),b).second;}
    static Poly quotient(const Poly& a,const Poly& b){auto qr=divrem(a,b);if(!qr.second.empty())throw std::runtime_error("nonexact division");return qr.first;}
    static Poly gcd(Poly a,Poly b){while(!b.empty()){auto r=rem(std::move(a),b);a=std::move(b);b=std::move(r);}return monic(std::move(a));}
    static Poly prod(const Poly& a,const Poly& b){
        if(a.empty()||b.empty())return {};
        Poly c(a.size()+b.size()-1,0);
        for(size_t i=0;i<a.size();++i)for(size_t j=0;j<b.size();++j)c[i+j]=add(c[i+j],mul(a[i],b[j]));
        trim(c);return c;
    }
    // Monic modulus; use a fixed-size stack buffer for degree <= MAX_N.
    static Poly mulmod(const Poly& a,const Poly& b,const Poly& f){
        if(a.empty()||b.empty())return {};
        std::array<U,2*MAX_N+1> v{};
        for(size_t i=0;i<a.size();++i)for(size_t j=0;j<b.size();++j)v[i+j]=add(v[i+j],mul(a[i],b[j]));
        int d=deg(f),k=int(a.size()+b.size())-2;
        for(;k>=d;--k){U u=v[k];if(u)for(int j=0;j<d;++j)v[k-d+j]=sub(v[k-d+j],mul(u,f[j]));}
        Poly c(v.begin(),v.begin()+d);trim(c);return c;
    }
    static Poly powmod(Poly a,W n,const Poly& f){
        Poly r={1};if(deg(a)>=deg(f))a=rem(std::move(a),f);
        while(n){if(n&1)r=mulmod(r,a,f);n>>=1;if(n)a=mulmod(a,a,f);}return r;
    }
    static W next(W& x){x^=x<<13;x^=x>>7;x^=x<<17;return x;}
    static void equal_degree(const Poly& f,int d,std::vector<Poly>& out,W& rng){
        if(deg(f)==d){out.push_back(f);return;}
        if(deg(f)<d||deg(f)%d)throw std::runtime_error("bad equal-degree block");
        for(int attempt=0;attempt<256;++attempt){
            Poly a(deg(f));for(U& x:a)x=U(next(rng)%P);trim(a);
            Poly g=gcd(f,a);
            if(deg(g)==0){
                Poly b=powmod(a,(P-1)/2,f), z=b;
                for(int j=1;j<d;++j){b=powmod(b,P,f);z=mulmod(z,b,f);}
                g=gcd(f,diff(z,{1}));
            }
            if(deg(g)>0&&deg(g)<deg(f)){
                equal_degree(g,d,out,rng);equal_degree(quotient(f,g),d,out,rng);return;
            }
        }
        throw std::runtime_error("equal-degree split did not terminate");
    }
    static std::vector<Poly> factor(const Node& t,U id){
        Poly f(t.n+1);for(int j=0;j<=t.n;++j)f[j]=U(t.a[j]%P);
        if(f.back()==0)throw std::runtime_error("degree lost modulo prime");
        f=monic(std::move(f));
        Poly derivative(t.n);for(int j=1;j<=t.n;++j)derivative[j-1]=mul(U(j),f[j]);trim(derivative);
        f=quotient(f,gcd(f,derivative));const Poly original=f;
        Poly h={0,1};std::vector<Poly> out;W rng=0x1234abcd9876ef01ULL^(W(id)+1)*0x9e3779b97f4a7c15ULL;if(!rng)rng=1;
        for(int d=1;2*d<=deg(f);++d){
            h=powmod(h,P,f);Poly g=gcd(f,diff(h,{0,1}));
            if(deg(g)>0){equal_degree(g,d,out,rng);f=quotient(f,g);if(deg(f)<=0)break;h=rem(std::move(h),f);}
        }
        if(deg(f)>0)out.push_back(f);
        std::sort(out.begin(),out.end());if(std::adjacent_find(out.begin(),out.end())!=out.end())throw std::runtime_error("duplicate squarefree factor");
        Poly product={1};for(const Poly& g:out)product=prod(product,g);
        if(product!=original)throw std::runtime_error("factor product mismatch");
        return out;
    }
};
struct Incidence{U count=0,xor_id=0;};
// A private factor at any prime forces the tree's multiplicity difference to be zero.
// We only need presence, not exponents. A remaining core is inconclusive, not a collision.
template<U P> std::vector<U> peel(const Census& c,const std::vector<U>& input){
    for(U q=2;W(q)*q<=P;++q)if(P%q==0)throw std::runtime_error("modulus not prime");
    std::vector<std::vector<Poly>> factors(input.size());
    #pragma omp parallel for schedule(dynamic,256)
    for(long long i=0;i<(long long)input.size();++i)factors[i]=Field<P>::factor(c.nodes[input[i]],input[i]);
    std::unordered_map<Poly,U,Hash> ids;std::vector<Incidence> incid;
    std::vector<std::vector<U>> rows(input.size());
    for(U i=0;i<input.size();++i){
        for(Poly& f:factors[i]){
            auto [it,inserted]=ids.emplace(std::move(f),U(incid.size()));
            if(inserted)incid.emplace_back();U k=it->second;
            rows[i].push_back(k);++incid[k].count;incid[k].xor_id^=i;
        }
        std::vector<Poly>().swap(factors[i]);
    }
    std::vector<std::vector<Poly>>().swap(factors);
    std::deque<U> todo;for(U k=0;k<incid.size();++k)if(incid[k].count==1)todo.push_back(k);
    std::vector<uint8_t> alive(input.size(),1);
    while(!todo.empty()){
        U k=todo.front();todo.pop_front();if(incid[k].count!=1)continue;
        U i=incid[k].xor_id;if(!alive[i])throw std::runtime_error("bad incidence state");alive[i]=0;
        for(U j:rows[i]){if(!incid[j].count)throw std::runtime_error("negative count");--incid[j].count;incid[j].xor_id^=i;if(incid[j].count==1)todo.push_back(j);}
    }
    std::vector<U> core;for(U i=0;i<input.size();++i)if(alive[i])core.push_back(input[i]);
    std::cout<<"prime "<<P<<" input "<<input.size()<<" distinct factors "<<incid.size()<<" core "<<core.size()<<std::endl;
    return core;
}
int main(int argc,char** argv){
    int bound=argc>1?std::stoi(argv[1]):16;if(bound<1||bound>MAX_N)return 2;
    Census c;c.build(bound);
    std::vector<U> all(c.nodes.size());std::iota(all.begin(),all.end(),0);
    auto core=peel<65537>(c,all);
    if(!core.empty())core=peel<998244353>(c,core);
    if(!core.empty())core=peel<1000000007>(c,core);
    if(!core.empty()){
        for(U id:core){std::cout<<"UNRESOLVED "<<id<<" "<<c.desc(id)<<" coeffs";for(int j=0;j<=c.nodes[id].n;++j)std::cout<<" "<<c.nodes[id].a[j];std::cout<<"\n";}
        std::cout<<"INCONCLUSIVE remaining core "<<core.size()<<std::endl;return 3;
    }
    std::cout<<"CERTIFIED multiplicative independence through component order "<<bound<<std::endl;
}
