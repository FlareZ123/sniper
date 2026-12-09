// Exact near-solid linear-a coefficient certificate, Agent 4.
// Build: g++ -O3 -std=c++17 near_solid.cpp -lgmpxx -lgmp -o near_solid
#include <gmpxx.h>
#include <vector>
#include <array>
#include <iostream>
#include <algorithm>
#include <cassert>
#include <chrono>
#include <functional>
#include <cstdlib>
using Z=mpz_class;
using Vec=std::vector<Z>;
using Mat=std::vector<Vec>;

Z quot(const Z&a,const Z&b){assert(b!=0);assert(mpz_divisible_p(a.get_mpz_t(),b.get_mpz_t()));Z c;mpz_divexact(c.get_mpz_t(),a.get_mpz_t(),b.get_mpz_t());return c;}
Z powz(unsigned n,unsigned k){Z z;mpz_ui_pow_ui(z.get_mpz_t(),n,k);return z;}
Z det(const Mat& m){int n=m.size();if(n==0)return 1;if(n==1)return m[0][0];if(n==2)return m[0][0]*m[1][1]-m[0][1]*m[1][0];Z z=0;for(int j=0;j<n;j++){Mat a(n-1,Vec(n-1));for(int i=1;i<n;i++)for(int k=0,h=0;k<n;k++)if(k!=j)a[i-1][h++]=m[i][k];if(j&1)z-=m[0][j]*det(a);else z+=m[0][j]*det(a);}return z;}
struct Shape{std::vector<int>A;Z D;Mat adj;int firstgap;};
struct Rank{
 int r,w,maxm;Vec fact;Mat bin;
 Rank(int r,int w,int maxn):r(r),w(w),maxm(r+w-1),fact(maxn+1),bin(maxn+1){fact[0]=1;for(int i=1;i<=maxn;i++)fact[i]=fact[i-1]*i;for(int n=0;n<=maxn;n++){bin[n].resize(n+1);bin[n][0]=bin[n][n]=1;for(int k=1;k<n;k++)bin[n][k]=bin[n-1][k-1]+bin[n-1][k];}}
 Z b(int n,int k)const{return k<0||k>n?Z(0):bin[n][k];}
 Shape shape(const std::vector<int>& A)const{Mat V(w,Vec(w));for(int d=0;d<w;d++)for(int j=0;j<w;j++)V[d][j]=b(r,A[j]-d);Shape h{A,det(V),Mat(w,Vec(w)),1};assert(h.D>0);while(std::binary_search(A.begin(),A.end(),h.firstgap))h.firstgap++;for(int j=0;j<w;j++)for(int d=0;d<w;d++){Mat a(w-1,Vec(w-1));for(int p=0,k=0;p<w;p++)if(p!=d){for(int q=0,l=0;q<w;q++)if(q!=j)a[k][l++]=V[p][q];k++;}h.adj[j][d]=det(a);if((j+d)&1)h.adj[j][d]=-h.adj[j][d];}return h;}
};
struct Eval{
 const Rank& Rk;int r,w,s,L,Fdeg,bits;Z F,F0,ratio,B,mask,solid;Vec R,C,proper;Mat K;
 Eval(const Rank& rk,int s):Rk(rk),r(rk.r),w(rk.w),s(s),L(s+rk.maxm),Fdeg(L+r-2),F(rk.fact[r-1]),F0(rk.fact[rk.maxm]),ratio(quot(F0,F)){
  // l1 bound on the integer coefficient polynomial F0 * R_L * D'_a/D_0.
  Z bound=F0*rk.fact[L]*(Z(r)*L*powz(L+1,r-1)+3*r*L+r*r);
  bits=mpz_sizeinbase(bound.get_mpz_t(),2)+1;mpz_setbit(B.get_mpz_t(),bits);
  for(int j=0;j<=Fdeg;j++)mpz_setbit(mask.get_mpz_t(),(unsigned long)bits*(j+1)-1);
  int maxn=s+w+2*r;R.resize(maxn+1);C.resize(maxn+1);R[0]=1;for(int n=1;n<=maxn;n++)R[n]=R[n-1]*(B+n-1);
  for(int n=1;n<=maxn;n++)for(int q=1;q<=n;q++)mpz_addmul(C[n].get_mpz_t(),rk.fact[q-1].get_mpz_t(),R[n-q].get_mpz_t());
  std::vector<int> M(r);for(int j=0;j<r;j++)M[j]=s+w+j;solid=direct(M,F);
  proper.resize(r+w);for(int j=1;j<r+w;j++){int h=s+j-1;proper[j]=proper[j-1]+F*(h+1)*quot(R[L],B+h);}
  for(int d=0;d<w;d++)solid+=proper[d];
  K.assign(w,Vec(r+w));
  for(int d=0;d<w;d++){
   int S=s+d;Vec p=lag(r,S), c(r), g(r);
   for(int j=0;j<r;j++)for(int k=0;k<=r;k++)mpz_addmul(c[j].get_mpz_t(),p[k].get_mpz_t(),C[S+j+k].get_mpz_t());
   for(int i=0;i<r;i++){Vec q=lag(i,S+1);Z z=0;for(int j=0;j<=i;j++)mpz_addmul(z.get_mpz_t(),q[j].get_mpz_t(),c[j].get_mpz_t());g[i]=z*quot(F,rk.fact[i]);if((r-i+1)&1)g[i]=-g[i];}
   Z fac=quot(R[L],R[S+r]);
   for(int b=1;b<r+w-1;b++){int m=b-d-1;Z z=0;for(int i=std::max(0,m);i<r;i++)if(m>=0)mpz_addmul(z.get_mpz_t(),g[i].get_mpz_t(),rk.bin[i][m].get_mpz_t());K[d][b]=fac*z;}
  }
 }
 Vec lag(int n,int S)const{Vec p(n+1);for(int j=0;j<=n;j++){p[j]=Rk.bin[n][j]*quot(R[S+n],R[S+j]);if((n-j)&1)p[j]=-p[j];}return p;}
 Z direct(const std::vector<int>& M,const Z& Fm)const{
  int N=r*(r-1)/2;Vec d(r),f(r),suffix(r);for(int j=0;j<r;j++){N+=M[j];d[j]=1;for(int k=0;k<r;k++)if(k!=j)d[j]*=(M[j]-M[k]);f[j]=quot(Fm,d[j]);suffix[j]=quot(R[L],R[M[j]]);}
  Z y=Fm*N*R[L];int count=r;for(int h=0;h<L;h++){while(count>0&&M[r-count]<=h)count--;if(count)y+=Fm*count*(1-B)*quot(R[L],B+h);}
  for(int q=1;q<=L;q++){Z p=1;for(int m:M)p*=q-B-m;for(int j=0;j<r;j++)if(M[j]>=q){Z v=f[j]*Rk.fact[q-1]*quot(p,q-B-M[j])*R[M[j]-q]*suffix[j];y-=v;}}
  return y;
 }
 Z eval(const Shape& h)const{Z y=solid;for(int a:h.A)y-=proper[a];y*=h.D;for(int j=0;j<w;j++)for(int d=0;d<w;d++)mpz_addmul(y.get_mpz_t(),h.adj[j][d].get_mpz_t(),K[d][h.A[j]].get_mpz_t());return quot(y*ratio,h.D);}
 bool nonneg(const Z& y)const{return y>=0&&(y&mask)==0;}
 std::vector<int> cols(const Shape&h)const{std::vector<int>M;for(int j=0;j<r+w;j++)if(!std::binary_search(h.A.begin(),h.A.end(),j))M.push_back(s+j);return M;}
};
int main(int argc,char**argv){int w=argc>1?atoi(argv[1]):3, r0=argc>2?atoi(argv[2]):9,r1=argc>3?atoi(argv[3]):r0;int shiftcap=argc>4?atoi(argv[4]):-1;for(int r=r0;r<=r1;r++){auto start=std::chrono::steady_clock::now();int cap=shiftcap<0?3*r:shiftcap;Rank rk(r,w,cap+w+2*r+2);std::vector<Shape> hs;std::vector<int>A;std::function<void(int)>rec=[&](int a){if((int)A.size()==w){hs.push_back(rk.shape(A));return;}for(int b=a;b<=r+w-2-(w-(int)A.size()-1);b++){A.push_back(b);rec(b+1);A.pop_back();}};rec(1);long long checks=0,diagnostics=0,fails=0;
 for(int s=0;s<cap;s++){
  Eval e(rk,s);
  // Independent direct evaluation on first, middle and last pattern, at every shift.
  for(size_t j:{size_t(0),hs.size()/2,hs.size()-1}){Z y=e.eval(hs[j]);assert(y==e.direct(e.cols(hs[j]),e.F0));diagnostics++;}
  for(const auto&h:hs){if(s+h.firstgap>=3*r)continue;Z y=e.eval(h);checks++;if(!e.nonneg(y)){fails++;std::cout<<"FAIL "<<r<<" "<<w<<" "<<s;for(int a:h.A)std::cout<<" "<<a;std::cout<<std::endl;return 1;}}
 }
 std::cout<<"PASS r="<<r<<" w="<<w<<" shapes="<<hs.size()<<" checks="<<checks<<" diagnostics="<<diagnostics<<" seconds="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count()<<std::endl;
}}
