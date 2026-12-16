// Exact arbitrary-length reverse-arm sieve for prime K=3630+A, gcd(K,1089)=1.
// Compile: g++ -O3 -std=c++17 -fopenmp forest_prime_index98.cpp -lgmpxx -lgmp -o sieve98
// Run: OMP_NUM_THREADS=4 ./sieve98 41 1 121
#include <gmpxx.h>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <vector>
#include <omp.h>
using Z=mpz_class;
struct Entry { uint64_t fp, mask; bool operator<(const Entry& o) const {return fp<o.fp;} };
struct Ring {
  unsigned K; Z N, scratch; long invM;
  Ring(unsigned k):K(k),N((Z(1)<<k)-1),invM(0){
    if(std::gcd(k,1089u)!=1) throw std::runtime_error("gcd");
    for(unsigned d=2;d*d<=k;d++)if(k%d==0)throw std::runtime_error("nonprime K");
    for(unsigned d=1;d<k;d++)if((1089ul*d)%k==1){invM=d;break;}
    if(invM==0)throw std::runtime_error("no inverse");
  }
  Z powX(long e) const {long a=(e%K)*invM%K; if(a<0)a+=K; return Z(1)<<a;}
  Z binom(long e)const{ Z z=1-powX(e); if(z<0)z+=N;return z; }
  Z inv(const Z& x)const{Z z;if(!mpz_invert(z.get_mpz_t(),x.get_mpz_t(),N.get_mpz_t()))throw std::runtime_error("nonunit");return z;}
  // x,y canonical in [0,N). Product <2^(2K); one fold plus one subtraction.
  void mul(Z& z,const Z& x,const Z& y){mpz_mul(z.get_mpz_t(),x.get_mpz_t(),y.get_mpz_t());mpz_fdiv_q_2exp(scratch.get_mpz_t(),z.get_mpz_t(),K);mpz_fdiv_r_2exp(z.get_mpz_t(),z.get_mpz_t(),K);z+=scratch;if(z>=N)z-=N;}
  Z prod(const Z& x,const Z& y){Z z;mul(z,x,y);return z;}
};
// Binary subset recursion. At level i, the running product has included exactly
// mask's chosen indices below i. Every mask is emitted once, including duplicates.
void gen(Ring& r,const std::vector<Z>& factors,unsigned i,unsigned end,uint64_t mask,const Z& value,std::vector<Entry>& out,std::vector<Z>& stack){
  if(i==end){out.push_back({mpz_get_ui(value.get_mpz_t()),mask});return;}
  gen(r,factors,i+1,end,mask,value,out,stack);
  r.mul(stack[i],value,factors[i]);
  gen(r,factors,i+1,end,mask|(uint64_t(1)<<i),stack[i],out,stack);
}
Z reconstruct(Ring& r,const std::vector<Z>& factors,uint64_t mask,const Z& start){Z v=start; for(unsigned i=0;i<factors.size();i++)if(mask>>i&1)r.mul(v,v,factors[i]);return v;}
struct Result{unsigned long long fp=0,exact=0;};
Result run(unsigned A,unsigned w){
  Ring r(3630+A); std::vector<Z> L,R;
  for(unsigned s=1;s<A;s++){
    Z x=r.binom(-long(s)-long(w));Z y=r.binom(1089-long(s));
    Z ratio=r.prod(x,r.inv(y));
    if(s<=(A-1)/2)L.push_back(ratio);else R.push_back(r.inv(ratio));
  }
  Z T=r.prod(r.powX(-1089-long(w)),r.prod(r.binom(-long(A)),r.inv(r.binom(-long(A)-1089-long(w)))));
  std::vector<Entry> left,right;left.reserve(uint64_t(1)<<L.size());right.reserve(uint64_t(1)<<R.size());
  std::vector<Z> ls(L.size()),rs(R.size());gen(r,L,0,L.size(),0,Z(1),left,ls);gen(r,R,0,R.size(),0,T,right,rs);
  if(left.size()!=(uint64_t(1)<<L.size())||right.size()!=(uint64_t(1)<<R.size()))throw std::runtime_error("subset count");
  std::sort(left.begin(),left.end());std::sort(right.begin(),right.end());
  Result res;size_t i=0,j=0;
  while(i<left.size()&&j<right.size()){
    if(left[i].fp<right[j].fp){++i;continue;}if(right[j].fp<left[i].fp){++j;continue;}
    size_t i2=i+1,j2=j+1;while(i2<left.size()&&left[i2].fp==left[i].fp)++i2;while(j2<right.size()&&right[j2].fp==right[j].fp)++j2;
    for(size_t a=i;a<i2;a++)for(size_t b=j;b<j2;b++){
      ++res.fp;if(reconstruct(r,L,left[a].mask,Z(1))==reconstruct(r,R,right[b].mask,T)){
        ++res.exact;
        #pragma omp critical
        std::cerr<<"EXACT "<<A<<' '<<w<<' '<<left[a].mask<<' '<<right[b].mask<<'\n';
      }
    }i=i2;j=j2;
  }return res;
}
int main(int argc,char**argv){
  if(argc!=4)return 2;unsigned A=std::stoul(argv[1]),lo=std::stoul(argv[2]),hi=std::stoul(argv[3]);if(A<2||A>47||lo<1||hi>121||lo>hi)return 2;
  // K prime is enough for the unit checks; all inversions are nevertheless checked.
  Ring check(3630+A); if(sizeof(unsigned long)<8)return 2;
  unsigned long long fp=0,exact=0,rows=0;
  #pragma omp parallel for schedule(dynamic) reduction(+:fp,exact,rows)
  for(unsigned w=lo;w<=hi;w++)if(w!=120){auto x=run(A,w);fp+=x.fp;exact+=x.exact;++rows;
    #pragma omp critical
    std::cout<<"ROW "<<A<<' '<<w<<' '<<x.fp<<' '<<x.exact<<std::endl;
  }
  std::cout<<"TOTAL "<<A<<' '<<lo<<' '<<hi<<' '<<rows<<' '<<fp<<' '<<exact<<std::endl;
}
