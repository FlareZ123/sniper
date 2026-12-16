// Exact integer-packed q polynomials via dual-number Hankel condensation.
// g++ -O3 -std=c++17 fixed-q-condensation-agent45.cpp -lgmpxx -lgmp -o qcond
// ./qcond 10 28   prints ascending integer coefficients of [a^61 z x^28] H_10.
#include <gmpxx.h>
#include <algorithm>
#include <cassert>
#include <iostream>
#include <string>
#include <utility>
#include <vector>
using namespace std;
using Z=mpz_class;
using P=vector<Z>; // polynomials in a, evaluated at an integer packing base q
struct D{P a,b;};  // constant and linear z coefficients, modulo z^2
void trim(P& p){while(!p.empty()&&p.back()==0)p.pop_back();}
P add(P a,const P&b,int s=1){
    a.resize(max(a.size(),b.size()));
    for(size_t i=0;i<b.size();i++){if(s==1)a[i]+=b[i];else a[i]-=b[i];}
    trim(a);return a;
}
P mul(const P&a,const P&b){
    if(a.empty()||b.empty())return {};
    P c(a.size()+b.size()-1);
    for(size_t i=0;i<a.size();i++)if(a[i]!=0)
        for(size_t j=0;j<b.size();j++)if(b[j]!=0)
            mpz_addmul(c[i+j].get_mpz_t(),a[i].get_mpz_t(),b[j].get_mpz_t());
    trim(c);return c;
}
P exactdiv(P a,const P&b){
    assert(!b.empty());if(a.empty())return {};
    size_t va=0,vb=0;
    while(b[vb]==0)vb++;
    while(a[va]==0)va++;
    assert(va>=vb&&a.size()>=b.size());
    P q(a.size()-b.size()+1);
    // Exact low-to-high polynomial division, including common a valuation.
    for(size_t i=0;i<q.size();i++){
        if(a[i+vb]==0)continue;
        assert(mpz_divisible_p(a[i+vb].get_mpz_t(),b[vb].get_mpz_t()));
        mpz_divexact(q[i].get_mpz_t(),a[i+vb].get_mpz_t(),b[vb].get_mpz_t());
        for(size_t j=vb;j<b.size();j++)if(b[j]!=0)
            mpz_submul(a[i+j].get_mpz_t(),q[i].get_mpz_t(),b[j].get_mpz_t());
    }
    for(auto& x:a)assert(x==0);
    trim(q);return q;
}
D mul(const D&a,const D&b){return {mul(a.a,b.a),add(mul(a.a,b.b),mul(a.b,b.a))};}
D sub(D a,const D&b){a.a=add(move(a.a),b.a,-1);a.b=add(move(a.b),b.b,-1);return a;}
D div(D a,const D&b){
    auto q=exactdiv(move(a.a),b.a);
    auto r=exactdiv(add(move(a.b),mul(q,b.b),-1),b.a);
    return {move(q),move(r)};
}
void addshift(P& dest,const P& src,int h,const Z&c){
    if(src.empty())return;
    dest.resize(max(dest.size(),src.size()+h));
    for(size_t j=0;j<src.size();j++)if(src[j]!=0)
        mpz_addmul(dest[j+h].get_mpz_t(),src[j].get_mpz_t(),c.get_mpz_t());
}
vector<D> moments(int N,const Z&q){
    vector<Z> g(N+1);for(int i=1;i<=N;i++)g[i]=1+q*g[i-1];
    vector<D> state(N+1),M(N+1);state[0].a={1};M[0]=state[0];
    for(int n=0;n<N;n++){
        vector<D> nxt(N+1);
        for(int i=0;i<=n;i++){
            // p=0, h improper removals
            Z c=1;
            for(int h=0;h<=i;h++){
                int j=i+1-h;
                addshift(nxt[j].a,state[i].a,h,c);
                addshift(nxt[j].b,state[i].b,h,c);c*=g[i-h];
            }
            // p=1, h improper removals
            c=i;
            for(int h=0;h<i;h++){
                int j=i-h;addshift(nxt[j].b,state[i].a,h,c);c*=g[i-1-h];
            }
        }
        for(auto& d:nxt){
            M[n+1].a=add(move(M[n+1].a),d.a);
            M[n+1].b=add(move(M[n+1].b),d.b);
        }
        state=move(nxt);
    }
    return M;
}
int main(int argc,char**argv){
    assert(argc==3);
    int k=stoi(argv[1]),x=stoi(argv[2]),N=2*k-2;
    assert(k>=2&&x>=0&&x<k*(k-1));
    auto m=moments(N,Z(1));Z W=1;
    for(auto& d:m){Z s=0;for(auto& p:d.a)s+=p;for(auto& p:d.b)s+=p;if(s>W)W=s;}
    Z bound;mpz_pow_ui(bound.get_mpz_t(),W.get_mpz_t(),k);
    for(int i=1;i<=k;i++)bound*=i;
    unsigned bits=mpz_sizeinbase(bound.get_mpz_t(),2)+2;Z B=Z(1)<<bits;
    cerr<<"base bits "<<bits<<endl;
    auto h=moments(N,B);vector<D> prev(N+3,D{{1},{}});
    // Desnanot-Jacobi: H_j(s) H_{j-2}(s+2)
    // = H_{j-1}(s) H_{j-1}(s+2)-H_{j-1}(s+1)^2.
    for(int j=2;j<=k;j++){
        vector<D> next(N-2*j+3);
        for(int s=0;s<(int)next.size();s++){
            auto nu=sub(mul(h[s],h[s+2]),mul(h[s+1],h[s+1]));
            next[s]=div(move(nu),prev[s+2]);
        }
        prev=move(h);h=move(next);cerr<<"order "<<j<<" done"<<endl;
    }
    int r=k*(k-1)-x-1;
    Z v=(r<(int)h[0].b.size()?h[0].b[r]:Z(0)),c,quot;
    while(v!=0){
        mpz_fdiv_q_2exp(quot.get_mpz_t(),v.get_mpz_t(),bits);
        mpz_fdiv_r_2exp(c.get_mpz_t(),v.get_mpz_t(),bits);
        if(c>B/2){c-=B;quot+=1;}
        assert(abs(c)<=bound);cout<<c<<"\n";v=move(quot);
    }
}
