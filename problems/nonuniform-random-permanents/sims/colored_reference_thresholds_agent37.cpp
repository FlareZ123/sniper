// Exact restricted-reference thresholds for p=2,3,5,7.
// g++ -O3 -std=c++17 colored_reference_thresholds_agent37.cpp -o check_refs
// ./check_refs
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;

// Saturating the rows of an s-by-(c0+c1) rectangular board.  The key
// is the coefficient vector indexed by occupied color-0 count (not unused).
int colored_key(const vector<int>& rows,int c0,int c1,int p){
    int n=c0+c1, M=(1<<n)-1;
    vector<int>a(1<<n);a[0]=1;
    for(int r:rows){
        vector<int>b(1<<n);
        for(int I=0;I<=M;I++)if(a[I]){
            int x=r&~I;
            while(x){int l=x&-x;x^=l;b[I|l]=(b[I|l]+a[I])%p;}
        }
        a.swap(b);
    }
    vector<int> q(rows.size()+1);
    for(int I=0;I<=M;I++)q[__builtin_popcount((unsigned)(I&((1<<c0)-1)))]+=a[I];
    int k=0;
    // Only the p coefficients for unused color-0 count are retained. For
    // unequal colors, this reverses/reindexes the occupied count.
    for(int j=p-1;j>=0;j--){int i=c0-j;k=k*p+(i>=0&&i<(int)q.size()?q[i]%p:0);}
    return k;
}
void enum_rect(int s,int c0,int c1,int p,int lo,vector<int>& rows,set<int>& seen){
    if((int)rows.size()==s){seen.insert(colored_key(rows,c0,c1,p));return;}
    for(int r=lo;r<(1<<(c0+c1));r++){
        rows.push_back(r);enum_rect(s,c0,c1,p,r,rows,seen);rows.pop_back();
    }
}

template<int S,int P> struct Square {
    static constexpr int M=(1<<S)-1;
    using V=array<uint8_t,1<<S>;
    uint64_t bits;
    V inj;
    static Square make(uint64_t w){
        V a{};a[0]=1;
        for(int j=0;j<S;j++){
            auto old=a;int c=(w>>(S*j))&M;
            for(int I=0;I<=M;I++)if(old[I]){
                int z=c&~I;
                while(z){int l=z&-z;z^=l;int x=a[I|l]+old[I];a[I|l]=x>=P?x-P:x;}
            }
        }
        return {w,a};
    }
    // Independent rectangular Ryser expansion: sum over all k-column
    // subsets, then inclusion-exclusion on the chosen columns.
    static V ryser(uint64_t w){
        int row[S]={};
        for(int j=0;j<S;j++)for(int i=0;i<S;i++)if(w>>(S*j+i)&1)row[i]|=1<<j;
        int bin[S+1][S+1]={};
        for(int i=0;i<=S;i++){bin[i][0]=bin[i][i]=1;for(int j=1;j<i;j++)bin[i][j]=(bin[i-1][j-1]+bin[i-1][j])%P;}
        int res[1<<S]={};
        for(int T=0;T<=M;T++){
            int t=__builtin_popcount((unsigned)T), prod[1<<S];prod[0]=1;
            int d[S];for(int i=0;i<S;i++)d[i]=__builtin_popcount((unsigned)(row[i]&T));
            for(int I=0;I<=M;I++){
                if(I){int l=I&-I;prod[I]=prod[I^l]*d[__builtin_ctz((unsigned)l)]%P;}
                int k=__builtin_popcount((unsigned)I);
                if(k>=t)res[I]+=((k-t)&1?-1:1)*bin[S-t][k-t]*prod[I];
            }
        }
        V out{};for(int I=0;I<=M;I++)out[I]=(res[I]%P+P)%P;return out;
    }
    static int key(const V&A,const V&C){
        int q[S+1]={};
        for(int I=0;I<=M;I++)q[__builtin_popcount((unsigned)I)]+=A[I]*C[M^I];
        int k=0;for(int j=S;j>=0;j--)k=P*k+q[j]%P;
        return k; // occupied color-0 count; reversal gives unused count
    }
};

