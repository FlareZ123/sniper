// Exhaustive normalized Frobenius-equivariant commutative division products
// F_7 + F_(7^4), with unit (1,0) and automorphism (s,x)->(s,zeta*x).
#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <cassert>
#include <random>
#include <cstdint>
using namespace std;
constexpr int p=7,Q=2401,VQ=16807;int pw[]={1,7,49,343,2401};
using V=array<int,5>;using M=array<uint8_t,25>;
vector<array<int,4>> dig(Q);vector<uint16_t> addtab(Q*Q),multab(Q*Q);int fp[4][Q],invp[7];
int add(int a,int b){return addtab[a*Q+b];}int mul(int a,int b){return multab[a*Q+b];}
int power(int a,int k){int b=1;while(k){if(k&1)b=mul(a,b);a=mul(a,a);k>>=1;}return b;}
int mod(int x){x%=p;return x<0?x+p:x;}
int pack(const array<int,4>&x){int v=0;for(int i=0;i<4;i++)v+=mod(x[i])*pw[i];return v;}
void initialize(){for(int a=0;a<Q;a++)for(int i=0;i<4;i++)dig[a][i]=a/pw[i]%p;
 for(int a=0;a<Q;a++)for(int b=0;b<Q;b++){array<int,4> v{};for(int i=0;i<4;i++)v[i]=dig[a][i]+dig[b][i];addtab[a*Q+b]=pack(v);int z[7]={};for(int i=0;i<4;i++)for(int j=0;j<4;j++)z[i+j]+=dig[a][i]*dig[b][j];for(int i=6;i>=4;i--)for(int j=1;j<=4;j++)z[i-j]-=z[i];for(int i=0;i<4;i++)v[i]=z[i];multab[a*Q+b]=pack(v);}
 for(int a=0;a<Q;a++){fp[0][a]=a;for(int i=1;i<4;i++)fp[i][a]=power(fp[i-1][a],p);assert(power(fp[3][a],p)==a);if(a)assert(power(a,Q-1)==1);}for(int i=1;i<p;i++)for(int j=1;j<p;j++)if(i*j%p==1)invp[i]=j;
}
struct P{int a,b,c;};
int prod(const P&u,int v,int w){int s=v%p,x=v/p,t=w%p,y=w/p;int r=mul(u.c,add(mul(x,fp[2][y]),mul(fp[2][x],y)));r=add(r,fp[1][r]);assert(r<p);r=(r+s*t)%p;int z=add(add(mul(s,y),mul(t,x)),add(mul(fp[1][u.b],add(mul(fp[1][x],fp[2][y]),mul(fp[2][x],fp[1][y]))),mul(fp[3][u.a],mul(fp[3][x],fp[3][y]))));return r+p*z;}
void col(M&A,int j,int v){for(int i=0;i<5;i++){A[5*i+j]=v%p;v/=p;}}
M mat(const P&u,int v){M A{};for(int j=0;j<5;j++)col(A,j,prod(u,v,pw[j]));return A;}
bool nonsing(M A){for(int i=0;i<5;i++){int j=i;while(j<5&&!A[5*j+i])j++;if(j==5)return false;if(j!=i)for(int k=i;k<5;k++)swap(A[5*i+k],A[5*j+k]);int v=invp[A[5*i+i]];for(int j=i+1;j<5;j++){int c=p-A[5*j+i]*v%p;if(c==p)continue;for(int k=i+1;k<5;k++)A[5*j+k]=(A[5*j+k]+c*A[5*i+k])%p;}}return true;}
P transform(P u,int l){return {mul(u.a,power(l,(Q-1+2-p)%(Q-1))),mul(u.b,power(l,(Q-1+1+p-p*p*p)%(Q-1))),mul(u.c,power(l,1+p*p))};}
int main(){initialize();int g=2;while(power(g,1200)==1||power(g,800)==1||power(g,480)==1)g++;assert(power(g,2400)==1);cerr<<"primitive "<<g<<endl;vector<int> C;for(int c=1;c<Q;c++)if(fp[2][c]==c)C.push_back(c);assert(C.size()==48);vector<P> cand;
 for(int i=0;i<5;i++){int a=power(g,i);for(int b=0;b<Q;b++)for(int c:C)cand.push_back({a,b,c});}
 for(int i=0;i<5;i++){int b=power(g,i);for(int c:C)cand.push_back({0,b,c});}for(int c:C)cand.push_back({0,0,c});
 cerr<<"initial "<<cand.size()<<endl;assert(cand.size()==576528);vector<int> points;for(int v=1;v<VQ;v++){int z=v;while(z%p==0)z/=p;if(z%p==1&&v!=1)points.push_back(v);}assert(points.size()==2800);shuffle(points.begin(),points.end(),mt19937(719));
 for(int i=0;i<(int)points.size()&&!cand.empty();i++){int x=points[i];vector<P> next;for(auto u:cand)if(nonsing(mat(u,x)))next.push_back(u);cand.swap(next);if(i<20||i%100==99||i==2799)cerr<<i+1<<" remain "<<cand.size()<<endl;}
 vector<P> reps;auto eq=[](P u,P v){return u.a==v.a&&u.b==v.b&&u.c==v.c;};for(auto u:cand){bool seen=false;for(auto v:reps)for(int l=1;l<Q&&!seen;l++)if(eq(u,transform(v,l)))seen=true;if(!seen)reps.push_back(u);}cout<<"survivors "<<cand.size()<<" distinct equivariant isomorphism classes "<<reps.size()<<endl;for(auto u:reps){int stab=0;for(int l=1;l<Q;l++)if(eq(u,transform(u,l)))stab++;cout<<u.a<<" "<<u.b<<" "<<u.c<<" stabilizer "<<stab<<endl;}
 assert(cand.size()==12&&reps.size()==12);return 0;
}
