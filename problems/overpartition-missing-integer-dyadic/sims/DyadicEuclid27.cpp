// Exact Euclidean/continued-fraction count of S_n and E_L(n).
// See dyadic-euclid-agent27.md for proof. All arithmetic integer.
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using U=uint64_t;
struct Count{U S=0,E=0,runs=0;};
U isqrt(U N){U l=0,r=1ULL<<32;while(r-l>1){U m=l+(r-l)/2;if(m<=N/m)l=m;else r=m;}return l;}
Count path(U a,U b){ // gcd(a,b)=1, both odd initially
  Count c; c.S=1; // terminal (1,1); all other vertices via outgoing edge
  while(a!=b){
    if(a>b){U t=a;a=b;b=t;} // count unoriented runs, exchange letters
    U r=(b-1)/a; assert(r>0);
    if(a%2)c.S+=(r+b%2)/2;else ++c.E;
    b-=r*a; ++c.runs;
  }
  assert(a==1);return c;
}
Count even(unsigned n){U X=1ULL<<(n/2),M=2*X;Count c;
  for(U a=1;a<X;a+=2){auto z=path(a,M-a);c.S+=z.S;c.E+=z.E;c.runs+=z.runs;}
  return c;
}
Count odd(unsigned n){U N=1ULL<<n,x=isqrt(N),P=x,Q=N-x*x;Count c;U weighted=0;
  while(true){
    U a=(x+P)/Q;
    if(Q%2)weighted+=a;else ++c.E;
    ++c.runs;
    if(Q==1 && P==x)break;
    P=a*Q-P;U v=N-P*P;assert(v>0&&v%Q==0);Q=v/Q;
  }
  assert(weighted%2==0); c.S=weighted/2;
  return c;
}
int main(int argc,char **argv){
 unsigned maxn=argc>1?std::atoi(argv[1]):40;assert(maxn>=1&&maxn<=62);
 unsigned minn=argc>2?std::atoi(argv[2]):1;assert(minn>=1&&minn<=maxn);
 std::vector<Count> a(maxn+1);
 for(unsigned n=minn;n<=maxn;n++){
  a[n]=n%2?odd(n):even(n);
  if(n>=minn+2){U boundary=n%2?0:(1ULL<<(n/2-1));assert(a[n].S==2*a[n-2].S+2*a[n-2].E+boundary);}
  if(n>=2)assert(a[n].S%4==2);
  std::cout<<n<<" "<<a[n].S<<" "<<a[n].E<<" "<<a[n].runs<<" "<<a[n].S%8<<"\n"<<std::flush;
 }
 std::cout<<"violating window starts:";
 for(unsigned n=minn;n+16<=maxn;n++)if(n>=4){U s=0;for(unsigned i=1;i<=8;i++)s+=a[n+2*i].S;if(s%8)std::cout<<" "<<n;}
 std::cout<<"\n";
}
