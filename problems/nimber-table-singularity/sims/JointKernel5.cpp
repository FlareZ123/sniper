// Exact finite certificate for the joint bit-matrix kernel of nim tables.
// g++ -O3 -std=c++17 JointKernel5.cpp -o joint && ./joint
#include <bits/stdc++.h>
using namespace std;
using U=uint32_t;
U mul(U a,U b){ // Conway quadratic tower, inputs < 2^16 here
    if(a>b)swap(a,b); if(!a)return 0; if(a==1)return b;
    int d=1; while((U(1)<<d)<=b)d*=2;
    int h=d/2; U q=U(1)<<h,a0=a&(q-1),a1=a>>h,b0=b&(q-1),b1=b>>h,z=mul(a1,b1);
    return (mul(a0,b0)^mul(q>>1,z))^((mul(a0,b1)^mul(a1,b0)^z)<<h);
}
U app(const vector<U>&B,U x){U z=0;for(;x;x&=x-1)z^=B[__builtin_ctz(x)];return z;}
int par(U x){return __builtin_parity(x);}
using Mat=vector<vector<U>>;
Mat bits(int m,U c){
    Mat B(m,vector<U>(m));
    for(int j=0;j<m;j++)for(int k=0;k<m;k++){
        U w=mul(c,mul(1u<<j,1u<<k));
        for(int i=0;i<m;i++)if(w>>i&1)B[i][j]|=1u<<k;
    }
    return B;
}
struct Compression{
    int m,N; vector<vector<unsigned char>> A;
    Compression(int m):m(m),N(1<<m),A(m+1,vector<unsigned char>(N)){}
    // Returns the new compressed point, or -1 if already present.
    int add(U x){
        if(A[0][x])return -1; A[0][x]=1;
        for(int k=0;k<m;k++){
            U bit=1u<<(m-1-k); bool mate=A[k][x^bit];
            x=(x&~bit)|(mate?bit:0);
            assert(!A[k+1][x]); A[k+1][x]=1;
        }
        return x;
    }
    bool has(int x) const {return A[m][x];}
};
// All high indices b, for d<b and h<=b. Top twisted pairing has full
// square prefix rank b, so absence of compressed index b is equivalent
// to precisely one relation, and presence to full rank b+1.
vector<int> high_exceptions(int m,const Mat&C){
    Compression P(m); P.add(0); vector<U> f(m); vector<int> out;
    for(int b=1;b<(1<<m);b++){
        if(!P.has(b))out.push_back(b);
        U z=b^(b-1);
        for(int i=0;i<m;i++){f[i]^=app(C[i],z);P.add(f[i]);}
    }
    return out;
}
// Signed cube orthogonality witness; also exact low-prefix census for
// each exceptional b, via the reduction in the accompanying proof.
void check_exception(int m,int b,int expectedPeak){
    int q=1<<m; Mat B=bits(m,1),C=bits(m,q/2);
    vector<U> v(m);
    for(int j=0;j<m;j++){
        U x=1u<<j;for(int k=0;k<j;k++)if(par(app(C.back(),x)&v[k]))x^=v[k];
        assert(par(app(C.back(),x)&x)); v[j]=x;
        for(int k=0;k<j;k++)assert(!par(app(C.back(),x)&v[k]));
    }
    U target=app(C.back(),b);
    auto hit=[&](U f){for(int j=0;j<m;j++)if((b>>j&1)&&par(v[j]&(f^target)))return false;return true;};
    for(int d=0;d<b;d++)for(int i=0;i<m;i++)assert(!hit(app(C[i],d)));
    vector<int>L;for(int i=0;i<m;i++)if(hit(app(C[i],b)))L.push_back(i);
    assert(L==vector<int>{m-1});
    Compression P(m);int rank=0,a=0;
    auto add=[&](U x){int y=P.add(x);if(y>=0&&y<=a)rank++;};
    for(int d=0;d<b;d++)for(int i=0;i<m;i++)add(app(B[i],d));
    vector<int>first(m,-1);int peak=0,at=0;
    for(a=0;a<q;a++){
        if(a>0&&P.has(a))rank++;
        for(int i:L)add(app(B[i],a));
        for(int i=0;i<m;i++)if(first[i]<0&&hit(app(B[i],a^b))){first[i]=a;add(app(B[i],b));}
        int co=a+1-rank;
        assert(co>=0);assert((co>0)==(259<=a&&a<=65528));
        if(co>peak){peak=co;at=a;}
    }
    assert(peak==expectedPeak&&at==32767);
    cout<<"b="<<b<<" joint singular a=[259,65528], peak="<<peak<<" at "<<at<<'\n';
}
int main(){
    for(int m:{2,4,8,16}){
        U c=1u<<(m-1);
        for(int r=0;r<m;r++,c=mul(c,c)){
            auto v=high_exceptions(m,bits(m,c));
            auto want=(m==16&&r==0)?vector<int>{1,365,383}:vector<int>{1};
            assert(v==want);
        }
        cout<<"m="<<m<<" all "<<m<<" twists, all "<<((1<<m)-1)<<" high indices PASS\n";
    }
    check_exception(16,365,15870); check_exception(16,383,15780);
}
