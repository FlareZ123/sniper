#include <gmpxx.h>
#include <iostream>
#include <vector>
#include <cassert>
#include <cstdlib>
using Z=mpz_class;
using Poly=std::vector<Z>;
void trim(Poly& p){while(!p.empty()&&p.back()==0)p.pop_back();}
int sg(const Z&z){return mpz_sgn(z.get_mpz_t());}
void primitive(Poly& p){
    Z g=0;
    for(auto &z:p){mpz_gcd(g.get_mpz_t(),g.get_mpz_t(),z.get_mpz_t());if(g==1)return;}
    if(g>1)for(auto &z:p)mpz_divexact(z.get_mpz_t(),z.get_mpz_t(),g.get_mpz_t());
}
Z eval(const Poly&p,long x){Z y=0;for(int i=(int)p.size()-1;i>=0;--i)y=y*x+p[i];return y;}
Poly deriv(const Poly&p){Poly q;for(size_t i=1;i<p.size();++i)q.push_back(p[i]*i);return q;}
Poly minus_rem(Poly a,const Poly&b){
    assert(!b.empty());const Z lead=abs(b.back());const int sign=sg(b.back());
    while(a.size()>=b.size()){
        int k=(int)(a.size()-b.size());Z c=a.back()*sign;
        for(auto &x:a)x*=lead;
        for(size_t j=0;j<b.size();++j)a[j+k]-=c*b[j];
        trim(a);
    }
    for(auto &x:a)x=-x;primitive(a);return a;
}
int count_variations(const std::vector<int>&s){int v=0,prev=0;for(int x:s)if(x){if(prev&&prev!=x)++v;prev=x;}return v;}
std::pair<int,int> sturm(const Poly&p){
    if(p.size()<2)return{0,0};
    Poly a=p,b=deriv(p);primitive(a);primitive(b);
    std::vector<int> inf,right;
    auto push=[&](const Poly&q){inf.push_back(sg(q.back())*((q.size()-1)%2?-1:1));right.push_back(sg(eval(q,-2)));};
    push(a);push(b);
    while(!b.empty()){
        Poly c=minus_rem(a,b);if(c.empty())break;
        push(c);a=std::move(b);b=std::move(c);
    }
    return {count_variations(inf)-count_variations(right),(int)b.size()-1};
}
std::vector<Z> hcoeff(unsigned t,unsigned d){
    unsigned E=t*(d-1),N=t*d+1;
    std::vector<Z> p(E+1),C(E+1),h(E+1);
    for(unsigned n=0;n<=E;n++){
        Z B;mpz_bin_uiui(B.get_mpz_t(),n+t,t);mpz_bin_ui(p[n].get_mpz_t(),B.get_mpz_t(),d);
        mpz_bin_uiui(C[n].get_mpz_t(),N,n);
    }
    for(unsigned k=0;k<=E/2;k++){
        Z x=0;
        for(unsigned j=0;j<=k;j++){if(j%2)x-=C[j]*p[k-j];else x+=C[j]*p[k-j];}
        h[k]=h[E-k]=x;
    }
    return h;
}
Poly reciprocal_reduce(const std::vector<Z>&h){
    assert((h.size()-1)%2==0);size_t b=(h.size()-1)/2;
    Poly r={h[b]},a={2},c={0,1};
    for(size_t i=1;i<=b;i++){
        if(h[b+i]!=0){if(r.size()<c.size())r.resize(c.size());for(size_t j=0;j<c.size();j++)r[j]+=h[b+i]*c[j];}
        Poly next(c.size()+1);
        for(size_t j=0;j<c.size();j++)next[j+1]=c[j];
        for(size_t j=0;j<a.size();j++)next[j]-=a[j];
        a=std::move(c);c=std::move(next);
    }
    trim(r);primitive(r);return r;
}
int main(int argc,char**argv){
    unsigned tmax=argc>1?atoi(argv[1]):16,dmax=argc>2?atoi(argv[2]):8;
    unsigned tmin=argc>3?atoi(argv[3]):4,dmin=argc>4?atoi(argv[4]):2;
    unsigned checked=0,nonreal=0;
    for(unsigned t=tmin;t<=tmax;t+=2)for(unsigned d=dmin;d<=dmax;d++){
        auto h=hcoeff(t,d);auto r=reciprocal_reduce(h);
        int deg=(int)r.size()-1;auto [num,gdeg]=sturm(r);bool end=eval(r,-2)==0;
        bool rr=(num==deg&&gdeg==0&&!end);
        if(!rr)nonreal++;
        std::cout<<t<<" "<<d<<" deg "<<deg<<" roots (-inf,-2] "<<num<<" gcddeg "<<gdeg<<" endpoint "<<end<<" "<<(rr?"RR-simple":"not RR-simple")<<std::endl;
        checked++;
    }
    std::cout<<"TOTAL "<<checked<<" non-RR-simple "<<nonreal<<std::endl;
}
