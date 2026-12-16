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
struct Slab {int l,u,d,bl,bh,bd;};
// Factorial convolution for exact Taylor shift.
vector<vector<Z>> shifted(const vector<vector<Z>>&p,Slab s,const vector<Z>&fact){int D=(int)p[0].size()-1;vector<Z> aweight(D+1),B(D+1);Z dpo=1,lpo=1;for(int i=D;i>=0;i--){aweight[i]=fact[i]*dpo;dpo*=s.d;}size_t bbits=0;for(int j=0;j<=D;j++){B[j]=lpo*divexact(fact[D],fact[j]);lpo*=s.l;bbits=max(bbits,bitlen(B[j]));}vector<vector<Z>> A(p.size(),vector<Z>(D+1));size_t abits=0;for(size_t c=0;c<p.size();c++)for(int i=0;i<=D;i++){A[c][D-i]=p[c][i]*aweight[i];abits=max(abits,bitlen(A[c][D-i]));}size_t bits=roundup(abits+bbits+bitlen(Z(D+1))+2);Z bp=pack(B,bits);vector<vector<Z>> out;for(auto &a:A){auto v=unpack(pack(a,bits)*bp,D+1,bits,false);reverse(v.begin(),v.end());out.push_back(move(v));}return out;}
// Symmetric variable r=((1-q)/(1+q))^2. The normalized c_j are
// 2^T_j / product A_i(r), A_i=sum binom(i,2k+1) r^k.
Z choose(int n,int k){if(k<0||k>n)return 0;Z v;mpz_bin_uiui(v.get_mpz_t(),n,k);return v;}
vector<vector<Z>> g;
int branch,degree,adeg;
void configure(int b){branch=b;if(b==5){g={{-90,210},{81,107},{54,18},{3,1}};}else if(b==7){g={{-70560,272160,917280,332640},{2556,496500,819588,245004},{78516,314820,310828,74524},{42345,92415,62055,11985},{7155,12765,6685,1075},{459,765,357,51},{9,15,7,1}};}else abort();degree=g.size()-1;adeg=g.back().size()-1;}
Z evalhom(const vector<Z>&v,int x,int d,int n){Z r=0,a=1;for(int i=0;i<=n;i++){if(i<(int)v.size())r+=v[i]*a*powz(Z(d),n-i);a*=x;}return r;}
Z rootpoly(int b,int bd,int r,int rd){Z out=0,bpow=1;for(int i=0;i<=degree;i++){out+=evalhom(g[i],r,rd,adeg)*bpow*powz(Z(bd),degree-i);bpow*=b;}return out;}
Slab slab(int l,int u,int d){assert(0<=l&&l<u&&u<=d);int bd=1000000000,bl=0,bh=bd;assert(rootpoly(0,bd,u,d)<0&&rootpoly(bd,bd,l,d)>0);int a=0,b=bd;while(a+1<b){int m=a+(b-a)/2;if(rootpoly(m,bd,u,d)<=0)a=m;else b=m;}bl=a;a=0;b=bd;while(a+1<b){int m=a+(b-a)/2;if(rootpoly(m,bd,l,d)>=0)b=m;else a=m;}bh=b;assert(bl<=bh);assert(rootpoly(bl,bd,u,d)<=0&&rootpoly(bh,bd,l,d)>=0);return {l,u,d,bl,bh,bd};}
// Polar-form Bernstein coefficient for b=(1-t)L/E+tH/E, degree m.
bool signcheck(const vector<vector<Z>>&p,Slab s,const vector<Z>&fact){auto c=shifted(p,s,fact);int D=(int)c[0].size()-1,m=degree-1;Z l=s.bl,r=s.bh,e=s.bd;vector<vector<Z>> w(m+1,vector<Z>(m+1));for(int j=0;j<=m;j++)for(int i=0;i<=m;i++){Z u=0;for(int k=0;k<=i;k++)if(k<=j&&i-k<=m-j)u+=choose(j,k)*choose(m-j,i-k)*powz(r,k)*powz(l,i-k);w[j][i]=u*powz(e,m-i)*divexact(fact[m],choose(m,i));}
 vector<Z> totals(m+1);Z h=s.u-s.l,hpow=1;for(int k=0;k<=D;k++){for(int j=0;j<=m;j++){Z t=0;for(int i=0;i<=m;i++)t+=w[j][i]*c[i][k];if(k==0){totals[j]=t;if(totals[j]>=0)return false;}else if(t>0){totals[j]+=divexact(t*hpow,fact[k]);if(totals[j]>=0)return false;}}hpow*=h;}return true;}
