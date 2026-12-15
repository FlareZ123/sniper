// Exact odd shifted roots: positive packed convolution, reflected signs,
// adaptive floor Horner, and primitive-integer Sturm for small exceptions.
#include <gmpxx.h>
#include <vector>
#include <iostream>
#include <cmath>
#include <cassert>
#include <cstdlib>
#include <cstdint>
#include <algorithm>
using Z=mpz_class; using P=std::vector<Z>;
unsigned bits(const Z&z){return z==0?0:mpz_sizeinbase(z.get_mpz_t(),2);}
Z choose(unsigned n,unsigned k){Z z;mpz_bin_uiui(z.get_mpz_t(),n,k);return z;}
void trim(P& p){while(!p.empty()&&p.back()==0)p.pop_back();}
void primitive(P& p){trim(p);if(p.empty())return;Z g=0;for(auto&z:p){mpz_gcd(g.get_mpz_t(),g.get_mpz_t(),z.get_mpz_t());if(g==1)return;}assert(g>0);if(g!=1)for(auto&z:p)z/=g;}
P negative_remainder(P a,const P&b){assert(!b.empty());const Z lead=b.back(),scale=abs(lead);const int sign=sgn(lead);while(a.size()>=b.size()){size_t gap=a.size()-b.size();Z c=sign*a.back();for(auto&z:a)z*=scale;for(size_t j=0;j<b.size();++j)a[gap+j]-=c*b[j];primitive(a);}for(auto&z:a)z=-z;return a;}
Z pack(const P&v,size_t words,int parity=-1){std::vector<uint64_t> buf(v.size()*words);size_t count;for(size_t i=0;i<v.size();++i)if(parity<0||int(i%2)==parity){assert(v[i]>=0&&bits(v[i])<=words*64);mpz_export(buf.data()+i*words,&count,-1,8,0,0,v[i].get_mpz_t());assert(count<=words);}Z z;mpz_import(z.get_mpz_t(),buf.size(),-1,8,0,0,buf.data());return z;}
void accumulate(P&h,const Z&p,const P&c,size_t words,int parity){Z z=pack(c,words,parity);z*=p;mpz_fdiv_r_2exp(z.get_mpz_t(),z.get_mpz_t(),c.size()*words*64);std::vector<uint64_t> buf(c.size()*words);size_t count;mpz_export(buf.data(),&count,-1,8,0,0,z.get_mpz_t());assert(count<=buf.size());Z a;for(size_t i=0;i<c.size();++i){mpz_import(a.get_mpz_t(),words,-1,8,0,0,buf.data()+i*words);if(parity)h[i]-=a;else h[i]+=a;}}
struct Pair {P plus,minus;unsigned s;};
Pair coeffs(unsigned t,unsigned d){unsigned E=(d-1)*t,M=d*t+1,L=E/2,s=0,bp=0,bc=0;P p(L+1),m(L+1),c(L+1),h(E+1),g(E+1);for(unsigned n=0;n<=L;++n){Z b=choose(t+n,t),bplus=b+d-1;mpz_bin_ui(p[n].get_mpz_t(),bplus.get_mpz_t(),d);mpz_bin_ui(m[n].get_mpz_t(),b.get_mpz_t(),d);c[n]=choose(M,n);bp=std::max({bp,bits(p[n]),bits(m[n])});bc=std::max(bc,bits(c[n]));if(n==s&&m[n]==0)++s;}
size_t words=(bp+bc+bits(Z(L+1))+64)/64;Z pp=pack(p,words),mm=pack(m,words);for(int parity=0;parity<=1;++parity){accumulate(h,pp,c,words,parity);accumulate(g,mm,c,words,parity);}
if(t<=20)for(unsigned k=0;k<=L;++k){Z a=0,b=0;for(unsigned j=0;j<=k;++j)if(j&1){a-=c[j]*p[k-j];b-=c[j]*m[k-j];}else{a+=c[j]*p[k-j];b+=c[j]*m[k-j];}assert(a==h[k]&&b==g[k]);}
for(unsigned k=0;k<=L;++k){if(2*k==E)assert(h[k]==g[k]);h[E-k]=g[k];g[E-k]=h[k];}assert(h[0]==1&&g[E]==1&&h[E-s]>0&&g[s]>0);for(unsigned k=0;k<s;++k)assert(g[k]==0&&h[E-k]==0);trim(h);assert(h.size()==E-s+1);for(const Z&z:h)assert(z>0);assert(2*h[2]>h[1]*h[1]);return{h,g,s};}
struct Node {unsigned long u;unsigned den;};
bool less(Node a,Node b){Z x(a.u),y(b.u);x<<=b.den;y<<=a.den;return x<y;}
void floor_scale(Z&out,const Z&z,long delta){if(delta>=0)mpz_mul_2exp(out.get_mpz_t(),z.get_mpz_t(),delta);else mpz_fdiv_q_2exp(out.get_mpz_t(),z.get_mpz_t(),-delta);}
long ceil256(long f){return f>=0?(f+255)/256:f/256;}
int horner_sign(const P&h,const std::vector<unsigned>&hb,Node x,long ell,unsigned prec){Z v=0,a,c;long f=0,e=0;bool live=false;for(long i=long(h.size())-1;i>=0;--i){if(!live&&!hb[i])continue;long next=live?f+ell:-1000000000L;if(hb[i])next=std::max(next,256*(long(hb[i])-long(prec)));long en=ceil256(next);if(live){mpz_mul_ui(a.get_mpz_t(),v.get_mpz_t(),x.u);mpz_neg(a.get_mpz_t(),a.get_mpz_t());floor_scale(a,a,e-long(x.den)-en);}else a=0;floor_scale(c,h[i],-en);v=a+c;f=next;e=en;live=true;}Z err=4*h.size();if(v>err)return 1;if(v<-err)return -1;return 0;}
int sign_at(const P&h,const std::vector<unsigned>&hb,Node x,unsigned&start){assert(x.u>0&&!less(Node{1,0},x));if(!less(x,Node{1,0})){Z a=0;for(size_t i=0;i<h.size();++i)if(i&1)a-=h[i];else a+=h[i];return mpz_sgn(a.get_mpz_t());}Z b(x.u);mpz_pow_ui(b.get_mpz_t(),b.get_mpz_t(),256);long ell=long(bits(b))-256*long(x.den);unsigned maxb=*std::max_element(hb.begin(),hb.end());for(unsigned prec=start;prec<=std::max(1024U,4*maxb+1024);prec*=2){int a=horner_sign(h,hb,x,ell,prec);if(a){start=std::max(128U,prec/2);return a;}}return 0;}
Node propose(long double z){if(z<=0||z>=1)return{0,0};int e;long double m=frexpl(z,&e);unsigned long u=llroundl(ldexpl(m,52));assert(e<=0);return{u,unsigned(52-e)};}
bool grid(const P&h,unsigned t,unsigned d,unsigned first,const Z&lower_a=0,const Z&lower_b=1){std::vector<unsigned> hb;for(const Z&z:h)hb.push_back(bits(z));unsigned E=(d-1)*t,J=E/2,start=128;Node prev{0,0};auto above=[&](Node x){if(!x.u)return false;Z a=Z(x.u)*lower_b,b=lower_a;b<<=x.den;return a>b;}; const long double pi=acosl(-1.L),alpha=pi/d,p=(d-1)/2.L;for(unsigned j=first;j<=J;++j){int want=j%2?-1:1;Node q{0,0};if(2*j==E){if(sign_at(h,hb,{1,0},start)==want)q={1,0};}else if(j==first&&h[0]==0){Node x{1,512};if(sign_at(h,hb,x,start)==want)q=x;}if(!q.u&&2*j<E){
 // The series-centered radius is a proposal only. The integer sign and
 // ordering test are the certificate; no numerical root approximation.
 auto logz=[](const Z&z){long e;double m=mpz_get_d_2exp(&e,z.get_mpz_t());return logl(m)+e*logl(2.L);};
 Z b0=choose(t+j-1,t),b1=choose(t+j+1,t),p0,p1;
 if(h[0]!=0){b0+=d-1;b1+=d-1;}mpz_bin_ui(p0.get_mpz_t(),b0.get_mpz_t(),d);mpz_bin_ui(p1.get_mpz_t(),b1.get_mpz_t(),d);
 if(p0>0&&p1>0){Node x=propose(expl((logz(p0)-logz(p1))/2));if(above(x)&&less(prev,x)&&less(x,Node{1,0})&&sign_at(h,hb,x,start)==want)q=x;}
 }if(!q.u&&2*j<E){for(int k=0;k<=768;++k){int off=k==0?0:((k+1)/2)*(k%2?-1:1);long double phase=j+off/128.L;if(j==first&&k==0&&h[0]==0)phase=j-.75L;long double beta=(phase+p/d)*pi/(d*t+1);if(beta<=0)continue;Node x=propose(powl(sinl(beta)/sinl(alpha+beta),d));if(above(x)&&less(prev,x)&&less(x,Node{1,0})&&sign_at(h,hb,x,start)==want){q=x;break;}}}if(!q.u){std::cerr<<"grid failure d="<<d<<" t="<<t<<" j="<<j<<" first="<<first<<std::endl;return false;}assert(above(q)&&less(prev,q)&&!less(Node{1,0},q));prev=q;}return true;}
