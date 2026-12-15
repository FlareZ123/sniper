#include <gmpxx.h>
#include <iostream>
#include <vector>
#include <stdexcept>
using Z=mpz_class; using P=std::vector<Z>;
void trim(P& a){while(!a.empty()&&a.back()==0)a.pop_back();}
Z powz(const Z& a,unsigned long n){Z r;mpz_pow_ui(r.get_mpz_t(),a.get_mpz_t(),n);return r;}
Z gcdz(const Z& a,const Z& b){Z r;mpz_gcd(r.get_mpz_t(),a.get_mpz_t(),b.get_mpz_t());return r;}
void quo(P& a,const Z& c){if(c==0)throw std::runtime_error("division by zero");for(Z& x:a){if(!mpz_divisible_p(x.get_mpz_t(),c.get_mpz_t()))throw std::runtime_error("nonexact division");mpz_divexact(x.get_mpz_t(),x.get_mpz_t(),c.get_mpz_t());}}
P prem(P f,const P& g){if(g.empty())throw std::runtime_error("prem zero");if(f.size()<g.size())return f;int n=f.size()-g.size()+1;const Z lc=g.back();while(!f.empty()&&f.size()>=g.size()){const Z c=f.back();const int k=f.size()-g.size();for(Z& x:f)x*=lc;for(int i=0;i<(int)g.size();++i)f[i+k]-=c*g[i];trim(f);--n;}if(n){Z z=powz(lc,n);for(Z& x:f)x*=z;}return f;}
// Brown's exact subresultant PRS; return absolute resultant, since only prime support matters.
Z resultant(P f,P g){trim(f);trim(g);if(f.empty()||g.empty())return 0;if(f.size()<g.size())std::swap(f,g);int d=f.size()-g.size();if(g.size()==1)return abs(powz(g[0],f.size()-1));P h=prem(f,g);if((d+1)&1)for(Z& x:h)x=-x;Z lc=g.back(),c=-powz(lc,d);while(!h.empty()){int olddeg=g.size()-1;f=std::move(g);g=std::move(h);d=olddeg-(int)(g.size()-1);Z b=-lc*powz(c,d);h=prem(f,g);quo(h,b);lc=g.back();if(d>1){Z num=powz(-lc,d),den=powz(c,d-1);if(!mpz_divisible_p(num.get_mpz_t(),den.get_mpz_t()))throw std::runtime_error("nonexact scalar division");mpz_divexact(c.get_mpz_t(),num.get_mpz_t(),den.get_mpz_t());}else c=-lc;}if(g.size()>1)return 0;return abs(c);}
int main(){std::ios::sync_with_stdio(false);std::cin.tie(nullptr);int n,m;while(std::cin>>n>>m){if(n<1||m<1)return 1;P a(n),b(m);for(Z& x:a)if(!(std::cin>>x))return 2;for(Z& x:b)if(!(std::cin>>x))return 2;std::cout<<resultant(a,b)<<std::endl;}}
