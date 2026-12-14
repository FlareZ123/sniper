// Exact clipped-prism residual checker, extending Agent 32's GMP recurrence.
// Dynamic rational log(sinh T / T) coefficients; strict input/shard coverage.
// Input: one k r a_1 ... a_r profile per line. Args q file expected start stop.
#include <gmpxx.h>
#include <vector>
#include <iostream>
#include <fstream>
#include <sstream>
#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cmath>
#include <limits>
#include <map>
using Z=mpz_class;using Qr=mpq_class;using P=std::vector<Z>;
Z choose(int n,int j){Z z;mpz_bin_uiui(z.get_mpz_t(),n,j);return z;}
Z powz(Z a,int j){Z z;mpz_pow_ui(z.get_mpz_t(),a.get_mpz_t(),j);return z;}
Z falling(int n,int j){Z z=1;for(int i=0;i<j;i++)z*=n-i;return z;}
void trim(P& p){while(!p.empty()&&p.back()==0)p.pop_back();}
P mul(const P&a,const P&b){if(a.empty()||b.empty())return {};P c(a.size()+b.size()-1);for(size_t i=0;i<a.size();i++)if(a[i]!=0)for(size_t j=0;j<b.size();j++)if(b[j]!=0)c[i+j]+=a[i]*b[j];return c;}
void addmul(P&a,const P&b,const Z&s){if(a.size()<b.size())a.resize(b.size());for(size_t i=0;i<b.size();i++)a[i]+=b[i]*s;}
Z eval(const P&p,int x){Z z=0;for(auto i=p.rbegin();i!=p.rend();i++)z=z*x+*i;return z;}
void primitive(P&p){trim(p);if(p.empty())return;Z g=0;for(auto &z:p){mpz_gcd(g.get_mpz_t(),g.get_mpz_t(),z.get_mpz_t());if(g==1)return;}assert(g>0);for(auto&z:p)mpz_divexact(z.get_mpz_t(),z.get_mpz_t(),g.get_mpz_t());}
P rempos(P a,P b){assert(!b.empty());if(b.back()<0)for(auto&z:b)z=-z;Z lc=b.back();while(a.size()>=b.size()){size_t k=a.size()-b.size();Z v=a.back();for(auto&z:a)z*=lc;for(size_t j=0;j<b.size();j++)a[k+j]-=v*b[j];primitive(a);}return a;}
int variations(const std::vector<int>&s){int prev=0,v=0;for(int z:s)if(z){if(prev&&z!=prev)v++;prev=z;}return v;}
int sign(const Z&z){return mpz_sgn(z.get_mpz_t());}
bool simple_negative(P p){trim(p);if(p.empty()||p[0]<=0)return false;if(p.size()==1)return true;int degree=int(p.size())-1;P a=p,b(degree);primitive(a);for(int i=1;i<=degree;i++)b[i-1]=i*p[i];primitive(b);std::vector<int> s0,sn;
 auto signs=[&](const P&c){s0.push_back(sign(c.front()));sn.push_back(sign(c.back())*((c.size()-1)%2?-1:1));};signs(a);signs(b);
 while(b.size()>1){P c=rempos(a,b);if(c.empty())return false;for(auto&z:c)z=-z;signs(c);a=std::move(b);b=std::move(c);}return variations(sn)-variations(s0)==degree;}
