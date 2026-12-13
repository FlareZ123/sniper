// Exact clipped-prism residual checks, q <= 15. GMP integers only.
// Input lines: k r a_1 ... a_r (sorted, 0<=sum a_i<=k, 0<a_i<k).
#include <gmpxx.h>
#include <vector>
#include <iostream>
#include <fstream>
#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
using Z=mpz_class;using P=std::vector<Z>;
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
// Coefficients of log(sinh T / T) through T^14.
const long NUM[]={0,1,-1,1,-1,1,-691,2};
const unsigned long DEN[]={1,6,180,2835,37800,467775,3831077250UL,127702575UL};
P hstar(int q,int k,const std::vector<int>&a,std::vector<Z>*Ls=nullptr){
 int r=a.size(),Q=q+1,n=r+Q,C=0;for(int x:a)C+=x;assert(q>=2&&q<=15&&C<=k);
 // Scaling T by L makes every required log coefficient integral.
 Z L=30030;int J=q/2;std::vector<Z> ps(2*J+1);for(int x:a){Z z=1;for(int j=1;j<=2*J;j++){z*=x;ps[j]+=z;}}
 std::vector<P> b(J+1);for(int j=1;j<=J;j++){Z c=NUM[j]*powz(L,2*j);assert(c%DEN[j]==0);c/=DEN[j];b[j].resize(2*j+1);b[j][0]=-c*Q;for(int i=1;i<=2*j;i++)b[j][i]=c*choose(2*j,i)*ps[i];}
 P z={L*Q,L*(2*k-C)};std::vector<P>A(q+1);A[0]={Z(1)};
 for(int l=0;l<q;l++){A[l+1]=mul(z,A[l]);for(int j=1;2*j<=l+1;j++)addmul(A[l+1],mul(b[j],A[l+1-2*j]),2*j*falling(l,2*j-1));}
 P E=std::move(A[q]);for(int x:a)E=mul(E,P{Z(1),Z(x)});
 Z denom=powz(2*L,q)*falling(q,q);std::vector<Z> vals(n);for(int m=0;m<n;m++){Z v=eval(E,m);assert(v%denom==0);vals[m]=v/denom;assert(vals[m]>0);}assert(vals[0]==1);
 P H(n);std::vector<Z> chooseN(n);for(int j=0;j<n;j++)chooseN[j]=(j%2?-1:1)*choose(n,j);
 for(int i=0;i<n;i++)for(int j=0;j<=i;j++)H[i]+=chooseN[j]*vals[i-j];
 trim(H);assert(!H.empty()&&H[0]==1);for(auto&z:H)assert(z>=0);
 int delta=(n+k-1)/k;if(k==1||(!a.empty()&&a.front()==1))delta=std::max(delta,2);assert(int(H.size())-1==n-delta);
 if(Ls)*Ls=std::move(vals);return H;
}
Z count_dp(int m,int k,const std::vector<int>&a,int q){int M=m*k;std::vector<Z> f(M+1);f[0]=1;std::vector<int> caps=a;caps.insert(caps.end(),q+1,k);for(int c:caps){int width=m*c+1;Z s=0;std::vector<Z> g(M+1);for(int i=0;i<=M;i++){s+=f[i];if(i>=width)s-=f[i-width];g[i]=s;}f.swap(g);}return f[M];}
int main(int argc,char**argv){if(argc<3){std::cerr<<"usage: checker q file [start [stop]]\n";return 2;}int q=atoi(argv[1]);std::ifstream in(argv[2]);assert(in);long long start=argc>3?atoll(argv[3]):0,stop=argc>4?atoll(argv[4]):(1LL<<60);int k,r;long long line=0,passed=0,degs=0,dp=0;auto begin=std::chrono::steady_clock::now();while(in>>k>>r){assert(k>=1&&r>=0);std::vector<int>a(r);int C=0;for(int&i:a){assert(bool(in>>i));assert(i>0&&i<k);C+=i;}assert(C<=k&&std::is_sorted(a.begin(),a.end()));if(line++<start)continue;if(line-1>=stop)break;
 std::vector<Z> vals;P H=hstar(q,k,a,&vals);if(!simple_negative(H)){std::cerr<<"FAIL q="<<q<<" k="<<k<<" a=";for(int x:a)std::cerr<<x<<",";std::cerr<<" H=";for(auto&z:H)std::cerr<<z<<",";std::cerr<<"\n";return 1;}
 // Deterministic independent composition DP on every 127th profile, at all m.
 if((line-1)%127==0){for(int m=0;m<int(vals.size());m++){assert(vals[m]==count_dp(m,k,a,q));dp++;}}
 passed++;degs+=H.size()-1;
 if(passed%1000==0)std::cerr<<"progress q="<<q<<" passed="<<passed<<" line="<<line<<" seconds="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-begin).count()<<"\n";
 }
 std::cout<<"PASS q="<<q<<" start="<<start<<" stop="<<std::min(stop,line)<<" profiles="<<passed<<" degrees="<<degs<<" independent_dp_values="<<dp<<" seconds="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-begin).count()<<"\n";
}
