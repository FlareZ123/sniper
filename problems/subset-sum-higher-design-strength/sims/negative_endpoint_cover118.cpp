// Exact finite cover of the negative endpoint Q>r^2, r>=2200.
// Depends on negative_endpoint_sign118.py and the accompanying analytic proof.
#include <boost/multiprecision/cpp_int.hpp>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
using namespace std;
using boost::multiprecision::cpp_int;
using ll=long long;
using i128=__int128_t;
using u128=__uint128_t;

static ll absll(ll x){return x<0?-x:x;}
static uint64_t isqrt(uint64_t a){
    uint64_t x=(uint64_t)sqrt((long double)a);
    while((u128)(x+1)*(x+1)<=a)++x;
    while((u128)x*x>a)--x;
    return x;
}
struct Count{
    uint64_t pairs=0,quad=0,disc=0,roots=0,units=0,orders=0,profiles=0,digits=0,survivors=0;
};
static void terminal(ll s,ll e,ll j,ll b,ll M,ll r,Count& cnt){
    if(r<2200||r>=4*s*s)return;
    ++cnt.roots;
    ll n=2*s-1,q=r*r+s*(r-e-1)+b;
    assert(q>r*r);
    if(!(q&1)||gcd(q,r)!=1||gcd(q,e)!=1) return;
    ++cnt.units;
    ll F=r*r+n*q;
    i128 U=(i128)(2*q-r)*(4*q-r);
    i128 A=2*U+(i128)(8*q-6*r-n)*e;
    if(A%(2*(i128)F))return;
    ll D=(ll)(A/(2*(i128)F));
    i128 Pnum=(i128)4*b*s+2*b-4*(i128)e*s*s+4*(i128)r*r*s
              +4*(i128)r*s*s-(i128)r*s-4*(i128)s*s-2*s;
    assert((i128)s*s*D-Pnum==M);
    if(D<=100000||!(D&1)||gcd(D,q)!=1||gcd(D,e)!=1)return;
    ++cnt.orders;
    ll C=e*(e+2*q),g=gcd(C,F),c=C/g,t=F/g;
    if(gcd(c,D)!=1||gcd(t,q)!=1)return;
    if((i128)(D-1)*(D-2)%c!=0)return;
    if(((i128)e+(i128)q*(4-2*(i128)D))%c!=0)return;
    cpp_int H=cpp_int(D)*D*t-c;
    if(H<=10000000||H%q!=0||cpp_int(D)*D*t<=cpp_int(199990)*c)return;
    ++cnt.profiles;
    cpp_int v=cpp_int(D)*D*j,den=cpp_int(C)*j-F;
    assert(den>0);
    cpp_int num=cpp_int(C)*D*D*j*j-F;
    if(num%den!=0)return;
    cpp_int p=num/den;
    if(p<=10000000||p-v<=200000||p%2!=1)return;
    ++cnt.digits;
    cpp_int k=-(3*q-r),S=cpp_int(D)*q+e,u=p-2,z=2*v-p;
    cpp_int lhs=cpp_int(q)*H*(4-cpp_int(D)*p*(p+2));
    cpp_int rhs=2*cpp_int(c)*D*k*u*z-S*((H+2*c)*u*u-4*H*(p-1));
    if(lhs!=rhs)return;
    ++cnt.survivors;
    cout<<"UNRESOLVED r="<<r<<" Q="<<q<<" D="<<D<<" e="<<e<<" j="<<j<<" b="<<b<<" M="<<M<<" p="<<p<<"\n";
}
static void run_pair(ll e,ll j,Count& cnt){
    ll s=e*j,n=2*s-1;
    ++cnt.pairs;
    if(4*s*s<=2200)return;
    for(ll b=1;b<200;++b){
        ll C0=4*b*b-4*b*s*(e+2)-2*e*s*s*s+5*e*s*s+4*s*s;
        ll R1=2*s*(b-(2*e+1)*s);
        ll Mmax=(absll(R1)*2200+absll(C0))/(4*s*2200*2200);
        assert(Mmax<80);
        for(ll M=-Mmax;M<=Mmax;++M){
            ++cnt.quad;
            // 2 M F = R1 r + C0, F=2s r^2+ns r+n(b-s(e+1)).
            ll A=4*s*M,B=2*M*n*s-R1,C=2*M*n*(b-s*(e+1))-C0;
            if(A==0){
                if(B==0){assert(C!=0);continue;}
                if((-C)%B==0)terminal(s,e,j,b,M,-C/B,cnt);
                continue;
            }
            i128 DD=(i128)B*B-4*(i128)A*C;
            if(DD<0)continue;
            assert((u128)DD<=UINT64_MAX);
            uint64_t d=isqrt((uint64_t)DD);
            if((u128)d*d!=(u128)DD)continue;
            ++cnt.disc;
            for(int sign: {-1,1}){
                if(d==0&&sign==1)continue;
                ll top=-B+sign*(ll)d,bot=2*A;
                if(top%bot==0)terminal(s,e,j,b,M,top/bot,cnt);
            }
        }
    }
}
int main(){
    Count c;
    for(ll s=1;s<=401;++s)
        for(ll e=1;e<=s;++e)if(s%e==0)run_pair(e,s/e,c);
    assert(c.pairs==2470);
    cout<<"pairs="<<c.pairs<<" quadratics="<<c.quad<<" square_discriminants="<<c.disc
        <<" roots="<<c.roots<<" units="<<c.units<<" orders="<<c.orders
        <<" cH_profiles="<<c.profiles<<" integral_digits="<<c.digits
        <<" survivors="<<c.survivors<<"\n";
    return c.survivors?1:0;
}
