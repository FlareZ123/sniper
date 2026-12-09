// Exact factorial-normalized bivariate packed recurrence (GMP).
// g++ -std=c++17 -O3 rank_two_arc_qpacked_agent24.cpp -lgmpxx -lgmp -o qpacked
// ./qpacked 44 [optional_checkpoint_directory] [optional_resume_order]
// No NDEBUG: arithmetic assertions are part of the certificate.
#include <gmpxx.h>
#include <vector>
#include <map>
#include <iostream>
#include <fstream>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <chrono>
#include <stdexcept>
#include <tuple>
using namespace std;
using Z=mpz_class;
struct Term {int e,f; Z c;}; // u^e v^f, u=a+b=t cos(delta), v=ab=t^2/4, Q_r=P_r/prod(j!)
using Poly=vector<Term>;
static Poly deriv(const Poly &p,int order){
    Poly a; for(auto &t:p)if(t.e>=order){Z c=t.c;for(int j=0;j<order;++j)c*=t.e-j;a.push_back({t.e-order,t.f,move(c)});}
    return a;
}
static size_t expof(const Term &t,size_t L){return size_t(t.e)*L+t.f;}
static size_t qsum_bits(int r){
    vector<Z>m(2*r-1);m[0]=1;
    for(int n=1;n<2*r-1;++n)for(int j=2;j<=n;j+=2){
        Z b;mpz_bin_uiui(b.get_mpz_t(),n-1,j-1);
        m[n]+=2*b*m[n-j];
    }
    vector<vector<Z>>A(r,vector<Z>(r));
    for(int i=0;i<r;++i)for(int j=0;j<r;++j)A[i][j]=m[i+j];
    Z prev=1;
    for(int k=0;k<r-1;++k){
        Z p=A[k][k];assert(p>0);
        for(int i=k+1;i<r;++i){
            for(int j=k+1;j<r;++j){
                Z z=A[i][j]*p-A[i][k]*A[k][j];
                assert(mpz_divisible_p(z.get_mpz_t(),prev.get_mpz_t()));
                mpz_divexact(A[i][j].get_mpz_t(),z.get_mpz_t(),prev.get_mpz_t());
            }
            A[i][k]=0;
        }
        prev=p;
    }
    Z F=1,f=1;
    for(int j=1;j<r;++j){f*=j;F*=f;}
    Z q=A[r-1][r-1];assert(q>0&&mpz_divisible_p(q.get_mpz_t(),F.get_mpz_t()));
    mpz_divexact(q.get_mpz_t(),q.get_mpz_t(),F.get_mpz_t());
    return mpz_sizeinbase(q.get_mpz_t(),2);
}
struct Pack{
    size_t L, words, bits;
    Z B, half;
    Pack(int r){
        int N=r*(r-1)/2;
        L=N/3+1; // injective on the quotient by e+3f<=N
        size_t bound=qsum_bits(r)+N+2; // exact positive coefficient sum times 2^N
        words=(bound+63)/64; bits=64*words;
        mpz_setbit(B.get_mpz_t(),bits);
        mpz_setbit(half.get_mpz_t(),bits-1);
    }
    Z encode(const Poly &p)const {
        if(p.empty())return 0;
        vector<const Term*> ts;ts.reserve(p.size());for(auto &t:p)ts.push_back(&t);
        sort(ts.begin(),ts.end(),[&](auto x,auto y){return expof(*x,L)<expof(*y,L);});
        size_t n=expof(*ts.back(),L)+1;
        vector<uint64_t> buf(n*words,0);
        int sg=sgn(ts.back()->c); assert(sg!=0);
        size_t last=0; bool borrow=false;
        for(auto t:ts){
            size_t i=expof(*t,L); assert(i>=last);
            if(borrow && i>last)fill(buf.begin()+last*words,buf.begin()+i*words,UINT64_MAX);
            Z z=sg*t->c; if(borrow)z-=1;
            borrow=z<0;if(borrow)z+=B;
            if(z<0 || z>=B)throw runtime_error("encoding coefficient overflow");
            size_t count=0;mpz_export(buf.data()+i*words,&count,-1,8,0,0,z.get_mpz_t());assert(count<=words);
            last=i+1;
        }
        assert(!borrow);
        Z x;mpz_import(x.get_mpz_t(),buf.size(),-1,8,0,0,buf.data());return sg*x;
    }
    Poly decode(const Z &x,int r)const{
        if(x==0)return {};
        int sg=sgn(x);Z mag=abs(x);
        size_t nw=(mpz_sizeinbase(mag.get_mpz_t(),2)+63)/64;
        size_t n=(nw+words-1)/words;
        vector<uint64_t> buf((n+1)*words,0);size_t cnt=0;
        mpz_export(buf.data(),&cnt,-1,8,0,0,mag.get_mpz_t());
        Poly p; bool carry=false;int N=r*(r-1)/2,lo=r*r/4;
        for(size_t i=0;i<=n;++i){
            auto begin=buf.data()+i*words; bool zero=true;
            for(size_t j=0;j<words;++j)if(begin[j]){zero=false;break;}
            if(zero&&!carry)continue;
            Z z;mpz_import(z.get_mpz_t(),words,-1,8,0,0,begin);
            if(carry)z+=1;
            carry=z>=half;if(carry)z-=B;
            if(z==0)continue;
            int e=i/L,f=i%L;
            if(e+3*f>N || e+2*f<lo)throw runtime_error("decoded support outside proven weighted degree bounds");
            p.push_back({e,f,sg*z});
        }
        assert(!carry);return p;
    }
    Z next(const Poly &p,const Poly &prev,int k)const {
        Z x=encode(p),y=encode(deriv(p,1)),z=encode(deriv(p,2)),d=k*encode(prev);
        // U=B^L, V=B. Calculate using shifts, no gigantic monomial multiply.
        Z a=x*x; a*=k; a+=x*y;
        mpz_mul_2exp(a.get_mpz_t(),a.get_mpz_t(),bits*L);
        Z b=y*y; b-=x*z;
        Z bV,bU2;
        mpz_mul_2exp(bV.get_mpz_t(),b.get_mpz_t(),bits);
        mpz_mul_2exp(bU2.get_mpz_t(),b.get_mpz_t(),2*bits*L);
        a+=4*bV; a-=bU2;
        if(!mpz_divisible_p(a.get_mpz_t(),d.get_mpz_t()))throw runtime_error("packed division not exact");
        Z out;mpz_divexact(out.get_mpz_t(),a.get_mpz_t(),d.get_mpz_t());return out;
    }
};
static map<int,vector<Z>> bydegree(const Poly&p){
    map<int,vector<Z>> h;
    for(auto&t:p){int d=t.e+2*t.f;int j=t.e/2;auto &v=h[d];if((int)v.size()<=j)v.resize(j+1);mpz_mul_2exp(v[j].get_mpz_t(),t.c.get_mpz_t(),2*j);}
    return h;
}
static vector<Z> cheb(int m){
    vector<Z>a={1},b={0,1};
    for(int k=1;k<m;++k){vector<Z>c(b.size()+1);for(size_t i=0;i<b.size();++i)c[i+1]+=2*b[i];for(size_t i=0;i<a.size();++i)c[i]-=a[i];a=move(b);b=move(c);}
    return m==0?a:b;
}
static bool check_lowest(const vector<Z>&v,int m){
    vector<Z>c=cheb(m);int D=m/2;
    if(v.size()!=size_t(D+1)||v.back()<=0)return false;
    for(int j=0;j<=D;++j)if(v[j]*c[m]!=v.back()*c[2*j+(m%2)])return false;
    return true;
}
// Homogenize h((A+B*x)/(B*(1+x))) by (B*(1+x))^D.
// Exact nonnegative coefficients prove h>=0 on [A/B,1].
static bool bern(vector<Z> h,const Z&A,const Z&B){
    while(h.size()>1&&h.front()==0)h.erase(h.begin()); // divide out positive powers z
    int D=int(h.size())-1; if(D==0)return h[0]>0;
    vector<Z>H(1,h[D]),p(1,1);
    for(int j=D-1;j>=0;--j){
        // p=(B*(1+x))^(D-j)
        vector<Z>pnew(p.size()+1);
        for(size_t i=0;i<p.size();++i){pnew[i]+=B*p[i];pnew[i+1]+=B*p[i];}
        p=move(pnew);
        vector<Z>Hnew(H.size()+1);
        for(size_t i=0;i<H.size();++i){Hnew[i]+=A*H[i];Hnew[i+1]+=B*H[i];}
        if(h[j]!=0)for(size_t i=0;i<p.size();++i)Hnew[i]+=h[j]*p[i];
        H=move(Hnew);
    }
    bool any=false;for(auto&c:H){if(c<0)return false;if(c>0)any=true;}
    return any;
}
static pair<Z,Z> tighter(int m){
    // pi<355/113; x=355/(226m). alternating cosine polynomial through x^6 is a lower bound.
    mpq_class x(355,226*m),z=x*x;
    mpq_class c=1-z/2+z*z/24-z*z*z/720;
    mpq_class v=c*c;v.canonicalize();
    // Floor to rational lower bound with modest denominator.
    Z den("1000000000000"),n=v.get_num()*den/v.get_den();
    return {n,den};
}
static void save(const Poly&p,int r,const string &path){
    ofstream out(path);if(!out)throw runtime_error("open output");
    out<<r<<" "<<p.size()<<"\n";
    for(auto&t:p)out<<t.e<<" "<<t.f<<" "<<t.c<<"\n";
}
static Poly load(int r,const string&path){
    ifstream in(path);int rr;size_t n;in>>rr>>n;if(!in||rr!=r)throw runtime_error("bad checkpoint");
    Poly p;for(size_t i=0;i<n;++i){Term t;in>>t.e>>t.f>>t.c;if(!in)throw runtime_error("bad term");p.push_back(move(t));}return p;
}
int main(int argc,char**argv){
    int goal=argc>1?stoi(argv[1]):40;
    string dir=argc>2?argv[2]:"";
    int start=argc>3?stoi(argv[3]):1;
    Poly prev={{0,0,1}},p=prev;
    if(start>1){prev=load(start-1,dir+"/P"+to_string(start-1)+".txt");p=load(start,dir+"/P"+to_string(start)+".txt");}
    size_t total=0;
    for(int k=start;k<goal;++k){
        int r=k+1,m=r/2;
        auto t0=chrono::steady_clock::now();
        Pack P(r); Z q=P.next(p,prev,k);Poly next=P.decode(q,r); q=0;
        double calc=chrono::duration<double>(chrono::steady_clock::now()-t0).count();
        size_t nc=0,tight=0;
        auto hs=bydegree(next);
        if(r>=4){
            Z B=49*m*m,A=B-121;
            for(auto&kv:hs){
                int d=kv.first;auto &h=kv.second;
                if(r%2==0&&d==m*m){if(!check_lowest(h,m))throw runtime_error("lowest Chebyshev mismatch");continue;}
                if(!bern(h,A,B)){
                    auto [a,b]=tighter(m);++tight;
                    if(!bern(h,a,b)){cerr<<"FAIL Bernstein "<<r<<" "<<d<<"\n";return 2;}
                }
                ++nc;
            }
        }
        total+=nc;
        if(!dir.empty())save(next,r,dir+"/P"+to_string(r)+".txt");
        double full=chrono::duration<double>(chrono::steady_clock::now()-t0).count();
        cout<<"PASS r="<<r<<" terms="<<next.size()<<" coeffs="<<nc<<" tight="<<tight<<" bits="<<P.bits<<" calc="<<calc<<" total_seconds="<<full<<endl;
        prev=move(p);p=move(next);
    }
    cout<<"TOTAL Bernstein coefficient polynomials "<<total<<endl;
}
