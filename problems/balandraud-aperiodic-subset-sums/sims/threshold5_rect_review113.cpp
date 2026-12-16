// Independent exact near-half certificate of A94 threshold-five theorem.
// Rectangle subdivision in m, exact rational quadratic sign, expanded
// origin counts, separate joint-period overlap and generation checks.
#include <algorithm>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
using I=int64_t;
I sq(I x){return x*x;}
I isqrt(I n){assert(n>=0);I x=std::sqrt((long double)n);while(sq(x+1)<=n)++x;while(sq(x)>n)--x;return x;}
I F(I m){assert(m>=0);return 1+sq(m+1)/4;}
I T(I m){return m*(m+1)/2;}
I Q(I c,I b){assert(c>=0&&b>0);I n=c/b,r=c%b;return 1+b*(F(n)-1)+r*(n/2+1);}
I cap(I M,I h,I m){I x=std::min(h-1,(F(m)-1)/(M/h));assert(x>=1);return isqrt(4*x-1)-1;}
I acap(I M,I h,I l,I m,bool balance){I a=cap(M,h,m);if(h==l)a=std::min(a,(isqrt(8*h-15)-1)/2);if(balance&&M%125){if(M/h==5)a=std::min(a,(cap(M,h,m)+3)/2);if(h==25)a=std::min(a,(cap(M,h,m)+1)/2);}return a;}
I lower_s(I M,I k,I m){return m==2*k-1&&M!=k*k+1?k-1:m/2-1;}
I Bcap(I h,I l){return (h/l*isqrt(4*l-5)+1)/2;}
I projection(I c,I h,I l,I m,I a=-1,I orig=-1){
    I z=Q(c,Bcap(h,l));
    if(m>=8*(l-1)){I d=std::min(c,l-2);z=std::max(z,Q(c-d,(h/l+1)/2)+d);}
    if(h==5&&(a==2||orig==2))z=std::max(z,Q(c,1));
    return z;
}
// Check B*(1+(s-d)^2/(4b)+(s-d)/2+e) >= T(s)+1.
// Use a direct endpoint and exact rational vertex test. If the real-valued
// minimum is nonnegative, every integer is covered. Otherwise split m
// or use exact s rows (slightly stricter than integer-vertex shortcut).
bool qproof(I B,I b,I d,I e,I lo,I hi){
    if(d>lo)return false;
    I A=B-2*b,L=2*b*B-2*B*d-2*b,C=4*b*B*(1+e)+B*d*d-2*b*B*d-4*b;
    auto f=[&](I s){return A*sq(s)+L*s+C;};
    if(f(lo)<0||f(hi)<0)return false;
    if(A<=0)return true;
    if(-L<=2*A*lo||-L>=2*A*hi)return true;
    return (__int128)4*A*C>=(__int128)L*L;
}
std::vector<int> spf;
std::vector<I> divisors(I n){std::vector<I> v{1};while(n>1){I p=spf[n],t=1;size_t old=v.size();do{n/=p;t*=p;for(size_t i=0;i<old;++i)v.push_back(v[i]*t);}while(n>1&&n%p==0);}return v;}
I mmin(I M){I m=isqrt(2*M-2)-1;while(2*F(m)<=M+1)++m;return m;}
I mmax(I M){I m=isqrt(4*M-5);assert(F(m-1)<M);assert(F(m)>=M);return m;}
I rectangles=0,exactrows=0,augrows=0,augmargin=1LL<<60,generation=0;
struct Verify{
    I M,k,h,q,l;
    void check_row(I m,I s,I a){
        ++exactrows;
        I c=s-a;
        I B=std::max((h+1)/2,h==l?T(a)+1:F(a));
        if(h==l&&a<63&&(I(1)<<a)<B)return;
        I b=Bcap(h,l),z=projection(c,h,l,m,a);
        if(h==l){
            // Select t points in one nonzero signed bin, plus a origin
            // points; balanced restricted sums and CD fill the prime.
            I t=isqrt(4*(h-B)-1)+1;
            if(4*(a+t)<=m){b=std::min(b,t/2);z=std::max(z,Q(c,b));}
            if(m>=8*(h-1)){
                I e=std::min(c,h-1-a);z=std::max(z,Q(c-e,1)+e);
            }
        }
        if(z>=q||B*z>=T(s)+1)return;
        // Remaining cases: h=7, a=2, choose a size-two nonzero bin.
        assert(h==7&&a==2&&B==4&&b==2&&c>=2);
        for(I actual:{1,2}){
            I z1=B*Q(c,actual)+(actual==2?Q(c-2,2):0), margin=z1-T(s)-1;
            ++augrows;augmargin=std::min(augmargin,margin);assert(margin>=0);
        }
    }
    void rectangle(I lo,I hi){
        ++rectangles;
        if(lo>hi)return;
        I s0=lo/2-1,s1=k-1;
        if(lo==hi)s0=lower_s(M,k,lo);
        if(s0>s1)return;
        bool bal=hi<=2*k-2;
        I a=acap(M,h,l,hi,bal),c=std::max(I(0),s0-a),B=(h+1)/2,b=Bcap(h,l);
        // A separate bound from a < m/sqrt(q) is monotone across m.
        c=std::max(c,std::max(I(0),lo/2-2-isqrt(lo*lo/q)));
        if(projection(c,h,l,lo)>=q)return;
        if(qproof(B,b,a,0,s0,s1))return;
        if(lo>=8*(l-1)&&qproof(B,(h/l+1)/2,a+l-2,l-2,s0,s1))return;
        if(lo<hi){I mid=(lo+hi)/2;rectangle(lo,mid);rectangle(mid+1,hi);return;}
        for(I s=s0;s<=s1;++s){
            assert(a<s); // generation in this actual balanced/unbalanced range
            for(I x=0;x<=a;++x)check_row(lo,s,x);
        }
    }
};
int main(){
    constexpr int N=9000000;spf.resize(N+1);
    // Smallest prime factor sieve; all divisors generated multiplicatively.
    for(int p=2;p<=N;++p)if(!spf[p]){spf[p]=p;if(I(p)*p<=N)for(I j=I(p)*p;j<=N;j+=p)if(!spf[j])spf[j]=p;}
    I orders=0,rows=0;std::set<I> residual;I residualrows=0;
    for(I M=35;M<=N;M+=5){
        if(std::gcd(M,I(6))!=1)continue;
        I v=M;while(v%5==0)v/=5;if(v==1)continue;
        ++orders;I k=isqrt(M),m0=mmin(M),m1=mmax(M);
        for(I h:divisors(M))if(h>1&&h<M){
            ++rows;I l=spf[h],q=M/h;
            for(I m=m0;m<=std::min(I(29),m1);++m){++generation;assert(lower_s(M,k,m)>acap(M,h,l,m,m<=2*k-2));}
            Verify{M,k,h,q,l}.rectangle(m0,m1);
            I a=acap(M,h,l,std::min(m1,2*k),false),c=std::max(I(0),k-1-a);
            if(2*projection(c,h,l,2*k-1)<q+2){++residualrows;residual.insert(M);}
        }
    }
    I pairs=0,minimum=1LL<<60;
    for(I M:residual){
        I k=isqrt(M);auto div=divisors(M);
        for(I m:{2*k-1,2*k}){
            if(!(2*F(m)>M+1&&F(m-1)<M))continue;
            std::vector<std::pair<I,I>> halves=(m%2?std::vector<std::pair<I,I>>{{k-1,k}}:std::vector<std::pair<I,I>>{{k,k},{k-1,k+1}});
            for(auto [s,t]:halves)for(I h:div)if(h>1&&h<M)for(I P:div)if(P%h==0&&P<M)for(I R:div)if(R%h==0&&R<M){
                I lP=spf[P],lR=spf[R];
                for(I a=0;a<=std::min(s-1,acap(M,P,lP,m,false));++a)for(I b=0;b<=std::min(t-1,acap(M,R,lR,m,false));++b){
                    I origin=-1;if(P==h&&R==h){origin=a+b;if(origin>cap(M,h,m))continue;}
                    I zp=projection(s-a,P,lP,m,a,origin),zr=projection(t-b,R,lR,m,b,origin);
                    I n=(P/h)*std::min(zp,M/P)+(R/h)*std::min(zr,M/R);
                    I gap=n-M/h-2;++pairs;minimum=std::min(minimum,gap);assert(gap>=0);
                }
            }
        }
    }
    for(I s:{6,7,8,9,10,11,12,19,23}){
        I b=s<=12?(sq(s)-3*s+6)/2:(sq(s)-5*s+6)/2;
        assert(b*(12*b-4*sq(s)+16)>(s-2)*sq(s-1));assert(24*b-4*sq(s)+16>0);
    }
    std::cout<<"orders "<<orders<<" divisors "<<rows<<" rectangles "<<rectangles<<" exact origin rows "<<exactrows<<" augmentation "<<augrows<<" min gap "<<augmargin<<" generation "<<generation<<'\n';
    std::cout<<"overlap residual divisor rows "<<residualrows<<" orders "<<residual.size()<<" pairs "<<pairs<<" min excess "<<minimum<<"\nPASS\n";
}