unsigned variations(const std::vector<int>&a){unsigned n=0;int last=0;for(int s:a)if(s){if(last&&s!=last)++n;last=s;}return n;}
std::pair<unsigned,bool> sturm(P a){P b(a.size()-1);for(size_t i=1;i<a.size();++i)b[i-1]=a[i]*i;std::vector<int> neginf,zero;auto add=[&](const P&p){neginf.push_back(sgn(p.back())*((p.size()-1)%2?-1:1));zero.push_back(sgn(p.front()));};primitive(a);primitive(b);add(a);add(b);while(b.size()>1){P c=negative_remainder(a,b);if(c.empty())break;assert(c.size()<b.size());add(c);a=std::move(b);b=std::move(c);}unsigned v0=variations(zero),vmin=variations(neginf);assert(vmin>=v0);return{vmin-v0,b.size()==1};}
int main(){unsigned d,t,k0,count;Z a,b;while(std::cin>>d>>t>>k0>>count>>a>>b){assert(d>=11&&d<=63&&t>=3&&t%2&&a>0&&a<b);auto h=coeffs(t,d);unsigned E=t*(d-1),K=E/2;assert(k0<K);bool ok=grid(h.plus,t,d,k0+1,a,b)&&grid(h.minus,t,d,h.s);std::cout<<(ok?"PASS":"FAIL")<<" d="<<d<<" t="<<t<<" N="<<count<<" k0="<<k0<<std::endl;}return 0;}
