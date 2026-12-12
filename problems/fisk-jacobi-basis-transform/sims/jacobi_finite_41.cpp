// Exact integer coefficient certificate for finite-order ordinary Jacobi kernel.
// g++ -O3 -std=c++17 jacobi_finite_41.cpp -lgmpxx -lgmp -o jacobi41
// ./jacobi41 10
#include <gmpxx.h>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <queue>
#include <unordered_map>
#include <vector>
#include <algorithm>
#include <chrono>
#include <fstream>
using Z=mpz_class;
using Key=uint64_t;
using Poly=std::unordered_map<Key,Z>;
constexpr unsigned bits=10;
constexpr Key mask=(1u<<bits)-1;
constexpr Key X=1ull<<(3*bits), Y=1ull<<(2*bits), A=1ull<<bits,B=1;
constexpr std::array<Key,4> unit={X,Y,A,B};
std::array<unsigned,4> exps(Key e){return {unsigned(e>>(3*bits)),unsigned((e>>(2*bits))&mask),unsigned((e>>bits)&mask),unsigned(e&mask)};}
Key enc(const std::array<unsigned,4>& e){Key k=0;for(int i=0;i<4;i++){assert(e[i]<=mask);k+=e[i]*unit[i];}return k;}
std::array<unsigned,4> bounds(const Poly& p){std::array<unsigned,4> b={};for(auto& [e,c]:p){auto d=exps(e);for(int i=0;i<4;i++)b[i]=std::max(b[i],d[i]);}return b;}
void clean(Poly& p){for(auto it=p.begin();it!=p.end();){if(it->second==0)it=p.erase(it);else ++it;}}
void add(Poly& p,Key e,const Z& z,long c){if(!c||z==0)return;auto& v=p[e];if(c>0)mpz_addmul_ui(v.get_mpz_t(),z.get_mpz_t(),c);else mpz_submul_ui(v.get_mpz_t(),z.get_mpz_t(),-c);}
Key leading(const Poly& p){assert(!p.empty());Key k=0;for(auto& [e,c]:p){assert(c!=0);k=std::max(k,e);}return k;}
Poly divide(Poly h,const Poly& g){ // exact lexicographic division, including carry/borrow checks
    clean(h);const Key e0=leading(g);const Z& v0=g.at(e0);const auto e0d=exps(e0), gb=bounds(g);
    std::priority_queue<Key> pending;for(auto& [e,c]:h)pending.push(e);
    Poly q;q.reserve(h.size()/2);
    while(!pending.empty()){
        Key k=pending.top();pending.pop();auto it=h.find(k);if(it==h.end())continue;
        auto d=exps(k);for(int i=0;i<4;i++)assert(d[i]>=e0d[i]);
        Key delta=k-e0;auto dd=exps(delta);for(int i=0;i<4;i++)assert(dd[i]+gb[i]<=mask);
        assert(mpz_divisible_p(it->second.get_mpz_t(),v0.get_mpz_t()));Z c;mpz_divexact(c.get_mpz_t(),it->second.get_mpz_t(),v0.get_mpz_t());
        assert(c!=0&&q.emplace(delta,c).second);
        for(auto& [e,w]:g){Key j=e+delta;auto [f,newkey]=h.try_emplace(j,0);mpz_submul(f->second.get_mpz_t(),c.get_mpz_t(),w.get_mpz_t());if(f->second==0)h.erase(f);else if(newkey)pending.push(j);}
        assert(!h.count(k));
    }
    assert(h.empty());return q;
}
struct Term{Key e;const Z* v;long i,j,d;};
Poly next(const Poly& p,const Poly& prev,int n){
    auto b=bounds(p);for(int i=0;i<4;i++)assert(2*b[i]+2<=mask);
    std::vector<Term> terms;for(auto& [e,v]:p){auto d=exps(e);terms.push_back({e,&v,long(d[0]),long(d[1]),long(d[0]+d[1])});}
    Poly h;h.reserve(p.size()*8);Z z;long C=2*n+4*n*(n-1);
    for(size_t i=0;i<terms.size();i++){
        auto& f=terms[i];mpz_mul(z.get_mpz_t(),f.v->get_mpz_t(),f.v->get_mpz_t());
        add(h,2*f.e,z,C-2*f.d);add(h,2*f.e+X+A,z,n);add(h,2*f.e+Y+B,z,n);
        for(size_t j=0;j<i;j++){
            auto& g=terms[j];Key e=f.e+g.e;long diff=f.d-g.d;
            mpz_mul(z.get_mpz_t(),f.v->get_mpz_t(),g.v->get_mpz_t());
            add(h,e,z,2*C-2*(f.d+g.d)+diff*diff);add(h,e+X+A,z,2*n);add(h,e+Y+B,z,2*n);
            add(h,e+2*X,z,-(f.i-g.i)*diff);add(h,e+2*Y,z,-(f.j-g.j)*diff);
        }
    }
    return divide(std::move(h),prev);
}
Poly subst(const Poly& p,int v,long offset,long scale){
    auto max=bounds(p)[v];std::vector<std::vector<std::pair<unsigned,Z>>> factors(max+1);
    for(unsigned n=0;n<=max;n++)for(unsigned j=0;j<=n;j++){
        if(!scale&&j)continue;if(!offset&&j!=n)continue;
        Z c,u,w;mpz_bin_uiui(c.get_mpz_t(),n,j);mpz_ui_pow_ui(u.get_mpz_t(),std::labs(offset),n-j);mpz_ui_pow_ui(w.get_mpz_t(),std::labs(scale),j);
        c*=u*w;if((offset<0&&((n-j)&1))!=(scale<0&&(j&1)))c=-c;
        if(c!=0)factors[n].emplace_back(j,std::move(c));
    }
    Poly out;out.reserve(p.size()*2);
    for(auto& [e,c]:p){unsigned n=exps(e)[v];Key base=e-n*unit[v];for(auto& [j,w]:factors[n]){auto& a=out[base+j*unit[v]];mpz_addmul(a.get_mpz_t(),c.get_mpz_t(),w.get_mpz_t());}}
    clean(out);return out;
}
void require_positive(const Poly& p,int sign){for(auto& [e,c]:p)if((sign>0&&c<=0)||(sign<0&&c>=0)){auto x=exps(e);std::cerr<<"Wrong sign: "<<x[0]<<","<<x[1]<<","<<x[2]<<","<<x[3]<<" coefficient="<<c<<"\n";std::abort();}}
void check(const Poly& p,int n){
    for(auto& [e,c]:p){auto d=exps(e);assert(p.at(enc({d[1],d[0],d[3],d[2]}))==c);}
    size_t pc=0;int t=n-2;
    for(int a=0;a<=t;a++){auto p1=subst(p,2,a,a==t);for(int b=0;b<=t;b++){
        auto p2=subst(p1,3,b,b==t);require_positive(p2,1);assert(p2.at(0)>0);pc+=p2.size();}}
    auto neg=subst(subst(subst(p,2,-2*(n-1),-1),3,-2*(n-1),-1),0,1,1);
    int sig=(n*(n-1)/2)%2?-1:1;require_positive(neg,sig);Z strict=neg.at(Y)*sig;assert(strict>0);
    std::cout<<"order="<<n<<" terms="<<p.size()<<" positive_cells_coeffs="<<pc<<" negative_cell_coeffs="<<neg.size()<<" strict_Y="<<strict<<std::endl;
}
int main(int argc,char** argv){int max=argc>1?std::stoi(argv[1]):10;assert(max>=2&&max<=15);Poly r={{0,1}},p={{0,2},{X+A,1},{Y+B,1}};check(p,2);
    for(int n=2;n<max;n++){auto start=std::chrono::steady_clock::now();Poly q=next(p,r,n);std::cout<<"computed order="<<n+1<<" terms="<<q.size()<<" elapsed="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count()<<std::endl;check(q,n+1);std::cout<<"certified elapsed="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count()<<std::endl;
        if(argc>2){std::ofstream o(std::string(argv[2])+std::to_string(n+1)+".txt");std::vector<Key> keys;for(auto& [e,c]:q)keys.push_back(e);std::sort(keys.begin(),keys.end());for(Key k:keys){auto d=exps(k);o<<"("<<d[0]<<", "<<d[1]<<", "<<d[2]<<", "<<d[3]<<"):"<<q.at(k)<<"\n";}}
        r=std::move(p);p=std::move(q);}
}
