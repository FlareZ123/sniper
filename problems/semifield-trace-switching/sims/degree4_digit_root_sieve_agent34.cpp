// Independent exact certificate for the finite odd-degree-four classification.
// C++17; g++ -O3 -std=c++17 ... && ./a.out
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using ll=long long;
struct Field {
  int p,h,q,Q,N,S,prim=0;
  vector<int> E,L,addH,tr,fq;
  Field(int qq):q(qq) {
    p=2;while(q%p)++p; h=0;int t=q;while(t%p==0)t/=p,++h;assert(t==1&&p%2);
    S=q*q;Q=S*S;N=Q-1;
    addH.resize(S*S);
    for(int a=0;a<S;++a)for(int b=0;b<S;++b){int x=a,y=b,v=0,w=1;for(int i=0;i<2*h;++i){v+=((x%p+y%p)%p)*w;x/=p;y/=p;w*=p;}addH[a*S+b]=v;}
    E.resize(N);L.resize(Q,-1);
    // Multiplication by X modulo X^(4h)+f.  A complete nonzero cycle proves
    // both irreducibility of the modulus and primitivity of X.
    for(int f=1;f<Q;++f){if(f%p==0)continue; vector<int> red(p); for(int c=1;c<p;++c){int y=f,v=0,w=1;for(int i=0;i<4*h;++i){v+=((p-c*(y%p)%p)%p)*w;y/=p;w*=p;}red[c]=v;}
      int v=1,j=0;do {E[j++]=v;v=add((v%(Q/p))*p,red[v/(Q/p)]);}while(v!=1&&v!=0&&j<N);if(j==N&&v==1){prim=f;break;}}
    assert(prim>0);for(int i=0;i<N;++i){assert(E[i]&&L[E[i]]==-1);L[E[i]]=i;}assert(L[1]==0);
    fq.push_back(0);for(int i=0;i<q-1;++i)fq.push_back(E[i*N/(q-1)]);sort(fq.begin(),fq.end());
    vector<int> ind(Q,-1);for(int i=0;i<q;++i)ind[fq[i]]=i;
    tr.resize(N);for(int i=0;i<N;++i){int u=i,v=0;for(int j=0;j<4;++j){v=add(v,E[u]);u=(ll)u*q%N;}assert(ind[v]>=0);tr[i]=ind[v];}
  }
  int add(int a,int b)const{return addH[(a%S)*S+b%S]+S*addH[(a/S)*S+b/S];}
  int mul(int a,int b)const{return !a||!b?0:E[(L[a]+L[b])%N];}
  int pw(int a,ll j)const{if(!j)return 1;if(!a){assert(j>0);return 0;}return E[mod((ll)L[a]*j)];}
  int mod(ll j)const{j%=N;return j<0?j+N:j;}
  int eval(const vector<int>&pol,int z)const{int v=0;for(int j=(int)pol.size()-1;j>=0;--j)v=add(mul(v,z),pol[j]);return v;}
};
int main(){for(int q:{3,5,7,9,11,13,17,19,23,25,27,29,31}){
  Field F(q);int p=F.p,m=(p-1)/2,M=(q-1)/2,H=(q-1)/(p-1),N=F.N,n=N/(q-1);
  vector<vector<int>> C(p,vector<int>(p));for(int i=0;i<p;++i){C[i][0]=1;for(int j=1;j<=i;++j)C[i][j]=(C[i-1][j]+C[i-1][j-1])%p;}
  auto bin=[&](int a,int b){return b<0||b>a?0:C[a][b];};
  auto coeff=[&](int u,int v){vector<int> a(v+1);for(int j=0;j<=v;++j)a[j]=((v%2?p-1:1)*bin(p-1-v,u-j)*bin(v,j))%p;return a;};
  auto A=coeff(m,m-1),P=coeff(m,m),W=coeff(m+1,m-1);
  // Alternating coefficient P_m(d^{q^2+1}/a^{q^2+1}); sign irrelevant.
  vector<char> alt(q*q-1);for(int i=0;i<q*q-1;++i)alt[i]=F.eval(P,F.E[i*(q*q+1)])==0;
  vector<int> zroots;for(int l=0;l<N;++l){int z=F.E[l],a=F.eval(A,z),b=F.eval(P,z);if(a==0||(F.h>1&&b==0))zroots.push_back(l);}
  vector<vector<int>> tp(q,vector<int>(q));vector<int> fi(F.Q,-1);for(int i=0;i<q;++i)fi[F.fq[i]]=i;for(int i=0;i<q;++i)for(int j=0;j<q;++j){tp[i][j]=fi[F.add(F.fq[i],F.fq[j])];assert(tp[i][j]>=0);}
  vector<int> ex1(n),ex2(n),ex3(n);for(int j=0;j<n;++j){ex1[j]=F.mod((ll)j*(q-1));ex2[j]=F.mod((ll)j*(q*q-1));ex3[j]=F.mod((ll)j*(q*q*q-1));}
  ll after_alt=0,after_central=0,zero_free=0,trace_steps=0;unsigned full=(1u<<q)-1u;int nr=gcd(q-1,4);
  for(int r=0;r<nr;++r)for(int zl:zroots){int z=F.E[zl];int pp=F.eval(P,z),ww=F.eval(W,z);int U=F.pw(pp,H),V=F.mul(ww,F.pw(pp,H-1));
    if((U==0)!=(V==0))continue;
    for(int b=0;b<N;++b){int d=F.mod((ll)zl+(q+1LL)*b-q*r);
      if(!alt[(d-r+N)%(q*q-1)])continue;++after_alt;
      if(U&&F.mod(((ll)M*(q+1)-((ll)(M+1)*q*q*q+M-1))*b+F.L[U]-(ll)q*q*q*F.L[V]-N/2)!=0)continue;
      ++after_central; unsigned seen=0;int j=0;
      for(;j<n&&seen!=full;++j){int x=ex1[j]+r,y=ex2[j]+b,z=ex3[j]+d;if(x>=N)x-=N;if(y>=N)y-=N;if(z>=N)z-=N;int t=tp[tp[F.tr[x]][F.tr[y]]][F.tr[z]];seen|=1u<<t;}
      trace_steps+=j;if(seen!=full){++zero_free;cerr<<"FAIL q="<<q<<" logs="<<r<<","<<b<<","<<d<<" missing="<<(full^seen)<<"\n";}
    }
  }
  cout<<"q="<<q<<" primitive-low="<<F.prim<<" zroots="<<zroots.size()<<" alt="<<after_alt<<" central="<<after_central<<" trace_steps="<<trace_steps<<" zero_free="<<zero_free<<"\n"<<flush;assert(zero_free==0);
}}
