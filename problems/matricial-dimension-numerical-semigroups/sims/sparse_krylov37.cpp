// Exact O(p^2) search, all factorization types; prime-field nondegenerate a,b,c.
// Output normalized (u,v,W) and the monic common gcd, ascending coefficients.
#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <cstdlib>
#include <cstdint>
using namespace std;
using A=array<int,8>; using P=vector<int>;
struct F {
 int p,u=0,v=0; vector<int> inv;
 F(int p):p(p),inv(p){inv[1]=1;for(int i=2;i<p;i++)inv[i]=(int64_t)(p-p/i)*inv[p%i]%p;}
 inline int md(int64_t x)const{int r=x%p;return r<0?r+p:r;}
 A mul(const A& a,const A& b)const{
  int64_t c[15]={};
  for(int i=0;i<8;i++)for(int j=0;j<8;j++)c[i+j]+=(int64_t)a[i]*b[j];
  for(int j=14;j>=8;j--){int r=md(c[j]);c[j-1]-=r;c[j-7]-=(int64_t)r*u;c[j-8]-=(int64_t)r*v;}
  A out{};for(int i=0;i<8;i++)out[i]=md(c[i]);return out;
 }
 A mul_linear(const A& a,int c,int d)const{
  // a*(c+d*x)
  A out{};int z=md((int64_t)d*a[7]);
  for(int i=0;i<8;i++)out[i]=md((int64_t)c*a[i]+(i?(int64_t)d*a[i-1]:0)-(i==0?(int64_t)z*v:i==1?(int64_t)z*u:i==7?z:0));return out;
 }
 A M()const{
  A x8{};x8[0]=md(-v);x8[1]=md(-u);x8[7]=p-1;
  A x16=mul(x8,x8),x32=mul(x16,x16);
  return mul_linear(x32,md(-v),md(-u));
 }
 P annihilator(const A&M)const{
  // Columns M^0..M^5. A dependence at first j gives its monic minimal polynomial.
  A piv[8]{}, rep[8]{}; bool used[8]={}; A x{};x[0]=1;
  for(int j=0;j<=5;j++){
   A y=x, r{};r[j]=1; bool found=false;
   for(int i=0;i<8;i++)if(y[i]){
    if(used[i]){int z=y[i];for(int k=i;k<8;k++)y[k]=md(y[k]-(int64_t)z*piv[i][k]);for(int k=0;k<=j;k++)r[k]=md(r[k]-(int64_t)z*rep[i][k]);}
    else{int z=inv[y[i]];for(int k=i;k<8;k++)piv[i][k]=md((int64_t)z*y[k]);for(int k=0;k<=j;k++)rep[i][k]=md((int64_t)z*r[k]);used[i]=true;found=true;break;}
   }
   if(!found){P out(r.begin(),r.begin()+j+1);if(out.back()!=1)abort();return out;}
   if(j<5)x=mul(x,M);
  }
  return {};
 }
 void trim(P& a)const{while(!a.empty()&&!a.back())a.pop_back();}
 P rem(P a,const P& b)const{
  if(b.empty())abort();trim(a);int z=inv[b.back()];
  while(a.size()>=b.size()){int r=md((int64_t)a.back()*z),i=(int)(a.size()-b.size());for(int j=0;j<(int)b.size();j++)a[i+j]=md(a[i+j]-(int64_t)r*b[j]);trim(a);}return a;
 }
 P gcd(P a,P b)const{trim(a);trim(b);while(!b.empty()){P c=rem(a,b);a=b;b=c;}if(!a.empty()){int z=inv[a.back()];for(int& x:a)x=md((int64_t)x*z);}return a;}
 int eval(const P& a,int x)const{int r=0;for(int j=(int)a.size()-1;j>=0;j--)r=md((int64_t)r*x+a[j]);return r;}
};
static bool prime(int p){if(p<2)return false;for(int i=2;i*i<=p;i++)if(p%i==0)return false;return true;}
int main(int argc,char**argv){int lo=argc>1?atoi(argv[1]):2,hi=argc>2?atoi(argv[2]):500;
 for(int p=lo;p<=hi;p++)if(prime(p)){
  F f(p);long long deficient=0,solutions=0,examined=0;
  for(int u=1;u<p;u++)for(int v=0;v<p;v++){
   f.u=u;f.v=v;examined++;A M=f.M();P h=f.annihilator(M);if(h.empty())continue;deficient++;
   for(int W=1;W<p;W++)if(f.eval(h,W)==0){P T(9);T[0]=v;T[1]=u;T[7]=T[8]=1;P B(M.begin(),M.end());B[0]=f.md(B[0]-W);P g=f.gcd(T,B);if(g.size()<5)continue;
    solutions++;cout<<"solution "<<p<<" "<<u<<" "<<v<<" "<<W<<" "<<g.size()-1;for(int x:g)cout<<" "<<x;cout<<"\n";
   }
  }
  cerr<<"prime "<<p<<" examined "<<examined<<" deficient "<<deficient<<" solutions "<<solutions<<"\n";
 }
}