struct Symbol{Z L;std::vector<Z> coeff;Z denom;};
// S(X)=sum_{j>=0} X^j/(2j+1)!; S'(X)=S(X)(log S)'(X).
// j c_j=j s_j-sum_{i=1}^{j-1} i c_i s_{j-i}.
Symbol symbol(int q){int J=q/2;std::vector<Qr>s(J+1),c(J+1);s[0]=1;Z fact=1;for(int j=1;j<=J;j++){fact*=2*j;fact*=2*j+1;s[j]=Qr(1,fact);s[j].canonicalize();Qr sum=0;for(int i=1;i<j;i++)sum+=i*c[i]*s[j-i];c[j]=s[j]-sum/j;c[j].canonicalize();}
 // Verify the exact inherited coefficients, not floating approximations.
 const long NUM[]={0,1,-1,1,-1,1,-691,2};
 const unsigned long DEN[]={1,6,180,2835,37800,467775,3831077250UL,127702575UL};
 for(int j=1;j<=std::min(J,7);j++)assert(c[j]==Qr(NUM[j],DEN[j]));
 Z L=1;for(int p=2;p<=2*J+1;p++){bool prime=true;for(int d=2;d*d<=p;d++)if(p%d==0){prime=false;break;}if(prime)L*=p;}
 // The recurrence, rather than a denominator theorem, certifies exact scaling.
 for(int j=1;j<=J;j++)if(powz(L,2*j)%c[j].get_den()!=0)L*=c[j].get_den();
 std::vector<Z>b(J+1);for(int j=1;j<=J;j++){Z v=c[j].get_num()*powz(L,2*j);assert(v%c[j].get_den()==0);b[j]=v/c[j].get_den();}
 std::cerr<<"SYMBOL q="<<q<<" L="<<L<<" c_last="<<c[J]<<"\n";
 return {L,b,powz(2*L,q)*falling(q,q)};
}
P hstar(int q,int k,const std::vector<int>&a,const Symbol&sym,std::vector<Z>*Ls=nullptr){
 int r=a.size(),Q=q+1,n=r+Q,C=0;for(int x:a)C+=x;assert(q>=2&&C<=k);
 const Z& L=sym.L;int J=q/2;std::vector<Z> ps(2*J+1);for(int x:a){Z z=1;for(int j=1;j<=2*J;j++){z*=x;ps[j]+=z;}}
 std::vector<P> b(J+1);for(int j=1;j<=J;j++){const Z& c=sym.coeff[j];b[j].resize(2*j+1);b[j][0]=-c*Q;for(int i=1;i<=2*j;i++)b[j][i]=c*choose(2*j,i)*ps[i];}
 P z={L*Q,L*(2*k-C)};std::vector<P>A(q+1);A[0]={Z(1)};
 for(int l=0;l<q;l++){A[l+1]=mul(z,A[l]);for(int j=1;2*j<=l+1;j++)addmul(A[l+1],mul(b[j],A[l+1-2*j]),2*j*falling(l,2*j-1));}
 P E=std::move(A[q]);for(int x:a)E=mul(E,P{Z(1),Z(x)});
 const Z&denom=sym.denom;std::vector<Z> vals(n);for(int m=0;m<n;m++){Z v=eval(E,m);assert(v%denom==0);vals[m]=v/denom;assert(vals[m]>0);}assert(vals[0]==1);
 P H(n);std::vector<Z> chooseN(n);for(int j=0;j<n;j++)chooseN[j]=(j%2?-1:1)*choose(n,j);
 for(int i=0;i<n;i++)for(int j=0;j<=i;j++)H[i]+=chooseN[j]*vals[i-j];
 trim(H);assert(!H.empty()&&H[0]==1);for(auto&z:H)assert(z>=0);
 int delta=(n+k-1)/k;if(k==1||(!a.empty()&&a.front()==1))delta=std::max(delta,2);assert(int(H.size())-1==n-delta);
 if(Ls)*Ls=std::move(vals);return H;
}
Z count_dp(int m,int k,const std::vector<int>&a,int q){int M=m*k;std::vector<Z> f(M+1);f[0]=1;std::vector<int> caps=a;caps.insert(caps.end(),q+1,k);for(int c:caps){int width=m*c+1;Z s=0;std::vector<Z> g(M+1);for(int i=0;i<=M;i++){s+=f[i];if(i>=width)s-=f[i-width];g[i]=s;}f.swap(g);}return f[M];}
struct Sample{int n,e;}; // positive dyadic n*2^e
long double ld(const Z&z){if(z==0)return 0;size_t bits=mpz_sizeinbase(z.get_mpz_t(),2);if(bits<=64)return (long double)z.get_ui();Z a;mpz_tdiv_q_2exp(a.get_mpz_t(),z.get_mpz_t(),bits-64);return std::ldexp((long double)a.get_ui(),int(bits)-64);}
int exact_sign(const P&p,Sample s){Z v=p.back();if(s.e>=0){for(int i=int(p.size())-2;i>=0;i--){v*=-s.n;mpz_mul_2exp(v.get_mpz_t(),v.get_mpz_t(),s.e);v+=p[i];}}else{Z t;int d=0;for(int i=int(p.size())-2;i>=0;i--){v*=-s.n;d-=s.e;mpz_mul_2exp(t.get_mpz_t(),p[i].get_mpz_t(),d);v+=t;}}return sign(v);}
std::pair<int,long double> approx_sign(const std::vector<long double>&p,long double x){long double f=0,g=0;int d=int(p.size())-1;int parity=1;if(x<=1){for(int i=d;i>=0;i--){f=f*(-x)+p[i];g=g*x+p[i];}}else{x=1/x;for(int i=0;i<=d;i++){f=f*(-x)+p[i];g=g*x+p[i];}parity=d%2?-1:1;}return {(f>0?1:f<0?-1:0)*parity,g==0?0:std::abs(f)/g};}
// Floating point only proposes samples. The exact ordered sign sequence is the certificate.
bool sign_proof(const P&p,int grid){int d=int(p.size())-1;if(d==0)return true;std::vector<long double>a;for(auto&z:p){if(z<=0)return false;a.push_back(ld(z));}long double mn=1e9,mx=-1e9;for(int i=0;i<d;i++){long double v=std::log2(a[i]/a[i+1]);mn=std::min(mn,v);mx=std::max(mx,v);}if(!std::isfinite(mn)||!std::isfinite(mx)||mx-mn>1000)return false;int lo=int(std::floor(mn))-2,hi=int(std::ceil(mx))+2;int lg=0;while((1<<lg)<grid)lg++;assert((1<<lg)==grid);
 int old=0;long double best=-1;Sample rep{};std::vector<Sample> samples;
 for(int e=lo;e<=hi;e++)for(int n=grid;n<2*grid;n++){Sample s{n,e-lg};auto [sg,score]=approx_sign(a,std::ldexp((long double)n,s.e));if(!sg)continue;if(sg!=old){if(old)samples.push_back(rep);old=sg;best=-1;}if(score>best){best=score;rep=s;}}
 if(old)samples.push_back(rep);int prev=1,changes=0;for(auto s:samples){int sg=exact_sign(p,s);if(sg&&sg!=prev){changes++;prev=sg;}}int last=d%2?-1:1;if(last!=prev)changes++;return changes==d;}
