// Exact integer Sturm certificates for adjacent A268434 quotient rows.
// g++ -O3 -std=c++17 lah_sturm.cpp -lgmpxx -lgmp -o lah_sturm
#include <gmpxx.h>
#include <vector>
#include <iostream>
#include <stdexcept>
#include <cstdlib>
using Z=mpz_class;
using Poly=std::vector<Z>;
void trim(Poly &a){while(!a.empty()&&a.back()==0)a.pop_back();}
void primitive(Poly &a){Z d=0; for(auto &x:a){mpz_gcd(d.get_mpz_t(),d.get_mpz_t(),x.get_mpz_t());if(d==1)return;}if(d>1)for(auto &x:a)mpz_divexact(x.get_mpz_t(),x.get_mpz_t(),d.get_mpz_t());}
Poly neg_prem(Poly a,const Poly &b){const Z lc=b.back();if(lc<=0)throw std::runtime_error("nonpositive divisor");while(a.size()>=b.size()) {Z z,u=a.back();size_t k=a.size()-b.size();mpz_gcd(z.get_mpz_t(),lc.get_mpz_t(),u.get_mpz_t());Z h=lc/z,v=u/z;for(auto &x:a)x*=h;for(size_t i=0;i<b.size();i++)a[k+i]-=v*b[i];trim(a);primitive(a);}for(auto &x:a)x=-x;return a;}
Poly next_row(const Poly &q,unsigned n){Poly r(n+1);for(unsigned k=0;k<=n;k++){if(k<n)r[k]=q[k]*(Z(n)*n+Z(k+1)*(k+1));if(k>0)r[k]+=q[k-1];}return r;}
bool certify(Poly f,Poly g){if(g.size()!=f.size()+1||f.back()<=0||g.back()<=0)return false;primitive(f);primitive(g);while(f.size()>1){Poly h=neg_prem(g,f);if(h.size()+1!=f.size()||h.back()<=0)return false;g=std::move(f);f=std::move(h);}return f[0]>0;}
int main(int argc,char **argv){unsigned start=argc>1?std::atoi(argv[1]):1,stop=argc>2?std::atoi(argv[2]):100;Poly q{1};for(unsigned n=1;n<=stop;n++){Poly r=next_row(q,n);if(n>=start&&!certify(q,r)){std::cerr<<"FAIL "<<n<<"\n";return 1;}q=std::move(r);if(n>=start&&(n%10==0||n==stop))std::cout<<"PASS Q_"<<n-1<<" vs Q_"<<n<<std::endl;}std::cout<<"CERTIFIED "<<start<<".."<<stop<<"\n";}
