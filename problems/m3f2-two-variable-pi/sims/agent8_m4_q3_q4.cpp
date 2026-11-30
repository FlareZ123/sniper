// Exact lower-bound certificate for M4(F3) and M4(F4).
// g++ -O3 -std=c++17 agent8_m4_q3_q4.cpp -o pi4
// ./pi4 3 11 264 ; ./pi4 4 12 517
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using U=uint64_t;
struct RNG { U s; U next(){ U z=(s+=0x9e3779b97f4a7c15ULL);z=(z^(z>>30))*0xbf58476d1ce4e5b9ULL;z=(z^(z>>27))*0x94d049bb133111ebULL;return z^(z>>31); } };
struct Field {
    int q,nrow;int mul[4][4]{},add[4][4]{},inv[4]{};
    vector<array<uint8_t,4>> digits;
    Field(int q):q(q),nrow(q*q*q*q),digits(nrow){
        assert(q==3||q==4);
        for(int a=0;a<q;a++)for(int b=0;b<q;b++){
            add[a][b]=q==3?(a+b)%3:(a^b);
            if(q==3)mul[a][b]=a*b%3;
            else{int x=a,y=b,z=0;while(y){if(y&1)z^=x;y>>=1;x<<=1;if(x&4)x^=7;}mul[a][b]=z;}
            if(mul[a][b]==1)inv[a]=b;
        }
        for(int a=1;a<q;a++)assert(mul[a][inv[a]]==1);
        for(int i=0;i<nrow;i++){int x=i;for(auto &d:digits[i]){d=x%q;x/=q;}}
    }
    vector<uint16_t> right(const array<array<uint8_t,4>,4>& A) const {
        vector<uint16_t> tr(nrow);
        for(int r=0;r<nrow;r++){
            int z=0,p=1;
            for(int j=0;j<4;j++){int v=0;for(int k=0;k<4;k++)v=add[v][mul[digits[r][k]][A[k][j]]];z+=p*v;p*=q;}
            tr[r]=z;
        }
        return tr;
    }
};
struct Basis {
    int q,n,W,rank=0;vector<U>P,Q;vector<uint8_t>used;
    Basis(int q,int n):q(q),n(n),W((n+63)/64),P((size_t)n*W),Q((size_t)n*W),used(n){}
    bool insert(U*a,U*b){
        for(int w=0;w<W;){
            U v=a[w]|b[w];if(!v){w++;continue;}
            int k=__builtin_ctzll(v),p=64*w+k;assert(p<n);
            int c=q==3?((a[w]>>k&1)?1:2):((a[w]>>k&1)+2*(b[w]>>k&1));
            U*x=P.data()+(size_t)p*W,*y=Q.data()+(size_t)p*W;
            if(!used[p]){
                used[p]=1;rank++;
                for(int j=w;j<W;j++){
                    if(q==3){x[j]=c==1?a[j]:b[j];y[j]=c==1?b[j]:a[j];}
                    else if(c==1){x[j]=a[j];y[j]=b[j];}
                    else if(c==2){x[j]=a[j]^b[j];y[j]=a[j];}
                    else{x[j]=b[j];y[j]=a[j]^b[j];}
                }
                assert((x[w]>>k&1)&&!(y[w]>>k&1));return true;
            }
            if(q==3){
                for(int j=w;j<W;j++){
                    U u=a[j],v=b[j],s=c==1?y[j]:x[j],t=c==1?x[j]:y[j];
                    U uz=~(u|v),sz=~(s|t);
                    a[j]=(u&sz)|(uz&s)|(v&t);b[j]=(v&sz)|(uz&t)|(u&s);
                }
            }else if(c==1){for(int j=w;j<W;j++){a[j]^=x[j];b[j]^=y[j];}}
            else if(c==2){for(int j=w;j<W;j++){a[j]^=y[j];b[j]^=x[j]^y[j];}}
            else{for(int j=w;j<W;j++){a[j]^=x[j]^y[j];b[j]^=x[j];}}
            assert(!((a[w]|b[w])>>k&1));
        }
        return false;
    }
};
int main(int argc,char**argv){
    int q=argc>1?atoi(argv[1]):3,d=argc>2?atoi(argv[2]):11,maxpairs=argc>3?atoi(argv[3]):1500;
    assert(d>0&&d<=15);int n=(1<<(d+1))-1;
    Field F(q);Basis R(q,n);RNG rng{20261130ULL+q};
    vector<array<uint16_t,4>> W(n+1);
    for(int i=0,p=1;i<4;i++,p*=q)W[1][i]=p;
    vector<U>a((size_t)16*R.W),b(a.size());
    for(int t=1;t<=maxpairs;t++){
        array<array<uint8_t,4>,4>A{},B{};
        for(auto &r:A)for(auto &v:r)v=rng.next()%q;
        for(auto &r:B)for(auto &v:r)v=rng.next()%q;
        auto ta=F.right(A),tb=F.right(B);
        fill(a.begin(),a.end(),0);fill(b.begin(),b.end(),0);
        for(int j=1;j<=n;j++){
            if(j>1){const auto &tr=j&1?tb:ta;for(int i=0;i<4;i++)W[j][i]=tr[W[j/2][i]];}
            int w=(j-1)/64,k=(j-1)%64;U bit=1ULL<<k;
            for(int i=0;i<4;i++)for(int l=0;l<4;l++){
                int c=F.digits[W[j][i]][l];size_t idx=(size_t)(4*i+l)*R.W+w;
                if(q==3){if(c==1)a[idx]|=bit;if(c==2)b[idx]|=bit;}
                else{if(c&1)a[idx]|=bit;if(c&2)b[idx]|=bit;}
            }
        }
        for(int k=0;k<16;k++){R.insert(a.data()+(size_t)k*R.W,b.data()+(size_t)k*R.W);if(R.rank==n){cout<<"q="<<q<<" degree="<<d<<" rank="<<n<<" pairs="<<t<<"\n";return 0;}}
        if(t%50==0)cerr<<"q="<<q<<" degree="<<d<<" pairs="<<t<<" rank="<<R.rank<<"/"<<n<<"\n";
    }
    cout<<"q="<<q<<" degree="<<d<<" rank="<<R.rank<<"/"<<n<<" pairs="<<maxpairs<<"\n";return R.rank==n?0:1;
}
