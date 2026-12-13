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
Z pack(const vector<Z>&v,size_t bits){assert(bits%64==0);size_t k=bits/64;vector<uint64_t> pos(v.size()*k),neg(v.size()*k);for(size_t i=0;i<v.size();i++){if(v[i]==0)continue;assert(bitlen(v[i])<bits);size_t count=0;mpz_export((v[i]>0?pos:neg).data()+i*k,&count,-1,8,0,0,v[i].get_mpz_t());assert(count<=k);}Z a,b;mpz_import(a.get_mpz_t(),pos.size(),-1,8,0,0,pos.data());mpz_import(b.get_mpz_t(),neg.size(),-1,8,0,0,neg.data());return a-b;}
vector<Z> unpack(const Z&v,size_t count,size_t bits,bool exhaust){assert(bits%64==0);size_t k=bits/64;Z r,base=1;base<<=bits;Z half=base/2;mpz_fdiv_r_2exp(r.get_mpz_t(),v.get_mpz_t(),count*bits);vector<uint64_t> limbs(count*k);size_t written=0;mpz_export(limbs.data(),&written,-1,8,0,0,r.get_mpz_t());assert(written<=limbs.size());vector<Z> out(count);int carry=0;for(size_t i=0;i<count;i++){mpz_import(out[i].get_mpz_t(),k,-1,8,0,0,limbs.data()+i*k);out[i]+=carry;carry=out[i]>=half;if(carry)out[i]-=base;}if(exhaust){Z hi;mpz_fdiv_q_2exp(hi.get_mpz_t(),v.get_mpz_t(),count*bits);assert(hi==-carry);}return out;}
Z choose(int n,int k){if(k<0||k>n)return 0;Z v;mpz_bin_uiui(v.get_mpz_t(),n,k);return v;}
int main(int argc,char**argv){int N=argc>1?stoi(argv[1]):40;assert(N>=1&&N<=200);int J=2;while(tri(J+1)<=N)J++;assert(J<31);
 int maxdeg=0;for(int j=2;j<=J;j++)maxdeg+=((j-1)/2)*(N/tri(j));
 Z bound=fac(N)*powz(Z(128),N);for(int j=2;j<=J;j++)bound<<=(j-1)*(N/tri(j));bound<<=(J+10);size_t bits=roundup(bitlen(bound)+2);size_t stride=(maxdeg+1)*bits;
 vector<Z> dj(J+1);for(int j=2;j<=J;j++){vector<Z> v;for(int k=1;k<=j;k+=2)v.push_back(choose(j,k));dj[j]=pack(v,bits);}
 map<unsigned,Z> maskcache;maskcache[0]=1;auto productmask=[&](unsigned mask)->const Z&{auto it=maskcache.find(mask);if(it!=maskcache.end())return it->second;Z r=1;for(int j=2;j<=J;j++)if(mask&(1u<<j))r*=dj[j];return maskcache.emplace(mask,move(r)).first->second;};vector<vector<unsigned>> ratio(N+1);for(int n=0;n<=N;n++){ratio[n].resize(n+1);for(int k=0;k<=n;k++){unsigned m=0;for(int j=2;j<=J;j++){int e=n/tri(j)-k/tri(j)-(n-k)/tri(j);assert(e==0||e==1);if(e)m|=1u<<j;}ratio[n][k]=m;}}
 vector<Z> fact(N+1,1);for(int n=1;n<=N;n++)fact[n]=fact[n-1]*n;
 vector<vector<Z>> P(J+1,vector<Z>(N+1));for(int j=1;j<=J;j++)P[j][0]=1;vector<Z> B(N+1);
 for(int n=1;n<=N;n++){
  for(int j=2;j<=J&&tri(j)<=n;j++){int t=tri(j);Z r=1;r<<=t;for(int i=2;i<=J;i++){int e=n/tri(i)-(n-t)/tri(i)-(i<=j);assert(e>=0);if(e)r*=powz(dj[i],e);}Z term=P[j][n-t]*r;if(j%2)P[1][n]-=term;else P[1][n]+=term;}
  for(int j=2;j<=J&&n+tri(j)<=N;j++){Z v=P[j-1][n]+P[1][n];for(int k=1;k<n;k++){Z term=P[1][k]*P[j-1][n-k];if(ratio[n][k])term*=productmask(ratio[n][k]);v+=term;}P[j][n]=move(v);}
  B[n]=fact[n]*P[1][n];for(int k=1;k<n;k++){int m=n-k;Z r=P[1][k]*divexact(fact[n-1],fact[m]);if(ratio[n][k])r*=productmask(ratio[n][k]);Z term=r*B[m];B[n]+=((k*term)<<stride)-(n+k)*term;}
  int deg=0;for(int j=2;j<=J;j++)deg+=((j-1)/2)*(n/tri(j));auto coeff=unpack(B[n],(size_t)(n-1)*(maxdeg+1)+deg+1,bits,true);int neg=0,negr=0,maxnegb=-1;vector<Z> atone(deg+1);for(int b=0;b<n;b++)for(int r=0;r<=maxdeg;r++){size_t idx=(size_t)b*(maxdeg+1)+r;if(idx>=coeff.size())break;Z v=coeff[idx];if(r>deg){assert(v==0);continue;}atone[r]+=v;if(v<0){neg++;maxnegb=max(maxnegb,b);if(r>0){negr++;if(negr<=3)cout<<"NEG r>0 n="<<n<<" b="<<b<<" r="<<r<<" coefficient="<<v<<endl;}}}
  bool positive1=all_of(atone.begin(),atone.end(),[](const Z&z){return z>=0;})&&atone[0]>0;cout<<"n="<<n<<" deg="<<deg<<" negative="<<neg<<" negative_r_positive="<<negr<<" max_negative_b="<<maxnegb<<" b1_coeffwise_positive="<<positive1<<endl;
  if(negr||!positive1){cout<<"COUNTEREXAMPLE to proposed sign pattern"<<endl;return 0;}
 }
 cout<<"ALL PASS n=1.."<<N<<" basebits="<<bits<<" stride="<<stride<<endl;
}
