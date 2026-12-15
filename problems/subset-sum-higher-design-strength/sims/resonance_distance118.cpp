// Exact rank-two endpoint-distance cover for r=33,...,96.
// Inherits A141 reconstruction, A17 distance/unbounded-quotient bounds,
// and A118 universal zero-factor exclusion. No cutoff on D or p.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <tuple>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using I=int64_t; using W=__int128_t;
using boost::multiprecision::cpp_int;
struct Counts { I triples=0,resonant=0,divisors=0,direct=0,qgate=0,dgate=0,profiles=0,terminal=0,survivors=0; };
vector<int> spf;
void init(int M){
    spf.resize(M+1);
    for(int p=2;p<=M;p++) if(!spf[p]){
        spf[p]=p;
        if((I)p*p<=M) for(I z=(I)p*p;z<=M;z+=p) if(!spf[z]) spf[z]=p;
    }
}
I g128(W a,I b){assert(b>0);return gcd((I)(a%b),b);}
string ws(W x){if(!x)return "0";bool neg=x<0;if(neg)x=-x;string s;while(x){s.push_back('0'+x%10);x/=10;}if(neg)s.push_back('-');reverse(s.begin(),s.end());return s;}
cpp_int big(W x){return cpp_int(ws(x));}
void factor(I x,I banned,vector<pair<int,int>>& fs){
    assert(x>0 && x<(I)spf.size());
    while(x>1){
        int p=spf[x],e=0;
        do{x/=p;++e;}while(x>1 && x%p==0);
        // Every admissible Q is odd and coprime to r*eta.
        if(p==2 || banned%p==0)continue;
        auto it=find_if(fs.begin(),fs.end(),[&](auto v){return v.first==p;});
        if(it==fs.end())fs.push_back({p,e});else it->second+=e;
    }
}
void check(I r,I n,I e,I q,Counts& c){
    if(q<3201 || q%2==0 || q>=810*r*r || gcd(q,r)!=1 || gcd(q,e)!=1)return;
    ++c.qgate;
    I F=r*r+n*q;
    if(F<=0)return;
    I U=(2*q-r)*(4*q-r);
    W nd=(W)(8*q-6*r-n)*e+2*(W)U;
    if(nd<=0 || nd%(2*F))return;
    W dd=nd/(2*F); assert(dd<(W(1)<<62));
    I D=(I)dd;
    if(D<=100000 || D%2==0 || gcd(D,q)!=1 || gcd(D,e)!=1)return;
    if((W)e*((W)r*D+e)>=221*(W)q*q)return;
    if(((W)e*e-(W)D*D*r*r)%q)return;
    if((W)(2*(W)D*q+e)*F!=(W)U*(e+2*q))return;
    bool near=q>=50*r;
    if(near){
        if(4*e>=q || (W)D*r*e>=12*(W)q*q || (W)D*F>=9*(W)q*q)return;
        if((W)9025*r*r*D<=49*(W)q*q || (W)e*e*D>=5776*(W)q*q)return;
        if(q>=100*r && ((W)144*r*r*D<=(W)q*q || (W)e*e*D>=5184*(W)q*q))return;
        if(q>=1000*r && ((W)100*r*r*D<=(W)q*q || (W)e*e*D>=4624*(W)q*q))return;
        if(((W)4*r+n)*e==2*(W)F || ((W)8*r+n)*e==2*(W)F)return;
    }
    ++c.dgate;
    W en=(W)e*(e+2*q); I g=g128(en,F),t=F/g; W cc=en/g;
    if(cc<=0 || t<=0 || g128(cc,t)!=1 || g128(cc,D)!=1 || gcd(t,q)!=1)return;
    if((W)(D-1)*(D-2)%cc || ((W)e+(W)q*(4-2*(W)D))%cc)return;
    W H=(W)D*D*t-cc;
    if(H<=10000000 || H%q || (W)D*D*t<=199990*cc)return;
    ++c.profiles;
    cerr<<"profile r="<<r<<" n="<<n<<" eta="<<e<<" Q="<<q<<" D="<<D<<" c="<<ws(cc)<<" t="<<t<<" H="<<ws(H)<<'\n';
    for(int sign:{1,-1}){
        I k=sign*(3*q-r);
        if(near && sign<0 && D>=5*q)continue;
        if((W)e*((W)(3*q-k)*D+e)>=221*(W)q*q)continue;
        W S=(W)D*q+e;
        // The inverse at p=2 gives p-2 | H*(S+Q*(2D-1)).
        // For near endpoints the independent digit bound is much smaller.
        cpp_int jmax=(big(H)*big(S+(W)q*(2*(W)D-1))+1)/(cpp_int(D)*D);
        if(near){
            I b=(500*r<9*q)?11:12;
            cpp_int jm=big(((W)b*q*q-1)/((W)D*r*e));
            if(jm<jmax)jmax=jm;
        }
        // Never silently truncate a candidate: an unresolved huge loop
        // is explicitly reported and causes the workflow to fail.
        if(jmax>10000000){
            ++c.survivors;
            cout<<"UNRESOLVED terminal j bound "<<jmax<<" r "<<r<<" Q "<<q<<" D "<<D<<" k "<<k<<'\n';
            continue;
        }
        for(I j=1;j<=jmax.convert_to<I>();j++){
            ++c.terminal;
            cpp_int cj=big(cc)*j-t, num=big(cc)*D*D*j*j-t;
            if(cj<=0 || num%cj!=0)continue;
            cpp_int p=num/cj,v=cpp_int(D)*D*j;
            if(p<=10000000 || p%2==0 || p<=v+1)continue;
            cpp_int u=p-2,z=2*v-p;
            cpp_int inv=cpp_int(q)*big(H)*(4-cpp_int(D)*p*(p+2))
               -2*big(cc)*D*k*u*z
               +big(S)*((big(H)+2*big(cc))*u*u-4*big(H)*(p-1));
            if(inv!=0)continue;
            ++c.survivors;
            cout<<"SURVIVOR r "<<r<<" Q "<<q<<" D "<<D<<" k "<<k<<" eta "<<e<<" c "<<ws(cc)<<" t "<<t<<" j "<<j<<" p "<<p<<'\n';
        }
    }
}
void divs(const vector<pair<int,int>>& fs,size_t pos,I x,I lo,I hi,I r,I n,I e,Counts& c){
    if(pos==fs.size()){
        if(x>=lo){++c.divisors;check(r,n,e,x,c);}return;
    }
    auto [p,a]=fs[pos];
    for(int j=0;j<=a;j++){
        if(x>hi)break;
        divs(fs,pos+1,x,lo,hi,r,n,e,c);
        if(j<a){if(x>hi/p)break;x*=p;}
    }
}
void print(I r,const Counts& c){
    cerr<<"r="<<r<<" triples="<<c.triples<<" resonant="<<c.resonant
        <<" divisors="<<c.divisors<<" direct="<<c.direct<<" qgate="<<c.qgate
        <<" dgate="<<c.dgate<<" profiles="<<c.profiles<<" terminal="<<c.terminal
        <<" survivors="<<c.survivors<<'\n';
}
int main(int argc,char**argv){
    I loR=argc>1?atoll(argv[1]):33,hiR=argc>2?atoll(argv[2]):96;
    assert(33<=loR && loR<=hiR && hiR<=96);
    init((int)((9*864+2)*hiR*hiR+1));
    Counts total;
    for(I r=loR;r<=hiR;r++){
        Counts c;
        // F=r^2+nQ, n>=1 forces Q>11111 and hence Q>=100r
        // for r<=96. A17's sharper distance bounds apply.
        for(I n=1;100000*n*n<11664*r*r;n++){
            I lo=max<I>(3201,100000*n/9+1);
            I hi=min<I>(810*r*r-1,(1296*r*r-1)/n);
            if(lo>hi)continue;
            I emax=min<I>(864*r-1,(11*hi*hi-1)/(100001*r));
            for(I e=1;e<=emax;e++){
                ++c.triples;
                I qlo=max(lo,4*e+1);
                if(qlo>hi)continue;
                I a=(4*r+n)*e-2*r*r,b=(8*r+n)*e-2*r*r;
                if(!a || !b){
                    ++c.resonant;
                    // Independent-Q congruence can be identically zero;
                    // do not confuse it with the excluded exact F-factor.
                    for(I q=qlo|1;q<=hi;q+=2){++c.direct;check(r,n,e,q,c);}
                }else{
                    vector<pair<int,int>> fs;
                    factor(abs(a),r*e,fs);factor(abs(b),r*e,fs);
                    divs(fs,0,1,qlo,hi,r,n,e,c);
                }
            }
        }
        // Near endpoint n<0 implies Q<r^2. n=0 is impossible:
        // Q>r^2 by A17's F=r^2 theorem; Q<=r^2 forces
        // D<9Q<=9*96^2<100000.
        for(I q=max<I>(3201,50*r)|1;q<r*r;q+=2){
            if(gcd(q,r)!=1)continue;
            for(I n=-(r*r-1)/q;n<0;n++){
                I F=r*r+n*q;
                if(F<=0 || (W)100001*F>=9*(W)q*q)continue;
                I emax=min<I>((q-1)/4,(12*q*q-1)/(100001*r));
                for(I e=1;e<=emax;e++){++c.direct;check(r,n,e,q,c);}
            }
        }
        // Interior gap Q<50r: no near-endpoint estimate is used.
        // Signed gap gives D*r*eta<221Q^2; D>=100001 and
        // F=U(eta+2Q)/(2DQ+eta), F=r^2 mod Q.
        for(I q=3201;q<50*r;q+=2){
            if(gcd(q,r)!=1)continue;
            I U=(2*q-r)*(4*q-r);
            I emax=(221*q*q-1)/(100001*r);
            for(I e=1;e<=emax;e++){
                if(gcd(q,e)!=1)continue;
                I fmax=(U*(e+2*q)-1)/(2*100001*q);
                for(I F=(r*r)%q;F<=fmax;F+=q){
                    assert(F>0);
                    ++c.direct;check(r,(F-r*r)/q,e,q,c);
                }
            }
        }
        print(r,c);
        total.triples+=c.triples;total.resonant+=c.resonant;total.divisors+=c.divisors;
        total.direct+=c.direct;total.qgate+=c.qgate;total.dgate+=c.dgate;
        total.profiles+=c.profiles;total.terminal+=c.terminal;total.survivors+=c.survivors;
    }
    cerr<<"TOTAL ";print(hiR,total);
    return total.survivors ? 1:0;
}
