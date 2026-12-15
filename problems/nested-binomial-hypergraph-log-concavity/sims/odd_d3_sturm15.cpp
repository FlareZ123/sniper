// Exact primitive-integer Sturm count for all odd d=3 residuals.
// No floating point, roots or reciprocal reduction assumed.
#include <gmpxx.h>
#include <vector>
#include <iostream>
#include <cassert>
#include <cstdlib>
using Z=mpz_class;
using P=std::vector<Z>;

Z choose(unsigned n,unsigned k){Z z;mpz_bin_uiui(z.get_mpz_t(),n,k);return z;}
void trim(P& p){while(!p.empty()&&p.back()==0)p.pop_back();}
void primitive(P& p){trim(p);if(p.empty())return;Z g=0;for(auto &z:p){mpz_gcd(g.get_mpz_t(),g.get_mpz_t(),z.get_mpz_t());if(g==1)return;}assert(g>0);if(g!=1)for(auto &z:p)z/=g;}
P negative_remainder(P a,const P& b){
    assert(!b.empty());const Z lead=b.back(),scale=abs(lead);const int sign=sgn(lead);
    // Each elimination is positive scaling followed by subtraction of a multiple
    // of b, and primitive normalization divides by a positive content.
    while(a.size()>=b.size()){
        const size_t gap=a.size()-b.size();Z c=sign*a.back();
        for(auto &z:a)z*=scale;
        for(size_t j=0;j<b.size();++j)a[gap+j]-=c*b[j];
        primitive(a);
    }
    for(auto &z:a)z=-z;
    return a;
}
P rising(unsigned t){
    unsigned D=3*t,E=2*t;P h(E+1),p(E+1);std::vector<Z> bin(E+1);
    for(unsigned n=0;n<=E;++n){Z B=choose(t+n,t);p[n]=B*(B+1)*(B+2)/6;bin[n]=choose(D+1,n);}
    for(unsigned k=0;k<=E;++k)for(unsigned j=0;j<=k;++j){if(j%2)h[k]-=bin[j]*p[k-j];else h[k]+=bin[j]*p[k-j];}
    assert(h[E]==0&&h[E-1]>0&&h[0]==1);trim(h);for(auto &z:h)assert(z>0);return h;
}
unsigned variations(const std::vector<int>& signs){unsigned n=0;int last=0;for(int s:signs)if(s!=0){if(last!=0&&s!=last)++n;last=s;}return n;}
std::pair<unsigned,bool> sturm(P a){
    P b(a.size()-1);for(size_t i=1;i<a.size();++i)b[i-1]=a[i]*i;
    std::vector<int> neginf,zero;
    auto add=[&](const P&p){neginf.push_back(sgn(p.back())*((p.size()-1)%2?-1:1));zero.push_back(sgn(p.front()));};
    primitive(a);primitive(b);add(a);add(b);
    while(b.size()>1){P c=negative_remainder(a,b);if(c.empty())break;assert(c.size()<b.size());add(c);a=std::move(b);b=std::move(c);}
    unsigned v0=variations(zero),vmin=variations(neginf);assert(vmin>=v0);
    return {vmin-v0,b.size()==1};
}
int main(int argc,char**argv){unsigned lo=3,hi=61;if(argc==3){lo=std::atoi(argv[1]);hi=std::atoi(argv[2]);}assert(lo>=3&&lo%2&&hi%2&&hi>=lo);unsigned cases=0;for(unsigned t=lo;t<=hi;t+=2){auto h=rising(t);auto [real,squarefree]=sturm(h);assert(squarefree);unsigned nonreal=(h.size()-1)-real;assert(nonreal==(t<=7?4u:2u));std::cout<<"t="<<t<<" degree="<<h.size()-1<<" negative="<<real<<" nonreal="<<nonreal<<" squarefree=1"<<std::endl;++cases;}std::cout<<"PASS "<<cases<<" exact odd d=3 residuals"<<std::endl;}
