// g++ -O3 -std=c++17 JointKernel32_5.cpp -o joint32 && ./joint32
// Reuse the exact 16-bit certificate implementation.
#define main previous_main
#include "JointKernel5.cpp"
#undef main
using U64=uint64_t;
U64 mul64(U64 a,U64 b){
    if(a>b)swap(a,b);if(!a)return 0;if(a==1)return b;
    int d=1;while((1ull<<d)<=b)d*=2;int h=d/2;
    U64 q=1ull<<h,a0=a&(q-1),a1=a>>h,b0=b&(q-1),b1=b>>h,z=mul64(a1,b1);
    return (mul64(a0,b0)^mul64(q>>1,z))^((mul64(a0,b1)^mul64(a1,b0)^z)<<h);
}
U64 app64(const vector<U64>&B,U64 x){U64 z=0;for(;x;x&=x-1)z^=B[__builtin_ctzll(x)];return z;}
int par64(U64 x){return __builtin_parityll(x);}
int main(){
    const int m=16,R=1<<m;U c=R/2,cs=mul(c,c);
    assert(high_exceptions(m,bits(m,c))==vector<int>({1,365,383}));
    assert(high_exceptions(m,bits(m,cs))==vector<int>({1}));
    Mat B=bits(m,c),C=bits(m,cs);
    Compression P(m);int a=0,rank=0;
    auto add=[&](U x){int y=P.add(x);if(y>=0&&y<=a)rank++;};
    add(0);vector<int> exceptions;
    for(a=0;a<R;a++){
        if(a>0&&P.has(a))rank++;
        if(rank<a+1){assert(rank==a);exceptions.push_back(a);}
        U z=mul(cs,a);
        for(int i=0;i<m;i++){
            if(cs>>i&1)add(app(B[i],a^1));
            if(z>>i&1)add(C[i][0]);
        }
    }
    assert(exceptions==vector<int>({367}));
    cout<<"32-bit high exceptions: 1,365,383,65903\n";
    // Independent signed-cube witness for the new index; no 2^32 array.
    const int M=32,b=65903;U64 cc=1ull<<31;
    vector<vector<U64>> D(M,vector<U64>(M));
    for(int j=0;j<M;j++)for(int k=0;k<M;k++){
        U64 w=mul64(cc,mul64(1ull<<j,1ull<<k));
        for(int i=0;i<M;i++)if(w>>i&1)D[i][j]|=1ull<<k;
    }
    vector<U64> v(M);
    for(int j=0;j<M;j++){
        U64 x=1ull<<j;
        for(int k=0;k<j;k++)if(par64(app64(D.back(),x)&v[k]))x^=v[k];
        assert(par64(app64(D.back(),x)&x));v[j]=x;
    }
    U64 target=app64(D.back(),b);
    auto hit=[&](U64 f){for(int j=0;j<M;j++)if((b>>j&1)&&par64(v[j]&(f^target)))return false;return true;};
    for(int d=0;d<b;d++)for(int i=0;i<M;i++)assert(!hit(app64(D[i],d)));
    for(int i=0;i<M;i++)assert(hit(app64(D[i],b))==(i==M-1));
    cout<<"PASS signed witness for b=65903, only bit 31 survives\n";
}
