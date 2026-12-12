// Rigorous finite-range certificate for A12's unscaled even zigzag quarter cap.
// g++ -O3 -std=c++17 QuarterInterval12.cpp -lgmpxx -lgmp
// All decisions are outward-rounded dyadic integer comparisons, no floating point.
#include <gmpxx.h>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using U=uint64_t; using W=__uint128_t; using Z=mpz_class;
constexpr int B=62; constexpr U UNIT=U(1)<<B;
static_assert(sizeof(unsigned long)>=8 && sizeof(int)>=4);
struct D { U s=0; int e=0; }; // value s*2^e; s=0 or 2^(B-1)<=s<2^B
int bits(U v){return v?64-__builtin_clzll(v):0;}
int bits(W v){U h=U(v>>64);return h?64+bits(h):bits(U(v));}
D norm(W s,int e,bool up){
    if(!s)return {};
    int k=bits(s)-B;
    if(k>0){W q=s>>k; if(up && (q<<k)!=s)++q; s=q;e+=k;}
    else if(k<0){s<<=-k;e+=k;}
    if(s==UNIT){s>>=1;++e;}
    assert(s>=(UNIT>>1)&&s<UNIT);
    assert(-10000000<=e&&e<=10000000); // keeps every later signed exponent operation in range
    return {U(s),e};
}
D integer(U a){assert(a<UNIT);return norm(a,0,false);}
int cmp(D a,D b){
    if(!a.s||!b.s)return a.s?1:(b.s?-1:0);
    if(a.e!=b.e)return a.e>b.e?1:-1;
    return a.s>b.s?1:(a.s<b.s?-1:0);
}
U shr(U s,int k,bool up){
    assert(k>=0); if(!k)return s;
    if(k>=64)return up&&s?1:0;
    U q=s>>k;return q+(up && (q<<k)!=s);
}
D add(D a,D b,bool up){
    if(!a.s)return b;if(!b.s)return a;
    if(a.e<b.e)std::swap(a,b);
    return norm(W(a.s)+shr(b.s,a.e-b.e,up),a.e,up);
}
// max(a-b,0), outward rounded.
D sub(D a,D b,bool up){
    if(!b.s)return a;if(cmp(a,b)<=0)return {};
    U bs=shr(b.s,a.e-b.e,!up);
    return norm(a.s-bs,a.e,up);
}
D mul(D a,D b,bool up){return norm(W(a.s)*b.s,a.e+b.e,up);}
D scale(D a,U n,bool up){return norm(W(a.s)*n,a.e,up);}
D divd(D a,D b,bool up){
    assert(b.s);if(!a.s)return {};
    W n=W(a.s)<<B,q=n/b.s;
    if(up && q*b.s!=n)++q;
    return norm(q,a.e-b.e-B,up);
}
struct I {D lo,hi;};
I point(U n){D x=integer(n);return {x,x};}
I ia(I a,I b){return {add(a.lo,b.lo,false),add(a.hi,b.hi,true)};}
I is(I a,I b){return {sub(a.lo,b.hi,false),sub(a.hi,b.lo,true)};}
I im(I a,I b){return {mul(a.lo,b.lo,false),mul(a.hi,b.hi,true)};}
I id(I a,I b){return {divd(a.lo,b.hi,false),divd(a.hi,b.lo,true)};}
I isc(I a,U n){return {scale(a.lo,n,false),scale(a.hi,n,true)};}
I ratio(U n,U d){return id(point(n),point(d));}
I ipow(I a,int n){I r=point(1);while(n){if(n&1)r=im(r,a);n>>=1;if(n)a=im(a,a);}return r;}
I intersect(I a,I b){I r={cmp(a.lo,b.lo)>=0?a.lo:b.lo,cmp(a.hi,b.hi)<=0?a.hi:b.hi};assert(cmp(r.lo,r.hi)<=0);return r;}
I fromZ(const Z&z){
    assert(z>=0);if(z==0)return point(0);
    int k=int(mpz_sizeinbase(z.get_mpz_t(),2))-B;
    if(k<=0)return point(z.get_ui());
    Z q;mpz_tdiv_q_2exp(q.get_mpz_t(),z.get_mpz_t(),k);U u=q.get_ui();
    return {norm(u,k,false),norm(W(u)+(!mpz_divisible_2exp_p(z.get_mpz_t(),k)),k,true)};
}
// 32-term alternating arctan series: even number of terms is a lower sum,
// the next term gives an upper sum. Machin's identity supplies pi.
I atan_inv(U q){
    I p=ratio(1,q),s=point(0),v=ratio(1,q*q);
    for(int k=0;k<32;++k){I term=id(p,point(2*k+1));s=(k&1)?is(s,term):ia(s,term);p=im(p,v);}
    I hi=ia(s,id(p,point(65)));return {s.lo,hi.hi};
}
std::vector<I> euler_ratios(int M){
    std::vector<Z>E(33);E[0]=1;
    for(int m=1;m<=32;++m){Z b=1,s=0;for(int j=0;j<m;++j){if((m-j)&1)s+=b*E[j];else s-=b*E[j];b*=static_cast<U>(2*m-2*j)*(2*m-2*j-1);unsigned long d=static_cast<U>(2*j+1)*(2*j+2);assert(mpz_divisible_ui_p(b.get_mpz_t(),d));mpz_divexact_ui(b.get_mpz_t(),b.get_mpz_t(),d);}assert(s>0);E[m]=s;}
    I pi=is(isc(atan_inv(5),16),isc(atan_inv(239),4));assert(pi.lo.s);
    I p2=im(pi,pi);I one=point(1);I eps=ratio(1,U(1)<<60);I bet={is(one,eps).lo,ia(one,eps).hi};
    // For j>=32, 3^(2j+1)>2^100, so the exact beta ratio lies inside 1 +/- 2^-60.
    std::vector<I> R(M);for(int j=0;j<M;++j){if(j<32)R[j]=id(fromZ(E[j+1]),fromZ(E[j]));else R[j]=im(id(point(U(4)*(2*j+2)*(2*j+1)),p2),bet);}return R;
}

