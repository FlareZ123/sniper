// Exact batch-primorial proof of P+(2^n*p_n+1)>p_n.
// Build: g++ -O3 -std=c++17 smooth_scan124.cpp -lgmpxx -lgmp -o smooth_scan124
// Usage: ./smooth_scan124 [N=100000] [batch=32] [start=1]
#include <gmpxx.h>
#include <algorithm>
#include <cassert>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <stdexcept>
#include <vector>
using namespace std;
using Z=mpz_class;

vector<unsigned> first_primes(unsigned n) {
  // Increase bound and sieve afresh if needed; the returned prefix is exact.
  uint64_t lim=max<uint64_t>(64,ceil((double)n*(log(max(3u,n))+log(log(max(3u,n))))+64));
  for (;;) {
    if(lim>UINT32_MAX-1) throw runtime_error("sieve bound exceeds uint32_t");
    vector<bool> composite(lim+1);
    for(uint64_t p=2;p*p<=lim;++p) if(!composite[p])
      for(uint64_t k=p*p;k<=lim;k+=p) composite[k]=true;
    vector<unsigned> ps; ps.reserve(n);
    for(uint64_t p=2;p<=lim&&ps.size()<n;++p) if(!composite[p]) ps.push_back(p);
    if(ps.size()==n) return ps;
    lim*=2;
  }
}
Z product_primes(const vector<unsigned>& p,size_t a,size_t b) {
  if(b-a<=32) {Z z=1;for(size_t i=a;i<b;++i) z*=p[i];return z;}
  size_t m=(a+b)/2;return product_primes(p,a,m)*product_primes(p,m,b);
}
Z make_number(unsigned n,unsigned p) {
  Z z=p;mpz_mul_2exp(z.get_mpz_t(),z.get_mpz_t(),n);++z;return z;
}
Z gcd_z(const Z& a,const Z& b) { Z g;mpz_gcd(g.get_mpz_t(),a.get_mpz_t(),b.get_mpz_t());return g; }
Z remove_supported(Z value,Z g) {
  while(g>1) {
    assert(mpz_divisible_p(value.get_mpz_t(),g.get_mpz_t()));
    mpz_divexact(value.get_mpz_t(),value.get_mpz_t(),g.get_mpz_t());
    if(value==1) return value;
    g=gcd_z(value,g);
  }
  return value;
}
struct Node {size_t a,b;int l=-1,r=-1;Z p;};
struct Scan {
  const vector<unsigned>& primes;
  vector<Node> nodes;
  vector<Z> leaves;
  unsigned start=0, stop=0;
  uint64_t fallback=0, failures=0, tested=0;
  unsigned first_fail=0;
  explicit Scan(const vector<unsigned>& p):primes(p) {}
  int build(size_t a,size_t b) {
    int id=nodes.size();nodes.push_back({a,b,-1,-1,0});
    if(b-a==1) {nodes[id].p=leaves[a];return id;}
    size_t m=(a+b)/2;int l=build(a,m),r=build(m,b);
    nodes[id].l=l;nodes[id].r=r;nodes[id].p=nodes[l].p*nodes[r].p;return id;
  }
  void visit(int id,const Z& rem,const Z& primorial) {
    const Node& t=nodes[id];
    if(t.b-t.a==1) {
      unsigned n=start+(unsigned)t.a;
      Z g=gcd_z(leaves[t.a],rem);
      Z rest=remove_supported(leaves[t.a],g);
      if(rest==1 && n<stop) {
        // Threshold p_stop may wrongly strip a prime > p_n. Recheck exact p_n.
        ++fallback;
        Z tail=product_primes(primes,n,stop), exact;
        assert(mpz_divisible_p(primorial.get_mpz_t(),tail.get_mpz_t()));
        mpz_divexact(exact.get_mpz_t(),primorial.get_mpz_t(),tail.get_mpz_t());
        rest=remove_supported(leaves[t.a],gcd_z(leaves[t.a],exact));
      }
      ++tested;
      if(rest==1) {
        ++failures;if(!first_fail)first_fail=n;
        cerr<<"COUNTEREXAMPLE n="<<n<<" p_n="<<primes[n-1]<<"\n";
        Z value=leaves[t.a];cerr<<"factorization:";
        for(unsigned j=0;j<n;++j) {
          unsigned p=primes[j],e=0;
          while(mpz_divisible_ui_p(value.get_mpz_t(),p)) {mpz_divexact_ui(value.get_mpz_t(),value.get_mpz_t(),p);++e;}
          if(e)cerr<<" "<<p<<"^"<<e;
        }
        cerr<<" remainder="<<value<<"\n";assert(value==1);
      }
      return;
    }
    for(int child:{t.l,t.r}) {
      if(rem<nodes[child].p) visit(child,rem,primorial);
      else {Z v;mpz_mod(v.get_mpz_t(),rem.get_mpz_t(),nodes[child].p.get_mpz_t());visit(child,v,primorial);}
    }
  }
  void batch(unsigned a,unsigned b,const Z& primorial) {
    start=a;stop=b;nodes.clear();leaves.clear();leaves.reserve(b-a+1);nodes.reserve(2*(b-a+1));
    for(unsigned n=a;n<=b;++n) leaves.push_back(make_number(n,primes[n-1]));
    int root=build(0,leaves.size());
    if(primorial<nodes[root].p)visit(root,primorial,primorial);
    else {Z rem;mpz_mod(rem.get_mpz_t(),primorial.get_mpz_t(),nodes[root].p.get_mpz_t());visit(root,rem,primorial);}
  }
};
int main(int argc,char** argv) {
  unsigned N=argc>1?stoul(argv[1]):100000;
  unsigned W=argc>2?stoul(argv[2]):32;
  unsigned A=argc>3?stoul(argv[3]):1;
  if(!N||!W||!A||A>N)throw runtime_error("invalid range");
  auto begin=chrono::steady_clock::now();
  auto ps=first_primes(N);
  Z primorial=product_primes(ps,0,A-1);
  Scan s(ps);unsigned last=A-1;unsigned next=((A-1)/10000+1)*10000;
  for(unsigned a=A;a<=N;) {
    unsigned b=min(N,a+W-1);primorial*=product_primes(ps,last,b);last=b;
    s.batch(a,b,primorial);
    if(b>=next||b==N||s.failures) {
      double sec=chrono::duration<double>(chrono::steady_clock::now()-begin).count();
      cout<<"through="<<b<<" tested="<<s.tested<<" p="<<ps[b-1]<<" exact_fallback="<<s.fallback<<" failures="<<s.failures<<" seconds="<<sec<<endl;
      while(next<=b)next+=10000;
    }
    if(s.failures||b==N)break;
    a=b+1;
  }
  return s.failures?1:0;
}