int main(int argc,char**argv){if(argc!=6){std::cerr<<"usage: checker q file expected start stop\n";return 2;}int q=atoi(argv[1]);assert(q>=2);std::ifstream in(argv[2]);assert(in);long long expected=atoll(argv[3]),start=atoll(argv[4]),stop=atoll(argv[5]);assert(0<=start&&start<stop&&stop<=expected);Symbol sym=symbol(q);long long line=0,passed=0,degs=0,dp=0,signs=0,sturm=0,sturm_samples=0;auto begin=std::chrono::steady_clock::now();std::string row;while(std::getline(in,row)){std::istringstream parser(row);int k,r;assert(bool(parser>>k>>r));assert(k>=1&&r>=0&&r<=k);std::vector<int>a(r);int C=0;for(int&i:a){assert(bool(parser>>i));assert(i>0&&i<k);C+=i;}std::string extra;assert(!(parser>>extra));assert(C<=k&&std::is_sorted(a.begin(),a.end()));long long idx=line++;assert(line<=expected);if(idx<start||idx>=stop)continue;
 std::vector<Z> vals;P H=hstar(q,k,a,sym,&vals);bool ok=sign_proof(H,8)||sign_proof(H,16)||sign_proof(H,32);if(ok)signs++;else{sturm++;ok=simple_negative(H);}if(!ok){std::cerr<<"FAIL q="<<q<<" k="<<k<<" a=";for(int x:a)std::cerr<<x<<",";std::cerr<<" H=";for(auto&z:H)std::cerr<<z<<",";std::cerr<<"\n";return 1;}
 // Every 127th residual: independent all-m DP, and Sturm even when signs passed.
 if(idx%127==0){assert(simple_negative(H));sturm_samples++;for(int m=0;m<int(vals.size());m++){assert(vals[m]==count_dp(m,k,a,q));dp++;}}
 passed++;degs+=H.size()-1;if(passed%1000==0)std::cerr<<"progress q="<<q<<" passed="<<passed<<" line="<<line<<" signs="<<signs<<" sturm="<<sturm<<" seconds="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-begin).count()<<"\n";
 }
 assert(in.eof()&&!in.bad());assert(line==expected&&passed==stop-start&&signs+sturm==passed);
 std::cout<<"PASS q="<<q<<" expected="<<expected<<" start="<<start<<" stop="<<stop<<" profiles="<<passed<<" degrees="<<degs<<" independent_dp_values="<<dp<<" sturm_samples="<<sturm_samples<<" sign_certificates="<<signs<<" sturm_fallback="<<sturm<<" seconds="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-begin).count()<<"\n";
}