// Certified lower moment at index i for weights C_j binom(2j,i).
// Return the furthest k>=i for which monotonicity of E_i[J] proves
// c_(k+1)/c_k >= 10 on the entire block i..k.
int growth_block(const std::vector<I>&C,int m,int i,int last){
    int j0=(i+1)/2;
    I bn=point((i&1)?i+1:1);D denhi{},numlo{};
    for(int j=j0;j<m;++j){
        I w=im(C[j],bn);
        denhi=add(denhi,w.hi,true);numlo=add(numlo,scale(w.lo,j,false),false);
        if(j+1<m){U n=U(2*j+2)*(2*j+1),d=U(2*j+2-i)*(2*j+1-i);bn=im(bn,ratio(n,d));}
    }
    D lhs=scale(numlo,2,false);
    auto yes=[&](int k){return cmp(lhs,scale(denhi,6*U(k)+5,true))>=0;};
    if(!yes(i))return i-1;
    int lo=i,hi=last+1;while(hi-lo>1){int mid=(lo+hi)/2;if(yes(mid))lo=mid;else hi=mid;}return lo;
}

int main(int argc,char**argv){
    int M=argc>1?std::atoi(argv[1]):9999, start=argc>2?std::atoi(argv[2]):501;
    assert(M>=start&&start>=81&&M<=10000);
    auto R=euler_ratios(M);std::vector<I>b(M+1),C(M+1),p(M+1),n(M+1);b[0]=point(1);
    I sigma=point(1),c0=point(1);int checked=0,maxblocks=0,maxI=0;unsigned long totalblocks=0;
    for(int m=2;m<=M;++m){
        U r=2*m-3,w=r*r;I inv=ratio(1,w);
        sigma=im(sigma,ratio(w,4));c0=isc(c0,U(m)*(m-1));
        // b_j=E_(2j)*a_j, updated by adding the new odd-square reciprocal.
        for(int j=m-1;j>=1;--j)b[j]=ia(b[j],im(im(R[j-1],b[j-1]),inv));
        if(m<start)continue;
        int ell=m-1,d=2*ell,A=(m+1)/2,D=2*A-1;
        C[0]=point(2*m-1);
        for(int j=1;j<m;++j){p[j]=im(R[j-1],b[j-1]);n[j]=isc(b[j],2*m-1);C[j]=is(ia(C[j-1],n[j]),p[j]);}
        I tail=im(R[m-1],b[m-1]);C[m-1]=intersect(C[m-1],tail);
        for(int j=m-1;j>=1;--j){tail=is(ia(tail,p[j]),n[j]);C[j-1]=intersect(C[j-1],tail);}
        // Verify a stronger gap than m-2 using the integer floor(3 sqrt(m)/4).
        int g=0;while(16*U(g+1)*(g+1)<=9*U(m))++g;assert(g>=2);
        for(int j=1;j<m;++j){if(!C[j].lo.s||cmp(scale(C[j].lo,m-g,false),scale(C[j-1].hi,m-j,true))<0){std::cerr<<"GAP FAIL m="<<m<<" j="<<j<<"\n";return 1;}}
        // Lower bounds L_i = sigma/A^d * delta * C_i * D^(2i), valid for
        // BOTH endpoint positions 2i and 2i+1. Monotone by the proved gap.
        I s=im(id(sigma,ipow(point(A),d)),ratio(D-(m-g),D));
        struct D bound=integer(8*U(m)*m*m);int i0=-1;
        for(int i=0;i<m;++i){if(cmp(mul(s.lo,C[i].lo,false),bound)>0){i0=i;break;}s=isc(s,U(D)*D);}
        if(i0<0||2*i0>=d){std::cerr<<"HIGH FAIL m="<<m<<"\n";return 1;}
        int I0=2*i0;
        // Certify a lower b0 for all adaptive bases assuming residual >= c_i/10.
        I tenth=id(c0,point(10));assert(cmp(tenth.lo,integer(1))>=0);int blo=1,bhi=A+1;while(bhi-blo>1){int mid=(blo+bhi)/2;if(cmp(ipow(point(mid),d).hi,tenth.lo)<=0)blo=mid;else bhi=mid;}
        int b0=blo;
        if(b0<=1||d>6*b0){std::cerr<<"BASE FAIL m="<<m<<"\n";return 1;}
        // exp(x) <= 1+x+x^2/2+x^3/[6(1-x/4)] for 0<=x<4.
        I x=ratio(d,10*U(b0)),x2=im(x,x),x3=im(x2,x);
        I expup=ia(ia(ia(point(1),x),id(x2,point(2))),id(x3,isc(is(point(1),id(x,point(4))),6)));
        I cost=id(im(expup,ratio(11,10)),is(point(1),ratio(1,10*U(b0-1))));
        if(cmp(cost.hi,ratio(19,10).lo)>=0){std::cerr<<"COST FAIL m="<<m<<" b0="<<b0<<"\n";return 1;}
        int blocks=0;for(int i=0;i<I0;){int k=growth_block(C,m,i,I0-1);if(k<i){std::cerr<<"GROWTH FAIL m="<<m<<" I="<<I0<<" at i="<<i<<"\n";return 1;}i=k+1;++blocks;}
        // Count budget: q<e^6<729<=m^2, so q+(A-1)*d<=3m^2;
        // with I0<=2m the nonpure subtraction cost is <=6m^3.
        assert(U(m)*m>=729&&A<=m&&I0<=2*m);
        ++checked;totalblocks+=blocks;maxblocks=std::max(maxblocks,blocks);maxI=std::max(maxI,I0);
        if(m%250==0||m==M)std::cout<<"PASS through m="<<m<<" cases="<<checked<<" I="<<I0<<" blocks="<<blocks<<" maxblocks="<<maxblocks<<std::endl;
    }
    std::cout<<"INTERVAL PASS m="<<start<<".."<<M<<" cases="<<checked<<" blocks="<<totalblocks<<" maxblocks="<<maxblocks<<" maxI="<<maxI<<"\n";
}