uint64_t tests=0,accepted=0;int deepest=0;
bool checkrange(const vector<vector<Z>>&p,const vector<Z>&fact,int lo,int hi,int d,int depth=0){tests++;deepest=max(deepest,depth);if(signcheck(p,slab(lo,hi,d),fact)){accepted++;return true;}if(hi-lo<=1||depth>=24)return false;int m=lo+(hi-lo)/2;return checkrange(p,fact,lo,m,d,depth+1)&&checkrange(p,fact,m,hi,d,depth+1);}
int main(int argc,char**argv){int N=argc>1?stoi(argv[1]):170,br=argc>2?stoi(argv[2]):7,lo=argc>3?stoi(argv[3]):480000,hi=argc>4?stoi(argv[4]):1460000;assert(N>=8&&N<=400&&0<=lo&&lo<hi&&hi<=100000000);configure(br);int J=2;while(tri(J+1)<=N)J++;assert(J<31);
 Z A1=0,csum=0;for(auto v:g.back())A1+=v;for(int i=0;i<degree;i++)for(auto v:g[i])csum+=abs(v);Z cc=(csum+A1-1)/A1;if(cc<1)cc=1;Z LB=32*(cc+3); // normalized l1 bound L_n <= LB^n
 Z bound=fac(N)*powz(LB*A1,N);for(int j=2;j<=J;j++)bound<<=(j-1)*(N/tri(j));bound<<=(J+10);size_t bits=roundup(bitlen(bound)+2);Z base=1;base<<=bits;
 vector<Z> dj(J+1);for(int j=2;j<=J;j++){vector<Z> v;for(int k=1;k<=j;k+=2)v.push_back(choose(j,k));dj[j]=pack(v,bits);}vector<Z> G;for(auto v:g)G.push_back(pack(v,bits));Z A=G.back();
 map<unsigned,Z> maskcache;maskcache[0]=1;auto productmask=[&](unsigned mask)->const Z&{auto it=maskcache.find(mask);if(it!=maskcache.end())return it->second;Z r=1;for(int j=2;j<=J;j++)if(mask&(1u<<j))r*=dj[j];return maskcache.emplace(mask,move(r)).first->second;};vector<vector<unsigned>> ratio(N+1);for(int n=0;n<=N;n++){ratio[n].resize(n+1);for(int k=0;k<=n;k++){unsigned m=0;for(int j=2;j<=J;j++){int e=n/tri(j)-k/tri(j)-(n-k)/tri(j);assert(e==0||e==1);if(e)m|=1u<<j;}ratio[n][k]=m;}}
 int maxdeg=adeg*N;for(int j=2;j<=J;j++)maxdeg+=((j-1)/2)*(N/tri(j));vector<Z> fact(max(maxdeg,N)+1,1),Apow(N+1,1);for(int n=1;n<(int)fact.size();n++)fact[n]=fact[n-1]*n;for(int n=1;n<=N;n++)Apow[n]=Apow[n-1]*A;
 vector<vector<Z>> P(J+1,vector<Z>(N+1));for(int j=1;j<=J;j++)P[j][0]=1;vector<vector<Z>> B(N+1,vector<Z>(degree));B[0][0]=1;
 for(int n=1;n<=N;n++){
  for(int j=2;j<=J&&tri(j)<=n;j++){int t=tri(j);Z r=1;r<<=t;for(int i=2;i<=J;i++){int e=n/tri(i)-(n-t)/tri(i)-(i<=j);assert(e>=0);if(e)r*=powz(dj[i],e);}Z term=P[j][n-t]*r;if(j%2)P[1][n]-=term;else P[1][n]+=term;}
  for(int j=2;j<=J&&n+tri(j)<=N;j++){Z v=P[j-1][n]+P[1][n];for(int k=1;k<n;k++){Z term=P[1][k]*P[j-1][n-k];if(ratio[n][k])term*=productmask(ratio[n][k]);v+=term;}P[j][n]=move(v);}
  for(int k=1;k<=n;k++){int m=n-k;Z r=P[1][k]*divexact(fact[n-1],fact[m]);if(ratio[n][k])r*=productmask(ratio[n][k]);if(k>1)r*=Apow[k-1];Z top=B[m].back();for(int i=0;i<degree;i++){Z v=-(n+k)*A*B[m][i]-k*G[i]*top;if(i)v+=k*A*B[m][i-1];B[n][i]+=r*v;}}
  if(n<4||n==5||n==7)continue;int deg=adeg*n;for(int j=2;j<=J;j++)deg+=((j-1)/2)*(n/tri(j));vector<vector<Z>> b;for(auto &v:B[n])b.push_back(unpack(v,deg+1,bits,true));
  if(!checkrange(b,fact,lo,hi,100000000)){cerr<<"FAIL n="<<n<<" branch="<<br<<" r="<<lo<<","<<hi<<endl;return 1;}
  cout<<"PASS n="<<n<<" degree="<<deg<<" basebits="<<bits<<" tests="<<tests<<" depth="<<deepest<<endl;
 }
 cout<<"ALL PASS n=4.."<<N<<" except 5,7 branch="<<br<<" r="<<lo<<","<<hi<<"/100000000 tests="<<tests<<" accepted="<<accepted<<" depth="<<deepest<<endl;
}
