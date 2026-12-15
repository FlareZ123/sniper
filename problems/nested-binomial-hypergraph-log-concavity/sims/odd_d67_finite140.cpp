// Exact dyadic sign grids and small primitive-integer Sturm fallback.
// Floating point proposes nodes only; sign, ordering and counts are exact.
#include <gmpxx.h>
#include <vector>
#include <iostream>
#include <cassert>
#include <cstdlib>
#include <cmath>
#include <algorithm>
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

static constexpr unsigned QB=32, FB=128;
static constexpr unsigned long Q=1UL<<QB;
struct Pair {P plus,minus; unsigned s;};
Pair coefficients(unsigned t,unsigned d){
    unsigned E=t*(d-1),D=t*d,K=E/2;
    P plus(E+1),minus(E+1),p(K+1),m(K+1),bin(K+1);
    unsigned s=0;while(choose(t+s,t)<d)++s;
    for(unsigned n=0;n<=K;++n){Z B=choose(t+n,t),Bp=B+d-1;mpz_bin_ui(p[n].get_mpz_t(),Bp.get_mpz_t(),d);mpz_bin_ui(m[n].get_mpz_t(),B.get_mpz_t(),d);bin[n]=choose(D+1,n);}
    for(unsigned k=0;k<=K;++k){Z a=0,b=0;for(unsigned j=0;j<=k;++j){if(j%2){a-=bin[j]*p[k-j];b-=bin[j]*m[k-j];}else{a+=bin[j]*p[k-j];b+=bin[j]*m[k-j];}}
        plus[k]=minus[E-k]=a;minus[k]=plus[E-k]=b;
        if(2*k==E)assert(a==b);
    }
    assert(plus[0]==1&&minus[E]==1&&plus[E-s]>0&&minus[s]>0);
    for(unsigned k=0;k<s;++k)assert(minus[k]==0&&plus[E-k]==0);
    trim(plus);assert(plus.size()==E-s+1);
    for(const auto&z:plus)assert(z>0);
    assert(2*plus[2]>plus[1]*plus[1]);
    return {plus,minus,s};
}
int sign_at(const P& h,unsigned long q,unsigned d){
    assert(q>0&&q<=Q);Z v=0,b(q);mpz_pow_ui(b.get_mpz_t(),b.get_mpz_t(),d);b=-b;
    for(auto it=h.rbegin();it!=h.rend();++it){v*=b;mpz_fdiv_q_2exp(v.get_mpz_t(),v.get_mpz_t(),d*QB);v+=(*it)<<FB;}
    if(v>Z(h.size()))return 1;if(v<-Z(h.size()))return -1;return 0;
}
bool grid(const P& h,unsigned t,unsigned d,unsigned first){
    unsigned E=t*(d-1),K=E/2;unsigned long prev=0;
    long double pi=acosl(-1.L),alpha=pi/d;
    for(unsigned j=first;j<=K;++j){int want=j%2?-1:1;unsigned long q=0;
        if(j*2==E){if(sign_at(h,Q,d)==want)q=Q;}
        else for(int k=0;k<=128;++k){int off=k==0?0:((k+1)/2)*(k%2?-1:1);long double phase=j+off/128.L;
            if(j==first&&k==0&&h[0]==0)phase=j-.75L;
            long double beta=(phase+(d-1)/(2.L*d))*pi/(d*t+1);
            unsigned long c=llroundl(Q*sinl(beta)/sinl(alpha+beta));
            if(prev<c&&c<Q&&sign_at(h,c,d)==want){q=c;break;}}
        if(!q)return false;assert(prev<q&&q<=Q);prev=q;
    }
    return true;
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
int main(int argc,char**argv){
 unsigned d=argc>1?std::atoi(argv[1]):6,lo=argc>2?std::atoi(argv[2]):3,hi=argc>3?std::atoi(argv[3]):(d==6?509:765);
 unsigned stride=argc>4?std::atoi(argv[4]):2;
 assert((d==6||d==7)&&lo>=3&&lo%2&&hi%2&&lo<=hi&&stride>=2&&stride%2==0);unsigned ngrid=0,nsturm=0;
 for(unsigned t=lo;t<=hi;t+=stride){auto h=coefficients(t,d);unsigned E=t*(d-1),N=E-h.s;bool a=grid(h.plus,t,d,2),b=grid(h.minus,t,d,h.s);
   if(a&&b){assert(t>=5);++ngrid;std::cout<<"PASS d="<<d<<" t="<<t<<" nonreal=2 grid"<<std::endl;}
   else{std::cerr<<"STURM FALLBACK d="<<d<<" t="<<t<<" rising="<<a<<" falling="<<b<<std::endl;assert(t<=61);auto [real,squarefree]=sturm(h.plus);assert(squarefree&&N-real==(t==3?4:2));++nsturm;std::cout<<"PASS d="<<d<<" t="<<t<<" nonreal="<<N-real<<" sturm"<<std::endl;}
 }
 assert(ngrid+nsturm==(hi-lo)/stride+1);
 std::cout<<"PASS d="<<d<<" grid="<<ngrid<<" sturm="<<nsturm<<std::endl;
}
