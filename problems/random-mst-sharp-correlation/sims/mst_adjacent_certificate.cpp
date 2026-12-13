// Exact directed dyadic arithmetic and integer pseudoforest coefficient recurrence.
// Build: g++ -O3 -std=c++17 mst_adjacent_certificate.cpp -lgmpxx -lgmp -o cert
#include <gmpxx.h>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
#include <algorithm>
#include <numeric>
#include <chrono>
#include <limits>
using namespace std;
using U=uint64_t; using W=__uint128_t;
struct Dy { U m=0; int64_t e=0; }; // value m*2^e, m=0 or 2^63<=m<2^64
static constexpr U TOP=U(1)<<63;
int bitlen(U x){return x?64-__builtin_clzll(x):0;}
int bitlen128(W x){U h=U(x>>64);return h?64+bitlen(h):bitlen(U(x));}
Dy norm(W v,int64_t e,bool up){
    if(!v)return {};
    int b=bitlen128(v);
    if(b<=64){int s=64-b;return {U(v)<<s,e-s};}
    int s=b-64; W w=v>>s;
    if(up && (v-(w<<s))) ++w;
    e+=s;
    if(w==(W(1)<<64))return {TOP,e+1};
    return {U(w),e};
}
Dy integer(U x){return norm(x,0,false);}
int cmp(Dy a,Dy b){if(!a.m||!b.m)return (a.m>0)-(b.m>0);if(a.e!=b.e)return a.e>b.e?1:-1;return (a.m>b.m)-(a.m<b.m);}
Dy mul(Dy a,Dy b,bool up){if(!a.m||!b.m)return {};return norm(W(a.m)*b.m,a.e+b.e,up);}
Dy divi(Dy a,Dy b,bool up){assert(b.m);if(!a.m)return {};int s=a.m>=b.m?63:64;W n=W(a.m)<<s,w=n/b.m;if(up&&n%b.m)++w;return norm(w,a.e-b.e-s,up);}
Dy ratiod(U a,U b,bool up){return divi(integer(a),integer(b),up);}
U shift_round(U m,int64_t d,bool up){if(!m)return 0;assert(d>=0);if(!d)return m;if(d>=64)return up?1:0;U w=m>>d;return w+(up && m!=(w<<d));}
Dy add(Dy a,Dy b,bool up){if(!a.m)return b;if(!b.m)return a;if(a.e<b.e)swap(a,b);return norm(W(a.m)+shift_round(b.m,a.e-b.e,up),a.e,up);}
Dy subdown(Dy a,Dy b){if(!b.m)return a;if(cmp(a,b)<=0)return {};assert(a.e>=b.e);U z=shift_round(b.m,a.e-b.e,true);return z>=a.m?Dy{}:norm(a.m-z,a.e,false);}
Dy power(Dy a,U n,bool up){Dy r=integer(1);while(n){if(n&1)r=mul(r,a,up);n>>=1;if(n)a=mul(a,a,up);}return r;}
Dy fromz(const mpz_class& z,bool up){assert(z>=0);if(z==0)return {};size_t b=mpz_sizeinbase(z.get_mpz_t(),2);if(b<=64)return integer(z.get_ui());size_t s=b-64;mpz_class hi;mpz_tdiv_q_2exp(hi.get_mpz_t(),z.get_mpz_t(),s);W v=hi.get_ui();if(up&&!mpz_divisible_2exp_p(z.get_mpz_t(),s))++v;return norm(v,s,up);}
constexpr U SCALE=1000000000ULL;
U scaled(Dy a,bool up){Dy b=mul(a,integer(SCALE),up);if(!b.m)return 0;if(b.e>=0){assert(b.e<64);W z=W(b.m)<<b.e;assert(z<=numeric_limits<U>::max());return U(z);}return shift_round(b.m,-b.e,up);}
// a=b=exact rational factors; all upper/lower operations chosen explicitly.
mpz_class pseudo_num(U n,U num,U den){
    U d=2*num;
    U C=d*(d*n+4*(den-num));
    U D=d*d*(2*(den-num)+num);
    mpz_class r2=0,r1=0,r0=1,rnew,tmp;
    for(U j=0;j<n;j++){
        rnew=r0*(d*(j+n)+2*(den-num));
        if(j){tmp=r1*C*j;rnew-=tmp;}
        if(j>=2){tmp=r2*D*j*(j-1);rnew+=tmp;}
        swap(r2,r1);swap(r1,r0);swap(r0,rnew);
    }
    mpz_class res=r0-r1*n*d;assert(res>=0);return res;
}
Dy pseudoforest_up(U n,U num,U den){
    if(!num)return integer(1);
    U g=gcd(num,den);num/=g;den/=g;
    auto z=pseudo_num(n,num,den);
    Dy q=ratiod(den-num,den,true);
    Dy r=divi(fromz(z,true),power(integer(2*(den-num)),n,false),true);
    r=mul(r,power(q,n*(n-1)/2,true),true);
    if(cmp(r,integer(1))>0)return integer(1);return r;
}
// Upper bound n*E tau_n, tau = first complex component (pseudoforest exit).
Dy tau_up(U n,U G=50){
    // integrate [0,0.8/n] with survival <=1, then left sums to 2.5/n
    assert(G%10==0); U start=4*G/5, end=5*G/2;
    Dy sum=integer(start);
    for(U i=start;i<end;i++)sum=add(sum,pseudoforest_up(n,i,n*G),true);
    Dy integral=mul(divi(sum,integer(G),true),ratiod(n*G,n*G-end,true),true);
    Dy tail=mul(pseudoforest_up(n,end,n*G),ratiod(2*(n+1),n-3,true),true);
    return add(integral,tail,true);
}
// V lower: N times integrated number of unicyclic components, uniformly a<=N<=b.
Dy V_down(U a,U b,U K=200){
    Dy total{};
    for(U k=3;k<=min(K,a-1);k++){
        Dy s{},v=integer(1);
        for(U j=1;j<=k;j++){v=mul(v,ratiod(k-j+1,k,false),false);if(j>=3)s=add(s,v,false);}
        Dy r=divi(s,integer(2*k*k),false);
        for(U i=0;i<k;i++){
            U dnum=k*(k+3)-2*i;U N=dnum>=2*k*i?b:a;
            r=mul(r,ratiod(2*k*(N-i),2*k*N-dnum,false),false);
        }
        r=mul(r,ratiod(2*b,2*b-(k+1),false),false);
        total=add(total,r,false);
    }
    return total;
}
vector<Dy> treepow;
void init(U n){treepow.resize(n+1);for(U j=1;j<=n;j++)treepow[j]=j<=2?integer(1):power(integer(j),j-2,true);}
// Upper probability root lies in a tree component of G(m,p).
Dy tree_root_up(U m,U num,U den){
    Dy p=ratiod(num,den,true), qu=ratiod(den-num,den,true),qd=ratiod(den-num,den,false);
    Dy qp=power(qu,m-1,true),qs=power(qu,m-3,true),coeff=integer(1),sum{};
    for(U j=1;j<=m;j++){
        sum=add(sum,mul(mul(coeff,treepow[j],true),qp,true),true);
        if(cmp(sum,integer(1))>=0)return integer(1);
        if(j==m)break;
        coeff=mul(mul(coeff,ratiod(m-j,j,true),true),p,true);
        qp=mul(qp,qs,true);
        qs=divi(qs,qd,true);
    }
    return sum;
}
// Q lower (uniform a<=N<=b): integrate only p in [0.8/a,6/a], k<=20.
Dy Q_down(U a,U b,U G=50){
    assert(G%5==0);
    vector<Dy> cf(21);Dy bin=integer(1);
    for(U k=1;k<=20;k++){
        bin=mul(bin,ratiod(a-k+1,k,false),false);
        if(k>=3){Dy wk=mul(ratiod(k-2,2,false),power(integer(k-1),k-2,false),false);cf[k]=mul(bin,mul(integer(k),wk,false),false);}
    }
    Dy total{};U den=a*G;
    for(U i=4*G/5;i<6*G;i++){
        Dy p=ratiod(i,den,false),q=ratiod(den-i-1,den,false);
        U prev=2;
        for(U h:{5ULL,10ULL,20ULL}){
            Dy surv=subdown(integer(1),tree_root_up(a-h+1,i,den));
            if(surv.m){
                for(U k=prev+1;k<=h;k++){
                    U A=(k-1)*(b-k)+k*(k-1)/2-k;
                    Dy term=mul(mul(mul(cf[k],power(p,k,false),false),power(q,A,false),false),surv,false);
                    total=add(total,term,false);
                }
            }
            prev=h;
        }
    }
    return divi(total,integer(G),false);
}
// returns lower bounds v,q and upper bound t, in units of 10^-9.
struct Bounds{U v,q,t;int64_t margin;};
Bounds get_bounds(U a,U b,Dy tau){
    U v=scaled(V_down(a,b),false),q=scaled(Q_down(a,b),false),t=scaled(mul(tau,ratiod(b,a,true),true),true);
    // n^2 (L_{n-1}-L_n) >= 1.2+v+q/2-t; require >0.4.
    int64_t margin=int64_t(2*v+q+1600000000ULL)-int64_t(2*t);
    return {v,q,t,margin};
}
int main(int argc,char**argv){
    U a=argc>1?stoul(argv[1]):271, stop=argc>2?stoul(argv[2]):16383;
    init(stop+1);int64_t minmargin=INT64_MAX;U count=0;
    while(a<=stop){
        U r=a<400?2:a<1000?4:a<2500?6:8;
        U b=min(stop,a+max(U(1),a*r/100));
        auto start=chrono::steady_clock::now();Dy tau=tau_up(a);
        Bounds B=get_bounds(a,b,tau);
        while(B.margin<=0&&b>a){b=a+(b-a)/2;B=get_bounds(a,b,tau);}
        cout<<a<<","<<b<<","<<B.v<<","<<B.q<<","<<B.t<<","<<B.margin<<","<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
        if(B.margin<=0){cerr<<"FAILED interval"<<endl;return 1;}
        minmargin=min(minmargin,B.margin);count++;a=b+1;
    }
    cerr<<"PASS "<<count<<" intervals; minimum doubled margin="<<minmargin<<" in units of 1e-9"<<endl;
}
