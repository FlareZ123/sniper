// Exact seed certificate for dense-rank-one-isolates-agent20.md.
// g++ -O3 -std=c++17 dense-rank-one-seeds-agent20.cpp -o verify && ./verify
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <random>
#include <vector>
using namespace std;
using u64=uint64_t; using u32=uint32_t;
struct FF {
    int k; u32 poly,B; vector<u32> inv,tm;
    FF(int k,u32 p): k(k),poly(p),B(1u<<k),inv(B),tm(k) {
        for(u32 a=1;a<B;++a) {
            u32 u=a,v=poly; u64 b=1,c=0;
            while(u!=1) {
                assert(u&&v);
                int j=31-__builtin_clz(u)-(31-__builtin_clz(v));
                if(j<0){swap(u,v);swap(b,c);j=-j;}
                u^=v<<j; b^=c<<j;
            }
            assert(b<B);
            inv[a]=u32(b); assert(mul(a,inv[a])==1);
        }
        // Every nonzero element invertible proves this quotient is a field.
        for(int i=0;i<k;++i) for(int j=0;j<k;++j)
            if(tr(mul(1u<<i,1u<<j)))tm[i]|=1u<<j;
    }
    u32 mul(u32 a,u32 b) const {
        u32 r=0;
        while(b){if(b&1)r^=a;b>>=1;a<<=1;if(a&B)a^=poly;}
        return r;
    }
    u32 tr(u32 a) const {
        u32 r=a; for(int i=1;i<k;++i){a=mul(a,a);r^=a;}
        assert(r<2); return r;
    }
    u32 trace_mask(u32 a) const {
        u32 m=0; while(a){int i=__builtin_ctz(a);m^=tm[i];a&=a-1;}
        return m;
    }
};
int constraint_rank(const FF& f,const vector<u32>& T) {
    int n=T.size(),m=n*f.k,W=(m+63)/64;
    vector<vector<u64>> piv(m);vector<u64> row(W);int r=0;
    for(int i=0;i<n;++i)for(int j=0;j<i;++j){
        fill(row.begin(),row.end(),0);
        u32 v=f.trace_mask(f.inv[T[i]^T[j]]);
        for(int p: {i*f.k,j*f.k}){
            row[p/64]^=u64(v)<<(p%64);
            if(p%64+f.k>64)row[p/64+1]^=u64(v)>>(64-p%64);
        }
        for(int a=W-1;a>=0;--a){
            while(row[a]){
                int l=63-__builtin_clzll(row[a]),p=a*64+l;
                if(piv[p].empty()){piv[p]=row;++r;goto next;}
                for(int b=0;b<=a;++b)row[b]^=piv[p][b];
            }
        }
        next:;
    }
    return r;
}
bool spans(const FF&f,const vector<u32>&T,u32 x){
    u32 piv[32]={};int r=0;
    for(u32 t:T){
        if(x==t)continue;
        u32 v=f.inv[x^t];
        while(v){
            int p=31-__builtin_clz(v);
            if(piv[p])v^=piv[p];
            else{piv[p]=v;++r;if(r==f.k)return true;break;}
        }
    }
    return false;
}
int main(){
    struct Case {int k;u32 poly;int n,rank;};
    const Case cases[]={{13,0x201b,31,378},{15,0x8003,44,631},
        {17,0x20009,52,851},{19,0x80027,60,1103},
        {21,0x200005,64,1303},{23,0x800021,72,1611}};
    for(auto c:cases){
        FF f(c.k,c.poly);mt19937 rng(200000+c.k);
        vector<u32>T={0,1};
        while((int)T.size()<c.n){
            u32 a=rng()&(f.B-1);
            if(find(T.begin(),T.end(),a)==T.end())T.push_back(a);
        }
        int r=constraint_rank(f,T);
        assert(r==c.rank && r==c.n*c.k-(2*c.k-1));
        u32 bad=0;
        for(u32 x=0;x<f.B;++x){
            if(find(T.begin(),T.end(),x)!=T.end())continue;
            if(!spans(f,T,x))++bad;
        }
        assert(bad==0);
        assert(u64(c.n)*(1u<<((c.k+3)/2))<f.B);
        cout<<"PASS k="<<c.k<<" modulus="<<hex<<c.poly<<dec
            <<" size="<<c.n<<" rank="<<r<<" bad="<<bad<<'\n';
    }
}
