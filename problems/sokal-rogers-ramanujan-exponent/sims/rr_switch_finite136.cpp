// Exact all-parameter finite-degree sign certificates for the first RR exponent switch.
// g++ -O3 -std=c++17 rr_switch_finite136.cpp -lgmpxx -lgmp -o rr_switch
#include <gmpxx.h>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <array>
#include <map>
#include <string>
#include <algorithm>
using namespace std; using Z=mpz_class;
int tri(int j){return j*(j-1)/2;}
Z powz(Z a,unsigned n){Z r;mpz_pow_ui(r.get_mpz_t(),a.get_mpz_t(),n);return r;}
Z fac(int n){Z r;mpz_fac_ui(r.get_mpz_t(),n);return r;}
Z divexact(const Z&a,const Z&b){assert(mpz_divisible_p(a.get_mpz_t(),b.get_mpz_t()));Z r;mpz_divexact(r.get_mpz_t(),a.get_mpz_t(),b.get_mpz_t());return r;}
size_t bitlen(const Z&z){return mpz_sizeinbase(z.get_mpz_t(),2);}
size_t roundup(size_t a){return ((a+63)/64)*64;}
// Signed base-2^bits encoding by separate positive/negative limb arrays.
Z pack(const vector<Z>&v,size_t bits){assert(bits%64==0);size_t k=bits/64;vector<uint64_t> pos(v.size()*k),neg(v.size()*k);for(size_t i=0;i<v.size();i++){if(v[i]==0)continue;assert(bitlen(v[i])<bits);size_t count=0;mpz_export((v[i]>0?pos:neg).data()+i*k,&count,-1,8,0,0,v[i].get_mpz_t());assert(count<=k);}Z a,b;mpz_import(a.get_mpz_t(),pos.size(),-1,8,0,0,pos.data());mpz_import(b.get_mpz_t(),neg.size(),-1,8,0,0,neg.data());return a-b;}
vector<Z> unpack(const Z&v,size_t count,size_t bits,bool exhaust){assert(bits%64==0);size_t k=bits/64;Z r,base=1;base<<=bits;Z half=base/2;mpz_fdiv_r_2exp(r.get_mpz_t(),v.get_mpz_t(),count*bits);vector<uint64_t> limbs(count*k);size_t written=0;mpz_export(limbs.data(),&written,-1,8,0,0,r.get_mpz_t());assert(written<=limbs.size());vector<Z> out(count);int carry=0;for(size_t i=0;i<count;i++){mpz_import(out[i].get_mpz_t(),k,-1,8,0,0,limbs.data()+i*k);out[i]+=carry;carry=out[i]>=half;if(carry)out[i]-=base;}if(exhaust){Z hi;mpz_fdiv_q_2exp(hi.get_mpz_t(),v.get_mpz_t(),count*bits);assert(hi==-carry);}return out;}
struct Slab {int l,u,d,bl,bh,bd,kind;};
// b=2-p. kind=2: b^2+5b=6q/D3. kind=3: b^3+18b^2+(47-60q/D3)b+30-180q/D3=0.
Z rootpoly(int kind,int b,int bd,int q,int d){Z B=b,E=bd,Q=q,D=d,D3=D*D+D*Q+Q*Q;if(kind==2)return (B*B+5*B*E)*D3-6*Q*D*E*E;return (B*B*B+18*B*B*E+47*B*E*E+30*E*E*E)*D3-(60*B+180*E)*Q*D*E*E;}
Slab slab(int kind,int l,int u,int d){assert(0<=l&&l<u&&u<=d);int bd=10000,bl=0,bh=bd;assert(rootpoly(kind,bl,bd,l,d)<=0&&rootpoly(kind,bh,bd,u,d)>=0);int a=0,b=bd;while(a+1<b){int m=(a+b)/2;if(rootpoly(kind,m,bd,l,d)<=0)a=m;else b=m;}bl=a;a=0;b=bd;while(a+1<b){int m=(a+b)/2;if(rootpoly(kind,m,bd,u,d)>=0)b=m;else a=m;}bh=b;assert(bl<=bh);assert(rootpoly(kind,bl,bd,l,d)<=0&&rootpoly(kind,bh,bd,u,d)>=0);return {l,u,d,bl,bh,bd,kind};}
// Factorial convolution for exact Taylor shift: C_k=sum_{i>=k} p_i i! d^(D-i) l^(i-k) D!/(i-k)!.
// C_k*h^k/k! = D! d^D [t^k]p((l+h*t)/d).
vector<vector<Z>> shifted(const vector<vector<Z>>&p,Slab s,const vector<Z>&fact){int D=(int)p[0].size()-1;vector<Z> aweight(D+1),B(D+1);Z dpo=1,lpo=1;for(int i=D;i>=0;i--){aweight[i]=fact[i]*dpo;dpo*=s.d;}size_t bbits=0;for(int j=0;j<=D;j++){B[j]=lpo*divexact(fact[D],fact[j]);lpo*=s.l;bbits=max(bbits,bitlen(B[j]));}vector<vector<Z>> A(p.size(),vector<Z>(D+1));size_t abits=0;for(size_t c=0;c<p.size();c++)for(int i=0;i<=D;i++){A[c][D-i]=p[c][i]*aweight[i];abits=max(abits,bitlen(A[c][D-i]));}size_t bits=roundup(abits+bbits+bitlen(Z(D+1))+2);Z bp=pack(B,bits);vector<vector<Z>> out;for(auto &a:A){auto v=unpack(pack(a,bits)*bp,D+1,bits,false);reverse(v.begin(),v.end());out.push_back(move(v));}return out;}
// Uniform negative sign from a bound on positive Taylor terms, for the Bernstein coefficients in b.
bool signcheck(const vector<vector<Z>>&p,Slab s,const vector<Z>&fact){auto c=shifted(p,s,fact);int D=(int)c[0].size()-1;int L=s.bl,H=s.bh,E=s.bd;int K=s.kind;vector<Z> totals(K);Z h=s.u-s.l,hpow=1;for(int k=0;k<=D;k++){vector<Z> t(K);if(K==2){t[0]=E*c[0][k]+L*c[1][k];t[1]=E*c[0][k]+H*c[1][k];}else{Z e=E,l=L,r=H;t[0]=2*e*e*c[0][k]+2*e*l*c[1][k]+2*l*l*c[2][k];t[1]=2*e*e*c[0][k]+e*(l+r)*c[1][k]+2*l*r*c[2][k];t[2]=2*e*e*c[0][k]+2*e*r*c[1][k]+2*r*r*c[2][k];}for(int j=0;j<K;j++){if(k==0){totals[j]=t[j];if(totals[j]>=0)return false;}else if(t[j]>0){totals[j]+=divexact(t[j]*hpow,fact[k]);if(totals[j]>=0)return false;}}hpow*=h;}return true;}
int main(int argc,char**argv){int N=argc>1?stoi(argv[1]):155;assert(N>=6&&N<=400);int J=2;while(tri(J+1)<=N)J++;assert(J<31);vector<Slab> slabs2={slab(2,300,310,1000)};vector<Slab> slabs3={slab(3,309,320,1000)};for(int l=320;l<400;l+=10)slabs3.push_back(slab(3,l,l+10,1000));for(auto v:{slabs2,slabs3})for(auto s:v)cout<<"slab "<<s.kind<<" "<<s.l<<" "<<s.u<<" b "<<s.bl<<" "<<s.bh<<endl;
 Z bound=fac(N)*powz(Z(24576),N);for(int j=2;j<=J;j++)bound*=powz(Z(j),N/tri(j));bound<<=(J+10);size_t bits=roundup(bitlen(bound)+2);Z base=1;base<<=bits;
 vector<Z> dj(J+1);for(int j=2;j<=J;j++){Z x=0;for(int k=0;k<j;k++){x<<=bits;x+=1;}dj[j]=x;}Z D3=dj[3],C2=6*base,C3=60*base;
 map<unsigned,Z> maskcache;maskcache[0]=1;auto productmask=[&](unsigned mask)->const Z&{auto it=maskcache.find(mask);if(it!=maskcache.end())return it->second;Z r=1;for(int j=2;j<=J;j++)if(mask&(1u<<j))r*=dj[j];return maskcache.emplace(mask,move(r)).first->second;};vector<vector<unsigned>> ratio(N+1);for(int n=0;n<=N;n++){ratio[n].resize(n+1);for(int k=0;k<=n;k++){unsigned m=0;for(int j=2;j<=J;j++){int e=n/tri(j)-k/tri(j)-(n-k)/tri(j);assert(e==0||e==1);if(e)m|=1u<<j;}ratio[n][k]=m;}}
 int maxdeg=2*N;for(int j=2;j<=J;j++)maxdeg+=(j-1)*(N/tri(j));vector<Z> fact(maxdeg+1,1),D3pow(N+1,1);for(int n=1;n<=maxdeg;n++)fact[n]=fact[n-1]*n;for(int n=1;n<=N;n++)D3pow[n]=D3pow[n-1]*D3;
 vector<vector<Z>> P(J+1,vector<Z>(N+1));for(int j=1;j<=J;j++)P[j][0]=1;vector<array<Z,2>> A(N+1);vector<array<Z,3>> B(N+1);A[0][0]=1;B[0][0]=1;
 for(int n=1;n<=N;n++){
  for(int j=2;j<=J&&tri(j)<=n;j++){int t=tri(j);Z r=1;for(int i=2;i<=J;i++){int e=n/tri(i)-(n-t)/tri(i)-(i<=j);assert(e>=0);if(e)r*=powz(dj[i],e);}Z term=P[j][n-t]*r;if(j%2)P[1][n]-=term;else P[1][n]+=term;}
  for(int j=2;j<=J&&n+tri(j)<=N;j++){Z v=P[j-1][n]+P[1][n];for(int k=1;k<n;k++){Z term=P[1][k]*P[j-1][n-k];if(ratio[n][k])term*=productmask(ratio[n][k]);v+=term;}P[j][n]=move(v);}
  for(int k=1;k<=n;k++){int m=n-k;Z r=P[1][k]*divexact(fact[n-1],fact[m]);if(ratio[n][k])r*=productmask(ratio[n][k]);if(k>1)r*=D3pow[k-1];
   A[n][0]+=r*(-(n+k)*D3*A[m][0]+k*C2*A[m][1]);A[n][1]+=r*D3*(k*A[m][0]-(n+6*k)*A[m][1]);
   B[n][0]+=r*(-(n+k)*D3*B[m][0]+k*(3*C3-30*D3)*B[m][2]);B[n][1]+=r*(k*D3*B[m][0]-(n+k)*D3*B[m][1]+k*(C3-47*D3)*B[m][2]);B[n][2]+=r*D3*(k*B[m][1]-(n+19*k)*B[m][2]);}
  if(n<4||n==5)continue;int deg=2*n;for(int j=2;j<=J;j++)deg+=(j-1)*(n/tri(j));vector<vector<Z>> a,b;for(auto &v:A[n])a.push_back(unpack(v,deg+1,bits,true));for(auto &v:B[n])b.push_back(unpack(v,deg+1,bits,true));
  for(auto s:slabs2)if(!signcheck(a,s,fact)){cerr<<"FAIL n="<<n<<" cubic slab="<<s.l<<","<<s.u<<endl;return 1;}
  for(auto s:slabs3)if(!signcheck(b,s,fact)){cerr<<"FAIL n="<<n<<" quintic slab="<<s.l<<","<<s.u<<endl;return 1;}
  cout<<"PASS n="<<n<<" degree="<<deg<<" basebits="<<bits<<endl;
 }
}
