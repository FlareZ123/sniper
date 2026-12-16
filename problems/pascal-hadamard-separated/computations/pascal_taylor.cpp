// Rigorous dyadic Taylor models for solid fractional Pascal minors.
// g++ -O3 -std=c++17 pascal_taylor.cpp -lgmpxx -lgmp -o pascal_taylor
// Usage: ./pascal_taylor K degree bits panels panel [M]
#include <gmpxx.h>
#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <stdexcept>
#include <vector>
using Z=mpz_class;
using Poly=std::vector<Z>;
unsigned DEG,BITS,H;
Z S;
static inline Z ab(const Z& x){return x>=0?x:-x;}
static inline Z ceildiv(const Z& n,const Z& d){assert(n>=0 && d>0);Z z;mpz_cdiv_q(z.get_mpz_t(),n.get_mpz_t(),d.get_mpz_t());return z;}
static inline Z floorpow2(const Z& n,unsigned b){Z z;mpz_tdiv_q_2exp(z.get_mpz_t(),n.get_mpz_t(),b);return z;}
static inline Z powz(const Z& x,unsigned n){Z z;mpz_pow_ui(z.get_mpz_t(),x.get_mpz_t(),n);return z;}
static inline Z norm(const Poly& x){Z s=0;for(auto& a:x)s+=ab(a);return s;}
static inline unsigned used(const Poly& a){unsigned n=a.size();while(n>1&&a[n-1]==0)--n;return n;}
// Signed base-2^b packing, radix b is a multiple of 64. Carry -1
// represents the borrowing needed to store a negative coefficient.
static Z pack(const Poly& a,unsigned n,unsigned b,const Z& base){
    const unsigned w=b/64;
    std::vector<uint64_t> out((size_t)n*w);
    bool borrow=false; Z d;
    for(unsigned i=0;i<n;++i){
        d=a[i];if(borrow)d-=1;
        borrow=d<0;if(borrow)d+=base;
        size_t count=0;mpz_export(out.data()+(size_t)i*w,&count,-1,8,0,0,d.get_mpz_t());
        if(count>w)throw std::runtime_error("packing overflow");
    }
    Z z;mpz_import(z.get_mpz_t(),out.size(),-1,8,0,0,out.data());
    if(borrow)z-=(Z(1)<<(b*n));
    return z;
}
// Exact convolution. The radix is larger than twice the largest possible
// absolute coefficient, from max coefficient bit lengths and number of terms.
static Poly conv(const Poly& a,const Poly& b,unsigned cap=0){
    unsigned na=used(a),nb=used(b);unsigned full=na+nb-1;
    unsigned n=cap?std::min(cap,full):full;
    Poly out(n);
    if(na==1){for(unsigned i=0;i<n;i++)out[i]=a[0]*b[i];return out;}
    if(nb==1){for(unsigned i=0;i<n;i++)out[i]=b[0]*a[i];return out;}
    // Direct convolution is cheaper for very short vectors.
    if(std::min(na,nb)<=3){for(unsigned i=0;i<na;i++)for(unsigned j=0;j<nb&&i+j<n;j++)out[i+j]+=a[i]*b[j];return out;}
    unsigned ma=1,mb=1;for(unsigned i=0;i<na;++i)ma=std::max(ma,(unsigned)mpz_sizeinbase(a[i].get_mpz_t(),2));
    for(unsigned i=0;i<nb;++i)mb=std::max(mb,(unsigned)mpz_sizeinbase(b[i].get_mpz_t(),2));
    unsigned cnt=std::min(na,nb),lg=0;while((1u<<lg)<cnt)++lg;
    unsigned radix=(ma+mb+lg+2+63)/64*64,w=radix/64;
    Z base=Z(1)<<radix,half=base/2;
    Z p=pack(a,na,radix,base)*pack(b,nb,radix,base);
    int sign=sgn(p);if(!sign)return out;if(sign<0)p=-p;
    std::vector<uint64_t> words((size_t)full*w);size_t written=0;
    if(mpz_sizeinbase(p.get_mpz_t(),2)>(size_t)full*radix)throw std::runtime_error("packed product overflow");
    mpz_export(words.data(),&written,-1,8,0,0,p.get_mpz_t());
    bool carry=false;Z d;
    for(unsigned i=0;i<n;i++){
        mpz_import(d.get_mpz_t(),w,-1,8,0,0,words.data()+(size_t)i*w);
        if(carry)d+=1;carry=d>=half;if(carry)d-=base;
        out[i]=sign>0?d:-d;
    }
    if(n==full&&carry)throw std::runtime_error("nonzero terminal carry");
    return out;
}
static Poly approxmul(const Poly&a,const Poly&b,unsigned n){
    auto z=conv(a,b,n);z.resize(n);for(auto& x:z)x=floorpow2(x,BITS);return z;
}
struct Ball{
    Poly p;
    Z err, mass;
    Ball():p(DEG+1),err(0),mass(0){}
    Ball(Poly q,Z e):p(std::move(q)),err(std::move(e)){p.resize(DEG+1);mass=norm(p);}
    Z lower()const{return ab(p[0])-(mass-ab(p[0]))-err;}
    bool positive()const{return p[0]>0 && lower()>0;}
};
static Ball one(){Poly p(DEG+1);p[0]=S;return Ball(std::move(p),0);}
static Ball complement(const Ball& a){Poly p=a.p;for(auto& x:p)x=-x;p[0]+=S;return Ball(std::move(p),a.err);}
static Ball mul(const Ball&a,const Ball&b){
    auto c=conv(a.p,b.p);Z extra=a.mass*b.err+b.mass*a.err+a.err*b.err;
    for(unsigned i=DEG+1;i<c.size();i++)extra+=ab(c[i]);
    c.resize(DEG+1);unsigned round=0;
    for(auto& x:c){if(!mpz_divisible_2exp_p(x.get_mpz_t(),BITS))++round;x=floorpow2(x,BITS);}
    Z err=ceildiv(extra,S)+round;
    return Ball(std::move(c),std::move(err));
}
// Approximate inverse by Newton doubling, then validate quotient by full
// residual, not by assumptions about Newton accuracy.
static Ball divide(const Ball&a,const Ball&b){
    Z low=b.lower();if(low<=0)throw std::runtime_error("denominator not separated from zero");
    Poly v(1);v[0]=S*S/b.p[0];
    unsigned n=1;
    while(n<DEG+1){
        unsigned nn=std::min(2*n,DEG+1);
        Poly bp(b.p.begin(),b.p.begin()+nn);
        auto u=approxmul(bp,v,nn);for(auto&x:u)x=-x;u[0]+=2*S;
        v=approxmul(v,u,nn);n=nn;
    }
    Poly q=approxmul(a.p,v,DEG+1);
    auto c=conv(b.p,q);c.resize(std::max((unsigned)c.size(),DEG+1));
    Z residual=0;for(unsigned i=0;i<c.size();i++){
        if(i<=DEG)c[i]-=a.p[i]*S;
        residual+=ab(c[i]);
    }
    Z error=ceildiv(residual+a.err*S+b.err*norm(q),low);
    return Ball(std::move(q),std::move(error));
}
// q_1(m)= (m/(m+1))^(a/H + t/H), |t|<=1, H=2*panels.
// Its constant coefficient is bounded using exact integer H-th root; log
// coefficient uses positive atanh series with exact integer floors.
static Ball initial(unsigned m,unsigned a){
    Z mpa=powz(Z(m),a),mp1a=powz(Z(m+1),a),N=(mpa<<(BITS*H))/mp1a;
    Z root;mpz_root(root.get_mpz_t(),N.get_mpz_t(),H);
    Z vv=2*m+1,vv2=vv*vv,vpow=vv,x=0;unsigned terms=0;
    for(unsigned j=0;;j++){
        Z term=(2*S)/(H*(2*j+1)*vpow);
        if(term==0)break;
        x+=term;terms++;vpow*=vv2;
    }
    // x/S approximates log((m+1)/m)/H from below, with error <=(terms+2)/S.
    // Each omitted term <=1/S, geometric tail ratio <=1/9; floors cost <1/S each.
    Poly p(DEG+1);p[0]=root;
    for(unsigned j=1;j<=DEG;j++)p[j]=-((p[j-1]*x)/(S*j));
    Z fac;mpz_fac_ui(fac.get_mpz_t(),DEG+1);
    Z tail=ceildiv(2*S,powz(Z(H),DEG+1)*fac);
    // exp(|x|)<2, const root error <=1/S, log error <=(terms+2)/S,
    // coefficient-recursion error <=2/S per retained positive-order coefficient.
    Z err=tail+2+2*(terms+2)+2*DEG;
    return Ball(std::move(p),std::move(err));
}
int main(int argc,char** argv){
    if(argc<6||argc>7){std::cerr<<"usage K degree bits panels panel [M]\n";return 1;}
    unsigned K=atoi(argv[1]);DEG=atoi(argv[2]);BITS=atoi(argv[3]);unsigned panels=atoi(argv[4]),panel=atoi(argv[5]);H=2*panels;S=Z(1)<<BITS;
    if(K<2||K>100||DEG<2||DEG>200||BITS<64||BITS>4096||panels<1||panels>64||panel>=panels)return 1;
    unsigned M=argc==7?atoi(argv[6]):6*(K-1)*(K-1)+K-2;
    if(M<K+1||M>100000)return 1;
    unsigned a=H+2*panel+1;
    std::vector<Ball> qprev(M+1),q(M+1),p(M+1),next(M+1);
    auto start=std::chrono::steady_clock::now();
    Ball I=one();
    for(unsigned m=1;m<=M;m++){qprev[m]=I;q[m]=initial(m,a);p[m]=complement(q[m]);if(!q[m].positive()||!p[m].positive()){std::cerr<<"initial failure m="<<m<<"\n";return 2;}}
    unsigned long long cells=M;
    for(unsigned k=1;k+1<K;k++){
        Z minlow=S,maxerr=0;
        for(unsigned m=k+1;m<=M-k;m++){
            try{
                auto numer=mul(mul(q[m],q[m]),mul(p[m-1],p[m+1]));
                auto denom=mul(qprev[m],mul(p[m],p[m]));
                next[m]=divide(numer,denom);
                auto pp=complement(next[m]);
                Z l=pp.lower();if(l<minlow)minlow=l;
                if(next[m].err>maxerr)maxerr=next[m].err;
                if(!next[m].positive()||!pp.positive()){
                    std::cerr<<"sign failure panel="<<panel<<" k="<<k+1<<" m="<<m<<" q0="<<next[m].p[0].get_d()/S.get_d()<<" err="<<next[m].err.get_d()/S.get_d()<<" p_lower="<<l.get_d()/S.get_d()<<"\n";return 3;
                }
                cells++;
            }catch(std::exception&e){std::cerr<<"failure panel="<<panel<<" k="<<k+1<<" m="<<m<<" "<<e.what()<<"\n";return 4;}
        }
        qprev.swap(q);q.swap(next);
        for(unsigned m=k+1;m<=M-k;m++)p[m]=complement(q[m]);
        double elapsed=std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count();
        std::cerr<<"panel="<<panel<<" k="<<k+1<<" range="<<k+1<<".."<<M-k<<" minlower="<<minlow.get_d()/S.get_d()<<" maxerr="<<maxerr.get_d()/S.get_d()<<" elapsed="<<elapsed<<"\n";
    }
    std::cout<<"PASS K="<<K<<" degree="<<DEG<<" bits="<<BITS<<" panels="<<panels<<" panel="<<panel<<" M="<<M<<" cells="<<cells<<"\n";
}
