// BGGH exponent-nine final group C9^2 x C3, exact graded-span certificate.
// g++ -O3 -std=c++17 ExponentNine53Layers.cpp -o layers && ./layers
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
using namespace std;
// A vector over F3 has disjoint masks for coefficients 1 and 2.
struct V {uint32_t a=0,b=0;};
V add(V x,V y){return {(~(x.a|x.b)&y.a)|(x.a&~(y.a|y.b))|(x.b&y.b),(~(x.a|x.b)&y.b)|(x.b&~(y.a|y.b))|(x.a&y.a)};}
V scale2(V x){return {x.b,x.a};}
// Degree d monomials x^j y^(d-j), max(0,d-8)<=j<=min(8,d).
struct Space{array<array<V,9>,17> v{};int dim=0;
 void insert(int d,V x){while(x.a|x.b){int i=__builtin_ctz(x.a|x.b);V &y=v[d][i];if(!(y.a|y.b)){y=(x.a>>i&1)?x:scale2(x);++dim;return;}x=add(x,(x.a>>i&1)?scale2(y):y);}}
};
const int a[4]={1,0,1,1},b[4]={0,1,1,2};
// Multiply by x^j y^(k-j), discarding x^9 or y^9 multiples.
V mono_shift(V x,int d,int j,int k){int lo=max(0,d-8),hi=min(8,d),l=max(lo,max(0,d+k-8)-j),h=min(hi,min(8,d+k)-j);if(l>h)return {};uint32_t mask=((1u<<(h-lo+1))-1)^((1u<<(l-lo))-1);int s=j+lo-max(0,d+k-8);x.a&=mask;x.b&=mask;if(s>=0)return {x.a<<s,x.b<<s};return {x.a>>-s,x.b>>-s};}
// S <- S + L_l^k S, for k=1 or 3 (Frobenius).
void extend(Space &s,int l,int k){assert(k==1||k==3);for(int d=16-k;d>=0;--d)for(int j=0;j<9;++j){V x=s.v[d][j];if(!(x.a|x.b))continue;V y{};if(a[l])y=mono_shift(x,d,k,k);if(b[l]){V z=mono_shift(x,d,0,k);y=add(y,b[l]==1?z:scale2(z));}s.insert(d+k,y);}}
int tab[16][6561], pw[4]={1,9,81,729};
void gen(Space s,int l,int key,int t){if(l==4){tab[t][key]=s.dim;return;}for(int n=0;n<9;++n){gen(s,l+1,key+n*pw[l],t);extend(s,l,1);}}
int dim(int t,array<int,4> n){int key=0;for(int l=0;l<4;++l){assert(n[l]>=0);key+=min(n[l],8)*pw[l];}return tab[t][key];}
// Exact minimum over removals of k primitive terms. Dimension is monotone,
// so this also bounds every removal of at most k terms.
int worst(int t,array<int,4> n,int k){assert(k<=n[0]+n[1]+n[2]+n[3]);if(!k)return dim(t,n);int v=81;for(int j=0;j<4;++j)if(n[j]){--n[j];v=min(v,worst(t,n,k-1));++n[j];}return v;}
int F(int m){return (m+1)*(m+1)/4+1;}
int cap(int m,int subgroup,int q){int a=-1;for(int k=0;k<m;++k)if(F(k)<subgroup&&q*F(k)<F(m))a=k;return a;}
int main(){for(int t=0;t<16;++t){Space s;s.insert(0,{1,0});for(int l=0;l<4;++l)if(t>>l&1)extend(s,l,3);gen(s,0,0,t);}assert(dim(0,{8,8,0,0})==81);assert(dim(0,{3,4,0,0})==20);assert(dim(0,{9,0,0,0})==9);
 long cnt=0,rows=0;for(int m=13;m<=31;++m){int A=-1;for(int k=0;k<m;++k)if(F(k)<81&&min(3,m-k+1)*F(k)<F(m))A=k;
 // All rank<=3 elementary quotients are full, by Fourier inversion.
 assert(m-A>=7);int C0=cap(m,9,27),C1=cap(m,27,9),C2=cap(m,81,3),maxTors=cap(m,27,9);assert(C2==A);
 long here=0;int margin=243;
 for(int z=0;z<=C0;++z)for(int P=max(2,m-maxTors);P<=m-z;++P){++rows;int nT=m-z-P,target=min(243,F(m));int capblock=min(A-z-nT,3*(C1-z));if(nT>C1-z)continue;
 // GL(2,3) induces all S4 permutations of its projective directions.
 for(int x=min(capblock,P);x>=0;--x)for(int y=min(x,P-x);y>=0;--y)for(int w=min(y,P-x-y);w>=0;--w){int v=P-x-y-w;if(v<0||v>w)continue;array<int,4> n={x,y,w,v};
 for(int t=0;t<16;++t)if(__builtin_popcount((unsigned)t)==z){++cnt;++here;int k1=nT>=1?0:3,k2=nT>=2?0:nT==1?3:6;int lb=dim(t,n)+worst(t,n,k1)+worst(t,n,k2);assert(lb>=target);margin=min(margin,lb-target);}
 }}printf("m=%d, profiles=%ld, min margin=%d\n",m,here,margin);
 }printf("PASS: %ld parameter pairs; %ld block profiles\n",rows,cnt);}
