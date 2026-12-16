#pragma once
#include <gmpxx.h>
#include <vector>
#include <algorithm>
#include <iostream>
using Z=mpz_class;using V=std::vector<Z>;
inline Z binom(unsigned n,unsigned k){Z z;mpz_bin_uiui(z.get_mpz_t(),n,k);return z;}
inline Z factorial(unsigned n){Z z;mpz_fac_ui(z.get_mpz_t(),n);return z;}
inline V matches(int k){V old(1,Z(1));for(int c=1;c<4;c++){V cur((c+1)*k/2+1);for(int p=0;p<(int)old.size();p++)if(old[p]!=0){int free=c*k-2*p;Z v=old[p];cur[p]+=v;for(int i=1;i<=std::min(k,free);i++){v*=unsigned(free-i+1);v*=unsigned(k-i+1);mpz_divexact_ui(v.get_mpz_t(),v.get_mpz_t(),i);cur[p+i]+=v;}}old=std::move(cur);}return old;}
inline V row(int n,const std::vector<V>& ms){V f(n+1);f[0]=1;for(int m=1;m<=n;m++)f[m]=f[m-1]*(n-m+1);V a(n/2+1);for(int k=0;k<=n/2;k++){Z z=0;for(int p=0;p<(int)ms[k].size();p++){int m=4*k-p;if(m<=n)z+=ms[k][p]*f[m];}Z d=factorial(k);d=d*d*d*d;mpz_divexact(a[k].get_mpz_t(),z.get_mpz_t(),d.get_mpz_t());}return a;}
inline V rowprefix(int n,const std::vector<V>& ms,int K){V f(std::min(n,4*K)+1);f[0]=1;for(int m=1;m<(int)f.size();m++)f[m]=f[m-1]*(n-m+1);V a(K+1);for(int k=0;k<=K;k++){Z z=0;for(int p=0;p<(int)ms[k].size();p++){int m=4*k-p;if(m<(int)f.size())z+=ms[k][p]*f[m];}Z d=factorial(k);d=d*d*d*d;mpz_divexact(a[k].get_mpz_t(),z.get_mpz_t(),d.get_mpz_t());}return a;}
