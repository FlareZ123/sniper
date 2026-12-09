// Exact bounded-parameter certificate for the shifted Jenkins product.
// GMP exact arithmetic certifies all comparisons that affect acceptance.
#include <gmpxx.h>
#include <algorithm>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <vector>
using U=unsigned long; using I=__int128_t; using Z=mpz_class;
static_assert(sizeof(U)>=8);
static Z rise(U x,U n){
    if(n<=24){Z r=1;for(U i=0;i<n;++i)mpz_mul_ui(r.get_mpz_t(),r.get_mpz_t(),x+i);return r;}
    U h=n/2;return rise(x,h)*rise(x+h,n-h);
}
static int sign(const Z& l,const Z& r){int c=mpz_cmp(l.get_mpz_t(),r.get_mpz_t());return (c>0)-(c<0);}
static void muldiv(Z& z,U m,U d){
    mpz_mul_ui(z.get_mpz_t(),z.get_mpz_t(),m);
    assert(mpz_divisible_ui_p(z.get_mpz_t(),d));
    mpz_divexact_ui(z.get_mpz_t(),z.get_mpz_t(),d);
}
static void small_t(U bound){
    U cases=0,ordinary=0,hits=0;
    for(U t=2;t<=bound;++t)for(U s=0;s<=1;++s){
        U a=1;Z R=rise(1,2*t), L=rise(1,t)*rise(t+2-s,t);
        for(U x=1;x<=4*t*t;++x){
            if(x>1){muldiv(R,x+2*t-1,x-1);muldiv(L,a+x+2*t-s-1,a+x+t-s-1);}
            while(L<R){muldiv(L,a+t,a);muldiv(L,a+x+2*t-s,a+x+t-s);++a;}
            assert(a<=x);
            ++cases;
            if(L==R){if(a==1&&x==1&&s==1)++ordinary;else{++hits;std::cout<<"HIT small "<<a<<' '<<x<<' '<<t<<' '<<s<<'\n';}}
        }
    }
    std::cout<<"SMALL t=2.."<<bound<<" cases="<<cases<<" trivial="<<ordinary<<" nontrivial="<<hits<<std::endl;
    assert(ordinary==bound-1);assert(hits==0);
}
struct Stats{U pairs=0,signs=0,approx_success=0,fallback=0,roots=0,peaks=0,brackets=0;};
struct Pair{
    U a,d,s,x,m,lo,hi;Z constant;long double log_constant;Stats& S;
    Pair(U A,U D,U S_,U L,U H,Stats& stats):a(A),d(D),s(S_),x(a+d),m(a-s),lo(L),hi(H),constant(rise(a,d)),log_constant(lgammal(a+d)-lgammal(a)),S(stats){}
    int sg(U t){++S.signs;return sign(constant*rise(x+2*t,m),rise(a+t,m+d));}
    int inc(U t)const{
        I q=I(x)+2*I(t);I l=(q+m)*(q+m+1)*(a+I(t));I r=q*(q+1)*(a+I(t)+m+d);
        return (l>r)-(l<r);
    }
    U peak()const{
        if(lo==hi||inc(lo)<=0)return lo;
        if(inc(hi-1)>0)return hi;
        U l=lo,h=hi-1;while(h-l>1){U mid=l+(h-l)/2;if(inc(mid)>0)l=mid;else h=mid;}return h;
    }
    long double approx(U t,bool stable)const{
        if(!stable){long double p=x+2*t,q=a+t;return log_constant+(lgammal(p+m)-lgammal(p))-(lgammal(q+m+d)-lgammal(q));}
        long double W=x+t,z=log_constant+m*logl(2)-d*logl(W);
        for(U j=0;j<d;++j)z-=log1pl((m-d+j)/W);
        for(U i=0;i<m;++i){long double c=(long double)d-i,b=((long double)x-i)/2;z-=log1pl(-c/W)-log1pl(-b/W);}
        return z;
    }
    void hit(U t){++S.roots;std::cout<<"HIT bounded-a "<<a<<' '<<d<<' '<<t<<' '<<s<<std::endl;}
    void crossing(U l,U h,int sl,int sh){
        assert(l<h&&sl*sh<0);++S.brackets;
        // Heuristic proposal only: exact endpoint signs validate the bracket.
        for(bool stable:{false,true}){
            U p=l,q=h;while(q-p>1){U u=p+(q-p)/2;long double y=approx(u,stable);if((y>0)==(sl>0))p=u;else q=u;}
            int sp=sg(p),sq=sg(q);
            if(sp==0){hit(p);return;}if(sq==0){hit(q);return;}
            if(sp==sl&&sq==sh){++S.approx_success;return;}
        }
        ++S.fallback;
        while(h-l>1){U u=l+(h-l)/2;int v=sg(u);if(v==0){hit(u);return;}if(v==sl)l=u;else h=u;}
    }
    void run(){
        ++S.pairs;U p=peak();int sp=sg(p);if(sp<0)return;
        if(sp==0){++S.peaks;hit(p);if(p<hi&&inc(p)==0)hit(p+1);return;}
        if(lo<p){int sl=sg(lo);if(sl==0)hit(lo);else if(sl<0)crossing(lo,p,sl,sp);}
        if(p<hi){int sh=sg(hi);if(sh==0)hit(hi);else if(sh<0)crossing(p,hi,sp,sh);}
    }
};
int main(int argc,char**argv){
    U amin=argc>1?std::stoul(argv[1]):2,amax=argc>2?std::stoul(argv[2]):288;
    U tlo=argc>3?std::stoul(argv[3]):72,thi=argc>4?std::stoul(argv[4]):707106781;
    assert(amin>=2&&amin<=amax&&amax<=10000&&tlo>=2&&tlo<=thi&&thi<=4000000000UL);
    if(amin==2&&tlo==72)small_t(71);
    Stats S;for(U a=amin;a<=amax;++a){for(U d=1;d<a;++d)for(U s=0;s<=1;++s)Pair(a,d,s,tlo,thi,S).run();if(a%32==0||a==amax)std::cout<<"A="<<a<<" pairs="<<S.pairs<<" exact_signs="<<S.signs<<" brackets="<<S.brackets<<" approx_certified="<<S.approx_success<<" fallback="<<S.fallback<<" roots="<<S.roots<<std::endl;}
    assert(S.roots==0);std::cout<<"COMPLETE a="<<amin<<".."<<amax<<" t="<<tlo<<".."<<thi<<" pairs="<<S.pairs<<" signs="<<S.signs<<" peak_roots="<<S.peaks<<" roots="<<S.roots<<std::endl;
}
