// Rank-six long-class exclusion using rank-five quotient moment bounds.
// First sufficient bound and optional transport tangent from Agent44.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <vector>
using namespace std;
using I=__int128_t;using ll=long long;
constexpr int N=4096,ZMAX=3796,MAXM=40;
constexpr ll T=1LL<<18,W=1LL<<28;
ll plo[N+1][MAXM+1],phi[N+1][MAXM+1];
struct Term{int lo,hi,k,c;};
struct Core{int id,p;vector<vector<int>>aut;vector<Term>terms;vector<int>words;vector<pair<int,int>> wp;};
struct Moment{ll lo,hi;I V,E;ll Zlo,Zhi;};
using H=array<ll,MAXM+1>;
int L=24,cap=31,brank=5;ll nodes=0,deepest=0,failed=0,tests=0,tangent_pass=0,mono_fail=0;
ll ceildiv(I a,I b){return ll((a+b-1)/b);}
Moment moment(const H&h,int d,int z){
 // All unsigned positive sums fit 64 bits for M<=40, since C(1)<=binom(40,5)<2^20.
 ll s=0,S=0,m=0,M=0,A=0;
 for(int j=0;j<=d;++j){ll u=h[j]*plo[z][j],v=h[j]*phi[z][j];s+=u;S+=v;m+=u*j;M+=v*j;A+=v*j*j;}
 assert(s>0);
 ll lo=ll(I(m)*T/S),hi=ceildiv(I(M)*T,s),a=ceildiv(I(A)*T,s);
 I v=I(a)*T-I(lo)*lo;
 return{lo,hi,v,v+I(hi)*T,s,S};
}
// Signed exact lower bound from monotone coefficient transport.
bool tangent(const H&h,int d,int a,int b,Moment A,Moment B,int L,I e,int shift){
 int s=L-1;I delta=I(shift)*T;
 I suffix=I(1)<<120,sum=0;
 for(int j=d;j>=0;--j){I t=I(j+s)*T-delta;I dist=max({I(0),A.lo-t,t-B.hi});I g=dist*dist+I(j-d-1)*T*T;I f=g*(g>=0?plo[a][j]:phi[b][j]);suffix=min(suffix,f);sum+=suffix*h[j];}
 I ex=e+4*delta*delta-4*I(T)*T*(d+L);I left=ex*(ex>=0?B.Zhi:A.Zlo);I right=4*sum*(sum>=0?plo[a][s]:phi[b][s]);return left*W<right;
}
bool interval(const H&h,int d,int a,int b,Moment A,Moment B,int L,int dep,bool allow_tangent){
 ++nodes;deepest=max(deepest,ll(dep));I delta=B.hi-A.lo;assert(delta>=0);I DD=delta*delta;
 I e=4*max(A.E,B.E)+DD,v=4*max(A.V,B.V)+DD;
 I alpha=I(L-1)*T-B.hi;I m=alpha>=-T/2?alpha*(alpha+T):-I(T)*T/4;
 I k=phi[b][L-1];assert(k<W);I excess=e-4*I(T)*T*(d+L);
 if(excess*(W-k)+k*max(I(0),v-4*m)<0)return true;
 // A coarse unresolved interval can be resolved by subdivision before expensive tangent.
 if(allow_tangent&&a>0&&b-a<=32){for(int sh:{0,-2,-4,-6,-8,-10,-12,-1,-3,-5,-7,-9,-11})if(tangent(h,d,a,b,A,B,L,e,sh)){++tangent_pass;return true;}}
 if(b-a<=1)return false;
 int mid=(a+b)/2;Moment C=moment(h,d,mid);
 return interval(h,d,a,mid,A,C,L,dep+1,allow_tangent)&&interval(h,d,mid,b,C,B,L,dep+1,allow_tangent);
}
bool canonical(const Core&C,const array<int,12>&l,int filled){for(auto&a:C.aut){for(int i=0;i<filled;++i){int j=a[i];if(j>=filled)break;if(l[i]<l[j])break;if(l[i]>l[j])return false;}}return true;}
void run(const Core&C,array<int,12>&l,int pos,int M,ll&orbits,ll&simple){
 if(pos==C.p){++orbits;int q=min(C.p,6),n0=1<<q,n1=1<<(C.p-q);int S0[64]={},S1[64]={};
 // Simplicity: no nonzero weighted codeword shorter than three. Only words of support <=2 need checking.
 for(int x:C.words){if(__builtin_popcount(unsigned(x))>=3)continue;int s=0;while(x){int j=__builtin_ctz(unsigned(x));s+=l[j];x&=x-1;}if(s<3)return;}
 ++simple;++tests;for(int x=1;x<n0;++x)S0[x]=S0[x&(x-1)]+l[__builtin_ctz(unsigned(x))];for(int x=1;x<n1;++x)S1[x]=S1[x&(x-1)]+l[q+__builtin_ctz(unsigned(x))];
 int d=M-brank;H h{};for(auto t:C.terms){int j=S0[t.lo]+S1[t.hi]-t.k;assert(j>=0&&j<=M);h[j]+=t.c;}
 for(int j=0;j<brank;++j)for(int k=1;k<=M;++k)h[k]+=h[k-1];
 for(int j=0;j<=M;++j){assert(h[j]>=0);if(j>d)assert(h[j]==0);}assert(h[0]==1);
 Moment A=moment(h,d,0),B=moment(h,d,ZMAX);
 if(!interval(h,d,0,ZMAX,A,B,L,0,false)){
  ++mono_fail;for(int ell=L;ell<=55-M;++ell){if(!interval(h,d,0,ZMAX,A,B,ell,0,true)){++failed;if(failed<=1000){cerr<<"FAIL "<<C.id<<" L="<<ell<<" M="<<M<<":";for(int j=0;j<C.p;++j)cerr<<" "<<l[j];cerr<<" h:";for(int j=0;j<=d;++j)cerr<<" "<<h[j];cerr<<"\n";}break;}}
 }
 return;}
 for(int a=1;M+a+C.p-pos-1<=cap;++a){l[pos]=a;if(canonical(C,l,pos+1))run(C,l,pos+1,M+a,orbits,simple);}
}
int main(int argc,char**argv){assert(argc>=4);L=stoi(argv[2]);cap=stoi(argv[3]);assert(cap<=MAXM&&L>=2&&L<=MAXM&&L+cap==55);
 for(int z=0;z<=N;++z){plo[z][0]=phi[z][0]=W;for(int j=1;j<=MAXM;++j){plo[z][j]=plo[z][j-1]*z/N;phi[z][j]=(phi[z][j-1]*z+N-1)/N;}}
 ifstream in(argv[1]);int count;in>>brank>>count;assert(brank==5);vector<Core>cores;
 for(int c=0;c<count;++c){Core C;int A,R,B,u;in>>C.id>>C.p>>A>>R>>B;assert(C.p<=12);for(int j=0;j<C.p;++j)in>>u;C.aut.resize(A,vector<int>(C.p));for(auto&a:C.aut)for(int&x:a)in>>x;C.terms.resize(R);int mask=(1<<min(C.p,6))-1;for(auto&t:C.terms){int x;in>>x>>t.k>>t.c;t.lo=x&mask;t.hi=x>>min(C.p,6);}C.words.resize(B);for(int&x:C.words)in>>x;cores.push_back(C);}
 int first=argc>4?stoi(argv[4]):0,last=argc>5?stoi(argv[5]):count;
 for(int i=first;i<last;++i){auto&C=cores[i];array<int,12>l{};ll orbits=0,simple=0,before=failed,n=nodes;run(C,l,0,0,orbits,simple);cout<<"core "<<C.id<<" p "<<C.p<<" orbits "<<orbits<<" simple "<<simple<<" failed "<<failed-before<<" nodes "<<nodes-n<<"\n"<<flush;}
 cout<<"tests "<<tests<<" failed "<<failed<<" nodes "<<nodes<<" tangent_pass "<<tangent_pass<<" mono_fail "<<mono_fail<<" maxdepth "<<deepest<<"\n";return failed?1:0;}
