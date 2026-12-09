// Independent full check of the binary k=12 rank-two projection code.
// g++ -O3 -std=c++17 verify_binary12.cpp -o check; ./check
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
constexpr unsigned Q=4096, MOD=8191, N=14, S=7;
static uint16_t products[Q][Q], inverse[Q];
unsigned mul(unsigned a,unsigned b){unsigned c=0;while(b){if(b&1)c^=a;b>>=1;a<<=1;if(a&Q)a^=MOD;}return c;}
unsigned power(unsigned a,unsigned n){unsigned x=1;while(n){if(n&1)x=mul(x,a);a=mul(a,a);n>>=1;}return x;}
using Row=array<unsigned,N>;
using Mat=array<Row,N>;
bool full_rank(Mat a,unsigned n){ // backward elimination; column pivots
    for(int j=n-1;j>=0;--j){int i=j;while(i>=0&&!a[i][j])--i;if(i<0)return false;swap(a[i],a[j]);for(int h=0;h<j;++h)if(a[h][j]){unsigned c=products[a[h][j]][inverse[a[j][j]]];for(int k=0;k<j;++k)a[h][k]^=products[c][a[j][k]];}}
    return true;
}
int main(){
    // Phi_13 is irreducible since ord_13(2)=12.
    unsigned order=1;for(int i=1;i<=12;++i){order=2*order%13;assert((order==1)==(i==12));}
    for(unsigned a=0;a<Q;++a)for(unsigned b=0;b<Q;++b){auto c=mul(a,b);products[a][b]=c;if(c==1)inverse[a]=b;}
    for(unsigned a=1;a<Q;++a)assert(inverse[a]&&products[a][inverse[a]]==1);
    assert(power(2,13)==1&&2!=1);
    constexpr int exponents[S]={0,1,2,3,5,6,7};
    array<array<unsigned,S>,N> G{};
    for(unsigned i=0;i<13;++i)for(unsigned j=0;j<S;++j)G[i][j]=power(2,i*exponents[j]);
    G[13][1]=1;
    unsigned minors=0;for(unsigned mask=0;mask<(1u<<N);++mask)if(__builtin_popcount(mask)==S){Mat a{};unsigned r=0;for(unsigned i=0;i<N;++i)if(mask>>i&1){for(unsigned j=0;j<S;++j)a[r][j]=G[i][j];++r;}assert(full_rank(a,S));++minors;}
    array<array<Row,3>,N> rows{};
    for(unsigned i=0;i<N;++i)for(unsigned j=0;j<S;++j){rows[i][0][j]=G[i][j];rows[i][1][j+S]=G[i][j];rows[i][2][j]=rows[i][2][j+S]=G[i][j];}
    unsigned count[3]={};Mat a{};uint64_t tests=0;
    auto visit=[&](auto&&self,unsigned i,unsigned seen)->void{if(i==N){assert(seen==3&&full_rank(a,N));++tests;return;}for(unsigned x=0;x<min(3u,seen+1);++x)if(count[x]<S-1){++count[x];a[i]=rows[i][x];self(self,i+1,max(seen,x+1));--count[x];}};
    visit(visit,0,0);
    assert(minors==3432&&tests==441441);
    cout<<"binary k=12: minors="<<minors<<" partitions="<<tests<<" PASS\n";
}
