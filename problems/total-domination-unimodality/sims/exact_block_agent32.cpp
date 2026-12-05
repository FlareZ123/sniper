#include <gmpxx.h>
#include <algorithm>
#include <array>
#include <chrono>
#include <cstdlib>
#include <iostream>
#include <stdexcept>
#include <vector>
using Z=mpz_class;
using Mat=std::vector<std::vector<Z>>;
static void req(bool x,const char* msg){if(!x)throw std::runtime_error(msg);}
static Z powz(const Z& x,unsigned long n){Z y;mpz_pow_ui(y.get_mpz_t(),x.get_mpz_t(),n);return y;}
static unsigned long choose(unsigned n,unsigned k){if(k>n)return 0;unsigned long b=1;for(unsigned i=1;i<=k;i++)b=b*(n+1-i)/i;return b;}
static Mat mul(const Mat&a,const Mat&b){unsigned n=a.size();Mat c(n,std::vector<Z>(n));for(unsigned i=0;i<n;i++)for(unsigned k=0;k<n;k++)if(a[i][k]!=0)for(unsigned j=0;j<n;j++)if(b[k][j]!=0)mpz_addmul(c[i][j].get_mpz_t(),a[i][k].get_mpz_t(),b[k][j].get_mpz_t());return c;}
static Z trace_power(Mat a,unsigned m){unsigned n=a.size();Mat b(n,std::vector<Z>(n));for(unsigned i=0;i<n;i++)b[i][i]=1;while(m){if(m&1)b=mul(b,a);m>>=1;if(m)a=mul(a,a);}Z v=0;for(unsigned i=0;i<n;i++)v+=b[i][i];return v;}
// Block graph: m odd >=3 blocks, s sites per side in each block; complete cross adjacency
// within each block, matching in both cross directions between cyclically adjacent blocks.
// A-site has 3 independent vertices; B-site is a K7. A,B occupation polynomials below.
static Mat matrix(unsigned s,const Z& z){Z A=powz(1+z,3)-1,B=7*z;unsigned n=2*s+1;Mat T(n,std::vector<Z>(n));for(unsigned i=0;i<n;i++){T[i][0]=1;for(unsigned j=1;j<=s;j++){unsigned na=i>s?2*s-i:s,nb=i>0&&i<=s?s-i:s;T[i][j]=choose(na,j)*powz(A,j);T[i][s+j]=choose(nb,j)*powz(B,j);}}return T;}
static std::vector<Z> coeffs(unsigned s,unsigned m){req(m>=3&&m%2==1,"odd block count required");const unsigned width=6*s*m+1,degree=3*s*m;Z z=1;z<<=width;Z packed=trace_power(matrix(s,z),m);std::vector<Z> c(degree+1);for(auto& x:c){mpz_fdiv_r_2exp(x.get_mpz_t(),packed.get_mpz_t(),width);mpz_fdiv_q_2exp(packed.get_mpz_t(),packed.get_mpz_t(),width);}req(packed==0,"unexpected higher terms");Z total=0;for(auto&x:c)total+=x;req(total==trace_power(matrix(s,Z(1)),m),"partition sum mismatch");req(c[0]==1&&c[1]==10*s*m,"small coefficient mismatch");return c;}
static Z qcoeff(const std::vector<Z>& c,unsigned E,unsigned N,unsigned k){Z ans=0,b=0;long j=(long)k-(long)N;for(unsigned i=0;i<c.size();i++,j++){if(j<0||j>(long)E)continue;if(i==0||j==0){mpz_bin_uiui(b.get_mpz_t(),E,(unsigned long)j);}else {b*=E-(unsigned long)j+1;mpz_divexact_ui(b.get_mpz_t(),b.get_mpz_t(),j);}mpz_addmul(ans.get_mpz_t(),c[i].get_mpz_t(),b.get_mpz_t());}return ans;}
static Z scaled_floor(const Z&a,const Z&den){return a*1000000000UL/den;}
static Z scaled_ceil(const Z&a,const Z&den){return (a*1000000000UL+den-1)/den;}
int main(int argc,char**argv){try{
 unsigned s=4,m=107;unsigned k1=35182,k2=35208,k3=35294;if(argc==6){s=std::stoul(argv[1]);m=std::stoul(argv[2]);k1=std::stoul(argv[3]);k2=std::stoul(argv[4]);k3=std::stoul(argv[5]);}else req(argc==1,"usage: exact_block [s m k1 k2 k3]");
 req(k1<k2&&k2<k3,"ordered indices");unsigned ns=s*m,N=10*ns,dA=7*(s+2),dB=3*(s+2)+6,E=ns*(21*(s+2)+21);req(k3<=N+E,"indices in range");
 auto c=coeffs(s,m);Z I=0;for(auto&x:c)I+=x;Z den=I;den<<=E;std::cout<<"s="<<s<<" m="<<m<<" N_F="<<N<<" E_F="<<E<<" order_G="<<N+E<<" degrees_F="<<dA<<","<<dB<<" degree_I="<<c.size()-1<<" partition_bits="<<mpz_sizeinbase(I.get_mpz_t(),2)<<"\n"<<std::flush;
 Z val=qcoeff(c,E,N,k2);std::cout<<"valley k="<<k2<<" upper ceil(1e9*Q/Z)="<<scaled_ceil(val,den)<<"\n";
 for(unsigned k:{k1,k3}){Z full=qcoeff(c,E,N,k),err=3*ns*qcoeff(c,E-dA,N,k)+7*ns*qcoeff(c,E-dB,N,k);Z low=full-err;std::cout<<"peak k="<<k<<" lower floor(1e9*(Q-error)/Z)="<<scaled_floor(low,den)<<" unrestricted="<<scaled_floor(full,den)<<" error ceil="<<scaled_ceil(err,den)<<" exact difference sign="<<(low>val?1:low==val?0:-1)<<"\n";req(low>val,"peak lower bound not above valley upper bound");}
 std::cout<<"PASS: total-domination strict valley certified by exact integers\n";
 }catch(const std::exception&e){std::cerr<<"FAIL: "<<e.what()<<"\n";return 1;}return 0;}
