#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using I=int64_t;
I ipow(I a,int b){I r=1;while(b--)r*=a;return r;}
struct Field{
 int p,d,Q,n; vector<int> lg,ex; vector<int> coeff;
 Field(int p_,int d_):p(p_),d(d_),Q(ipow(p,d)),n(Q-1),lg(Q,-1),ex(n),coeff(d){
  // Find a monic polynomial for which multiplication by x cycles through every
  // nonzero residue. This directly certifies primitive/irreducible modulus.
  for(int m=1;m<Q;m++){
   if(m%p==0)continue;int u=m;for(int i=0;i<d;i++){coeff[i]=u%p;u/=p;}
   int x=1,j=0; do{ex[j++]=x;x=xtime(x);}while(x!=1 && x!=0 && j<n);
   if(j==n && x==1){for(int k=0;k<n;k++){assert(lg[ex[k]]==-1);lg[ex[k]]=k;}break;}
  }
  assert(lg[1]==0);for(int x=1;x<Q;x++)assert(lg[x]>=0);
 }
 int xtime(int x)const{int top=x/(Q/p);x=(x%(Q/p))*p;if(!top)return x;int r=0,k=1;for(int i=0;i<d;i++){int a=x%p;x/=p;r+=((a+p*p-top*coeff[i])%p)*k;k*=p;}return r;}
 int add(int x,int y)const{if(p==2)return x^y;int r=0,k=1;for(int i=0;i<d;i++){r+=((x%p+y%p)%p)*k;x/=p;y/=p;k*=p;}return r;}
 int sub(int x,int y)const{if(p==2)return x^y;int r=0,k=1;for(int i=0;i<d;i++){r+=((x%p+p-y%p)%p)*k;x/=p;y/=p;k*=p;}return r;}
 int mul(int x,int y)const{return !x||!y?0:ex[(lg[x]+lg[y])%n];}
 int divi(int x,int y)const{assert(y);return !x?0:ex[(lg[x]+n-lg[y])%n];}
 int powr(int x,I k)const{return !x?(k?0:1):ex[(I(lg[x])*(k%n))%n];}
};
void check(int p,int f){
 int q=ipow(p,f),Q=ipow(q,3),M=q*q+q+1;
 Field E(p,6*f);int stepK=E.n/(Q-1),stepL=E.n/(q*q-1),stepF=E.n/(q-1);
 auto inK=[&](int x){return x==0||E.lg[x]%stepK==0;};
 auto inL=[&](int x){return x==0||E.lg[x]%stepL==0;};
 auto inF=[&](int x){return x==0||E.lg[x]%stepF==0;};
 auto normL=[&](int x){return E.powr(x,stepL);};
 auto normF=[&](int x){assert(inK(x));return E.powr(x,M);};
 int ell=E.ex[stepL];int delta=E.sub(ell,E.powr(ell,Q));assert(delta);
 auto imag=[&](int x){int y=E.divi(E.sub(x,E.powr(x,Q)),delta);assert(inK(y));return y;};
 vector<int> ts,bs;for(int j=0;j<M;j++)ts.push_back(E.ex[j*(E.n/M)]);
 for(int j=0;j<=q;j++)bs.push_back(E.ex[j*stepL]);
 uint64_t pairs=0,good=0,goodK=0,goodIndependent=0,goodSeparated=0;
 for(int alpha=0;alpha<E.Q;alpha++){
  // Direct oracle: mark exactly the beta classes for which some norm-one t
  // gives beta*norm_L(alpha-t) in F. beta here IS norm_L(b), not b.
  vector<bool> bad(q+1,false);
  for(int t:ts){int a=E.sub(alpha,t);if(!a){for(int j=0;j<=q;j++)bad[j]=true;break;}int n=normL(a);assert(inL(n));int k=(E.lg[n]/stepL)%(q+1);bad[(q+1-k)%(q+1)]=true;}
  int an=normL(alpha),k=0,l=0,k0=0,D=0;
  if(alpha&&!inK(alpha)){for(int v:bs){int z=E.divi(alpha,v);if(inK(z)){l=v;k=z;k0=normF(k);D=E.powr(l,q+1);assert(inF(D));break;}}}
  for(int j=0;j<=q;j++){
   int beta=bs[j];bool exact=!bad[j];pairs++;good+=exact;
   if(exact&&inK(alpha))goodK++;
   if(exact&&!inK(alpha))goodIndependent++;
   if(exact&&l)goodSeparated++;
   // Independent cubic factor formula.
   int c=imag(E.mul(beta,E.sub(an,1))),A=0,B=0;
   if(alpha){A=E.sub(0,imag(E.mul(beta,E.divi(an,alpha))));B=imag(E.mul(beta,alpha));}
   bool cubic=false;
   if(!A&&!B)cubic=c!=0;
   else if(A&&B){int ab=E.mul(A,B);cubic=inF(ab)&&c!=0&&E.mul(c,ab)==E.add(normF(A),normF(B));}
   assert(cubic==exact);
   // Explicit separated-factor classification, independent of cubic test.
   bool normal=false;
   if(inK(alpha))normal=!inF(beta)&&normF(alpha)!=1;
   else if(l){int u=imag(E.mul(beta,E.mul(l,l))),v=imag(E.mul(beta,l));assert(inF(u)&&inF(v));
     normal=u&&v&&E.mul(E.mul(k0,D),u)==v&&E.mul(E.mul(k0,k0),E.powr(D,3))!=1;
   }
   assert(normal==exact);
  }
 }
 assert(goodIndependent==goodSeparated);
 assert(goodK==uint64_t(q)*(Q-M));
 assert(goodIndependent==uint64_t(M)*(q%2?(q-1)*(q-1):q*(q-2)));
 cout<<"q="<<q<<" E="<<E.Q<<" beta-class pairs="<<pairs<<" good="<<good<<" K-dependent="<<goodK<<" independent="<<goodIndependent<<" separated="<<goodSeparated<<" PASS\n";
}
int main(){for(auto [p,f]:vector<pair<int,int>>{{2,1},{3,1},{2,2},{5,1},{7,1},{2,3},{3,2}})check(p,f);}
