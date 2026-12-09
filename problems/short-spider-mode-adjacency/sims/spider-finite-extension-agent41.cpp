#include <gmpxx.h>
#include <vector>
#include <iostream>
#include <algorithm>
#include <cassert>
using Z=mpz_class; using P=std::vector<Z>;
const Z zero=0;
const Z& get(const P&p,int i){return i>=0&&i<(int)p.size()?p[i]:zero;}
P shiftadd(const P&a,const P&b,const P&c={},int cs=2){P x(std::max({a.size(),b.empty()?size_t(0):b.size()+1,c.empty()?size_t(0):c.size()+cs}));for(int i=0;i<(int)x.size();++i)x[i]=get(a,i)+get(b,i-1)+get(c,i-cs);while(x.size()>1&&x.back()==0)x.pop_back();return x;}
long long check(const P&p,int num,int den){long long rows=0;for(int j=0;j+1<(int)p.size();++j){Z x=(j+1)*p[j+1]*p[j+1]-(j+2)*p[j]*get(p,j+2);assert(x>=0);assert(den*x<=num*p[j]*p[j+1]);++rows;}return rows;}
int main(int argc,char**argv){int maxL=argc>1?atoi(argv[1]):1999;P a={1},b={1,1},c={1,2};long long nh=check(b,2,1)+check(c,2,1),nk=check(P{1,2},7,3);for(int L=3;L<=maxL;++L){P H=shiftadd(c,b,a),K=shiftadd(c,b);nh+=check(H,2,1);nk+=check(K,7,3);a=std::move(b);b=std::move(c);c=std::move(H);}std::cout<<"L<= "<<maxL<<" H rows "<<nh<<" K rows "<<nk<<" PASS\n";}
