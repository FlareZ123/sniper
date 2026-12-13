// A unique-largest-complement certificate allowing one arbitrarily shaped large arm.
// The smaller arms are certified by a product over all their possible profiles.
#include "ring30.hpp"
#include <set>
using U64=uint64_t;
bool zero(const V&v){return std::all_of(v.begin(),v.end(),[](const Z&z){return z==0;});}
U64 mix(U64 z){z^=z>>30;z*=0xbf58476d1ce4e5b9ULL;z^=z>>27;z*=0x94d049bb133111ebULL;return z^(z>>31);}
U64 keyv(const V&v){U64 x=0x9e3779b97f4a7c15ULL;for(const Z&z:v)x=mix(x^mpz_get_ui(z.get_mpz_t()));return x;}
struct Entry{U64 key,code;};
struct Table{std::vector<Entry>a;size_t mask;Table(size_t n):a(2*n),mask(2*n-1){assert(n&&!(n&(n-1)));}void put(U64 key,U64 m){size_t i=mix(key)&mask;while(a[i].code)i=(i+1)&mask;a[i]={key,m+1};}template<class F>void get(U64 key,F f){size_t i=mix(key)&mask;while(a[i].code){if(a[i].key==key)f(a[i].code-1);i=(i+1)&mask;}}};
Z determinant(std::vector<V> A){int n=A.size();Z prev=1;int sign=1;for(int k=0;k<n-1;k++){int p=k;while(p<n&&A[p][k]==0)p++;if(p==n)return 0;if(p!=k){std::swap(A[p],A[k]);sign=-sign;}Z pivot=A[k][k];for(int i=k+1;i<n;i++){for(int j=k+1;j<n;j++){Z z=A[i][j]*pivot-A[i][k]*A[k][j];assert(mpz_divisible_p(z.get_mpz_t(),prev.get_mpz_t()));A[i][j]=z/prev;}A[i][k]=0;}prev=pivot;}return sign*A[n-1][n-1];}
Z norm(Ring&r,const V&P){if(r.D==1)return P[0];std::vector<V>A(r.D,V(r.D));V v=P;for(int j=0;j<r.D;j++){for(int i=0;i<r.D;i++)A[i][j]=v[i];if(j+1<r.D)v=r.product(v,r.X[1]);}return normmod(determinant(std::move(A)),r.r.N);}
Z residual_modulus(Ring&r,const V&P){Z d=norm(r,P),g;mpz_gcd(g.get_mpz_t(),d.get_mpz_t(),r.r.N.get_mpz_t());return r.r.N/g;}
V H0(Ring&r,int a,int w){return r.product(r.product(r.X[mod(-M-w,r.r.K)],r.binom(-a)),r.inverse(-a-M-w));}
V H0inv(Ring&r,int a,int w){return r.product(r.product(r.X[mod(M+w,r.r.K)],r.binom(-a-M-w)),r.inverse(-a));}
V ratio(Ring&r,int s,int w){return r.product(r.binom(M-s),r.inverse(-s-w));}
V ratioinv(Ring&r,int s,int w){return r.product(r.binom(-s-w),r.inverse(M-s));}
struct Stats{U64 weights=0,first=0,second=0,fp=0,normhit=0,exact=0;};
// Return whether P*(1-H) is nonzero for all profiles with this mass and weight.
// Scalar determinant relation: P(1-H)=0 => Norm(P)(1-H)=0; hence H=1 modulo
// D=N/gcd(N,Norm(P)), so Norm(H)=1 modulo D. If D is too small use the full
// scaled ring meet-in-the-middle directly, without dividing by P.
bool row(Ring&r,int A,int w,const V&P,const Z&D,Stats&c){
 int n=A-1,k=n/2,m=n-k;assert(n<63);U64 L=U64(1)<<k,U=U64(1)<<m;Table tab(L);c.weights++;
 V t=H0(r,A,w);std::vector<V> rr(n);for(int j=0;j<n;j++)rr[j]=ratio(r,j+1,w);
 auto verify=[&](U64 a,U64 b){V h=t;U64 mask=a|(b<<k);for(int j=0;j<n;j++)if((mask>>j)&1)h=r.product(h,rr[j]);if(zero(r.product(P,r.subtract(r.one,h)))){c.exact++;std::cout<<"H "<<r.r.A<<' '<<A<<' '<<w<<' '<<mask<<'\n';}};
 // A scalar quotient is exact if ring degree 1. For a large quotient, a norm
 // equality is a sparse necessary prefilter; every hit is replayed in R.
 if(D>1&&(r.D==1||mpz_sizeinbase(D.get_mpz_t(),2)>=40)){
  const R&z=r.r;Z T=mul(mul(z.powers[mod(-(long)(M+w)*z.ph,z.t)],z.norms[mod(-A,z.K)],z.N),z.inorms[mod(-A-M-w,z.K)],z.N)%D;
  std::vector<Z> Rr(n),Ri(n);for(int j=0;j<n;j++){int s=j+1;Rr[j]=mul(z.norms[mod(-s-w,z.K)],z.inorms[mod(M-s,z.K)],z.N)%D;Ri[j]=inv(Rr[j],D);}
  std::vector<Z> stack(n);Z one=1;
  auto first=[&](auto&&self,int i,U64 mask,const Z&val)->void{if(i==k){tab.put(mpz_get_ui(val.get_mpz_t()),mask);c.first++;return;}self(self,i+1,mask,val);mpz_mul(stack[i].get_mpz_t(),val.get_mpz_t(),Rr[i].get_mpz_t());mpz_mod(stack[i].get_mpz_t(),stack[i].get_mpz_t(),D.get_mpz_t());self(self,i+1,mask|(U64(1)<<i),stack[i]);};first(first,0,0,one);
  auto second=[&](auto&&self,int i,U64 mask,const Z&val)->void{if(i==m){c.second++;tab.get(mpz_get_ui(val.get_mpz_t()),[&](U64 a){c.fp++;Z z=1;for(int j=0;j<k;j++)if((a>>j)&1)z=mul(z,Rr[j],D);if(z==val){c.normhit++;verify(a,mask);}});return;}self(self,i+1,mask,val);mpz_mul(stack[k+i].get_mpz_t(),val.get_mpz_t(),Ri[k+i].get_mpz_t());mpz_mod(stack[k+i].get_mpz_t(),stack[k+i].get_mpz_t(),D.get_mpz_t());self(self,i+1,mask|(U64(1)<<i),stack[k+i]);};second(second,0,0,T);
 }else{
  std::vector<V> ri(n);for(int j=k;j<n;j++)ri[j]=ratioinv(r,j+1,w);V target=r.product(P,H0inv(r,A,w));
  auto first=[&](auto&&self,int i,U64 mask,const V&val)->void{if(i==k){tab.put(keyv(val),mask);c.first++;return;}self(self,i+1,mask,val);V next=r.product(val,rr[i]);self(self,i+1,mask|(U64(1)<<i),next);};first(first,0,0,P);
  auto second=[&](auto&&self,int i,U64 mask,const V&val)->void{if(i==m){c.second++;tab.get(keyv(val),[&](U64 a){c.fp++;V z=P;for(int j=0;j<k;j++)if((a>>j)&1)z=r.product(z,rr[j]);if(z==val){c.normhit++;verify(a,mask);}});return;}self(self,i+1,mask,val);V next=r.product(val,ri[k+i]);self(self,i+1,mask|(U64(1)<<i),next);};second(second,0,0,target);
 }
 return c.exact==0;
}
void scan(int W,int cap,int large){
 Ring r(W);int L=std::min(cap,W-cap-1);if(L<=0)return;std::vector<V> all(L+1,r.one);std::vector<U64>count(L+1,0);
 for(int w=1;w<=121;w++)if(w!=120){std::vector<V>rat(L);for(int s=1;s<L;s++)rat[s]=ratio(r,s,w);for(int A=1;A<=L;A++){
  V T=H0(r,A,w),P=r.one;auto rec=[&](auto&&self,int s,const V&H)->void{if(s==A){P=r.product(P,r.subtract(r.one,H));count[A]++;return;}self(self,s+1,H);V next=r.product(H,rat[s]);self(self,s+1,next);};rec(rec,1,T);all[A]=r.product(all[A],P);
 }}for(int a=1;a<=L;a++)assert(count[a]==120*(U64(1)<<(a-1)));
 // P[j] contains each possible smaller-arm profile of mass <=j with
 // multiplicity four, enough for at most four other arms.
 std::vector<V> all4(L+1,r.one);V acc=r.one;for(int a=1;a<=L;a++){acc=r.product(acc,all[a]);V sq=r.product(acc,acc);all4[a]=r.product(sq,sq);}
 for(int A=cap+1;A<=std::min(large,W-1);A++){int rem=W-A;if(rem>4*cap)continue;V P=all4[std::min(L,rem)];Z D=residual_modulus(r,P);Stats c;bool success=!zero(P);if(success){for(int w=1;w<=121;w++)if(w!=120){if(!row(r,A,w,P,D,c)){success=false;break;}}}
  if(success){assert(c.weights==120&&c.first==120*(U64(1)<<((A-1)/2))&&c.second==120*(U64(1)<<((A-1)-(A-1)/2))&&c.exact==0);}
  std::cout<<"D "<<W<<' '<<A<<' '<<r.D<<' '<<mpz_sizeinbase(D.get_mpz_t(),2)<<' '<<c.weights<<' '<<c.first<<' '<<c.second<<' '<<c.fp<<' '<<c.normhit<<' '<<c.exact<<' '<<success<<'\n'<<std::flush;
 }
}
int main(int argc,char**argv){int lo=argc>1?atoi(argv[1]):14,hi=argc>2?atoi(argv[2]):25,cap=argc>3?atoi(argv[3]):12,large=argc>4?atoi(argv[4]):30;assert(cap>=1&&cap<=20&&large>cap&&large<=48);for(int W=lo;W<=hi;W++)scan(W,cap,large);}
