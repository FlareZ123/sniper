#include <gmpxx.h>
#include <vector>
#include <iostream>
#include <fstream>
#include <chrono>
#include <cassert>
using namespace std; using Z=mpz_class;using P=vector<Z>;
int deg(const P&a){return (int)a.size()-1;}void trim(P&a){while(!a.empty()&&!a.back())a.pop_back();}
P readP(const char*path){ifstream f(path);int n;f>>n;P a(n);for(auto&x:a)f>>x;assert(f&&a.back()!=0);return a;}
Z powz(const Z&a,unsigned k){Z z;mpz_pow_ui(z.get_mpz_t(),a.get_mpz_t(),k);return z;}
void exact_div(Z&a,const Z&b){assert(b!=0 && mpz_divisible_p(a.get_mpz_t(),b.get_mpz_t()));mpz_divexact(a.get_mpz_t(),a.get_mpz_t(),b.get_mpz_t());}
P prem(P f,const P&g){int n=deg(f),m=deg(g),l=n-m+1;if(n<m)return f;const Z&b=g.back();while(deg(f)>=m){int k=deg(f)-m;Z z=f.back();--l;for(int i=0;i<deg(f);++i){f[i]*=b;if(i>=k&&i-k<=m)mpz_submul(f[i].get_mpz_t(),z.get_mpz_t(),g[i-k].get_mpz_t());}f.pop_back();trim(f);}if(l&&f.size()){Z t=powz(b,l);for(Z&z:f)z*=t;}return f;}
Z resultant(P f,P g){int n=deg(f),m=deg(g);if(n<m){swap(f,g);swap(n,m);}assert(m>=0);int d=n-m;P h=prem(f,g);if((d+1)%2)for(Z&z:h)z=-z;Z lc=g.back(),c=-powz(lc,d),last=-c;auto start=chrono::steady_clock::now();int it=0;while(!h.empty()){int k=deg(h);f=move(g);g=move(h);d=m-k;m=k;Z b=-lc*powz(c,d);h=prem(f,g);for(Z&z:h)exact_div(z,b);lc=g.back();if(d>1){c=powz(-lc,d);Z q=powz(-last,d-1);exact_div(c,q);}else c=-lc;last=-c;it++;if(it%25==0||m==0)cerr<<"iteration "<<it<<" degree "<<m<<" bits "<<mpz_sizeinbase(lc.get_mpz_t(),2)<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";}
if(m>0)return 0;return last;}
int main(int argc,char**argv){assert(argc==3);P f=readP(argv[1]),g=readP(argv[2]);Z r=resultant(move(f),move(g));cout<<r<<"\n";cerr<<"resultant bits "<<mpz_sizeinbase(r.get_mpz_t(),2)<<"\n";}