void p5(){
    using B=array<int,4>;using Q=Square<4,5>;
    vector<Q> all,reps;
    for(int a=0;a<16;a++)for(int b=a;b<16;b++)for(int c=b;c<16;c++)for(int d=c;d<16;d++){
        B cols={a,b,c,d};uint64_t w=a+(b<<4)+(c<<8)+(d<<12);
        auto A=Q::make(w);assert(A.inj==Q::ryser(w));all.push_back(A);
        B perm={0,1,2,3};bool canonical=true;
        do{
            B out{};for(int j=0;j<4;j++)for(int i=0;i<4;i++)if(cols[j]&(1<<i))out[j]|=1<<perm[i];
            sort(out.begin(),out.end());if(out<cols){canonical=false;break;}
        }while(next_permutation(perm.begin(),perm.end()));
        if(canonical)reps.push_back(A);
    }
    set<int> seen;for(auto&A:reps)for(auto&C:all)seen.insert(Q::key(A.inj,C.inj));
    assert(all.size()==3876&&reps.size()==317&&seen.size()==3125);
    cout<<"p=5 n=8: "<<reps.size()<<" x "<<all.size()<<" board pairs; all "<<seen.size()<<" targets PASS\n";
}

uint64_t rng(uint64_t&x){x^=x>>12;x^=x<<25;x^=x>>27;return x*2685821657736338717ULL;}
void p7(){
    using Q=Square<6,7>;constexpr int N=20000,KEYS=823543;
    uint64_t seed=0x9e3779b97f4a7c15ULL;vector<Q>pool;map<uint64_t,Q::V> independent;
    for(int i=0;i<N;i++){
        uint64_t w=rng(seed)&((1ULL<<36)-1);auto A=Q::make(w);pool.push_back(A);
        auto V=Q::ryser(w);assert(V==A.inj);independent[w]=V;
    }
    vector<uint64_t> wa(KEYS,~0ULL),wc(KEYS,~0ULL);int found=0;
    auto mark=[&](int k,uint64_t a,uint64_t c){if(wa[k]!=~0ULL)return;wa[k]=a;wc[k]=c;found++;};
    int64_t used=0;
    for(;used<25000000&&found<KEYS;used++){
        const auto&a=pool[rng(seed)%N];const auto&c=pool[rng(seed)%N];int k=Q::key(a.inj,c.inj);mark(k,a.bits,c.bits);
        int l=0,x=k;for(int j=0;j<=6;j++){l=7*l+x%7;x/=7;}mark(l,c.bits,a.bits);
    }
    assert(found==KEYS);
    uint64_t hash=14695981039346656037ULL;
    for(int i=0;i<KEYS;i++){
        assert(Q::key(independent.at(wa[i]),independent.at(wc[i]))==i);
        for(auto x:{wa[i],wc[i]})for(int j=0;j<8;j++){hash^=(x>>(8*j))&255;hash*=1099511628211ULL;}
    }
    assert(hash==0xcc8bca11b5f0ecc5ULL);
    cout<<"p=7 n=12: "<<used<<" deterministic pairs; all "<<found<<" independently Ryser-checked witnesses PASS; FNV="<<hex<<hash<<dec<<"\n";
}
int main(){
    vector<int>r;set<int>s;
    enum_rect(1,1,1,2,0,r,s);assert(s.size()==4);cout<<"p=2 n=2: all 4 targets PASS\n";
    s.clear();enum_rect(2,2,2,3,0,r,s);assert(s.size()==23);assert(!s.count(2+2*9));
    cout<<"p=3 n=4 balanced: 23/27; Q coefficients (2,0,2) absent\n";
    s.clear();enum_rect(3,2,3,3,0,r,s);assert(s.size()==27);cout<<"p=3 n=5: all 27 targets PASS\n";
    p5();p7();
}
