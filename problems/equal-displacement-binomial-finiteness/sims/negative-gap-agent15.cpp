// Exact all-displacement negative-sector gap checker. Analytic cutoff and monotonicity in accompanying proof.
#include <gmpxx.h>
#include <iostream>
#include <vector>
#include <algorithm>
#include <chrono>
using Z=mpz_class;
Z powz(Z a,unsigned long n){Z r;mpz_pow_ui(r.get_mpz_t(),a.get_mpz_t(),n);return r;}
Z rise(const Z& x, unsigned long n){if(n==0)return 1;if(n<16){Z v=1;for(unsigned long i=0;i<n;++i)v*=x+i;return v;}auto h=n/2;return rise(x,h)*rise(x+h,n-h);}
Z threshold(unsigned long d){unsigned long m=d*(d+1),a=std::max(8*d,4*m);while(powz(2,a)<=2*powz(Z(4)*a*a,m))++a;return Z(a);}
std::vector<Z> scan(unsigned long a,unsigned long d){
 unsigned long x=a+d;Z Wmax=powz(Z(4)*a*a,d+1), tmax=Wmax-x, c=rise(Z(a),d);
 auto sign=[&](const Z& t){Z l=c*rise(Z(x)+2*t,a),r=rise(Z(a)+t,x);return cmp(l,r);};
 auto inc=[&](const Z& t){Z q=Z(x)+2*t;return cmp(Z((q+a)*(q+a+1)*(a+t)),Z(q*(q+1)*(a+t+x)))>0;};
 Z peak=2;if(inc(2)){if(inc(tmax))peak=tmax;else{Z l=2,h=tmax;while(h-l>1){Z m=(l+h)/2;if(inc(m))l=m;else h=m;}peak=h;}}
 int s=sign(peak);if(s<0)return {};if(s==0){std::vector<Z> r{peak};if(peak<tmax&&sign(peak+1)==0)r.push_back(peak+1);return r;}
 std::vector<Z> result;Z lo=2,hi=peak;
 if(sign(lo)<=0){while(hi-lo>1){Z m=(lo+hi)/2;if(sign(m)<0)lo=m;else hi=m;}if(sign(lo)==0)result.push_back(lo);if(hi!=lo&&sign(hi)==0)result.push_back(hi);}
 lo=peak;hi=tmax;
 if(sign(hi)<=0){while(hi-lo>1){Z m=(lo+hi)/2;if(sign(m)>0)lo=m;else hi=m;}if(sign(lo)==0)result.push_back(lo);if(hi!=lo&&sign(hi)==0)result.push_back(hi);}
 return result;
}
int main(int argc,char**argv){unsigned long first=argc>1?std::stoul(argv[1]):1,last=argc>2?std::stoul(argv[2]):first;unsigned long mina=argc>3?std::stoul(argv[3]):0,maxa=argc>4?std::stoul(argv[4]):0;
 for(auto d=first;d<=last;++d){auto a0=threshold(d).get_ui();unsigned long from=std::max(d+1,mina),to=maxa?std::min(maxa,a0-1):a0-1,hits=0;auto s=std::chrono::steady_clock::now();for(auto a=from;a<=to;++a){for(auto t:scan(a,d)){++hits;std::cout<<"HIT "<<a<<' '<<d<<' '<<t<<std::endl;}}std::cout<<"d="<<d<<" a0="<<a0<<" tested="<<from<<".."<<to<<" hits="<<hits<<" sec="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-s).count()<<std::endl;}}
