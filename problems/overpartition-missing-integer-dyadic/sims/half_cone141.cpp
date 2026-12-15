// Independent exact sieve and literal smaller-cone enumeration.
#include <iostream>
#include <vector>
#include <cstdint>
#include <cassert>
using namespace std;
int chi(unsigned a){assert(a%2);return a%4==1?1:-1;}
int main(){
  unsigned odd_matches=0;
  for(unsigned m=1;m<=22;m++){
    unsigned N=1u<<(m+2),H=N/2,q=N/4;
    vector<unsigned> spf(N+1),primes;
    vector<uint16_t> d(N+1);
    vector<unsigned char> e(N+1);
    d[1]=1;
    for(unsigned i=2;i<=N;i++){
      if(!spf[i]){spf[i]=i;primes.push_back(i);d[i]=2;e[i]=1;}
      for(unsigned p:primes){
        uint64_t j=(uint64_t)i*p;if(j>N)break;spf[j]=p;
        if(p==spf[i]){e[j]=e[i]+1;assert(d[i]%(e[i]+1)==0);
          d[j]=d[i]/(e[i]+1)*(e[j]+1);break;}
        e[j]=1;d[j]=d[i]*2;
      }
    }
    auto divisors=[&](unsigned z){
      vector<unsigned> a{1};
      while(z>1){
        unsigned p=spf[z],pw=1,sz=a.size();
        while(z%p==0){z/=p;pw*=p;for(unsigned i=0;i<sz;i++)a.push_back(a[i]*pw);}
      }
      return a;
    };
    uint64_t S=0,B=0,S2=0,cone=0;
    int64_t J=0;
    for(unsigned t=1;t*t<N;t+=2){
      unsigned D=N-t*t;auto ds=divisors(D);assert(ds.size()==d[D]);
      S+=d[D];
      for(unsigned a:ds)if((uint64_t)a*a<D){J+=chi(t)*chi(a);B+=chi(t)*chi(a)==-1;}
    }
    for(unsigned a=1;a<H;a+=2)S2+=(uint64_t)d[a]*d[N-a];
    for(int v=1;v*v<(int)q;v+=2){
      for(int a:divisors(q-v*v)){
        int b=(q-v*v)/a;
        for(int w:{v,-v})cone+=0<2*w+a&&2*w+a<2*b;
      }
    }
    assert(S%4==2&&J==(int64_t)S/2-2*(int64_t)B);
    assert(cone==B); // exact integer bijection, not just parity
    if(m%2==0)assert(S2%8==2+4*(B%2));
    else if(m>=3&&S2%8==2+4*(B%2))odd_matches++;
    cout<<"m="<<m<<" S="<<S<<" J="<<J<<" B="<<B<<" cone="<<cone<<" S2mod8="<<S2%8<<endl;
  }
  cout<<"11 proved even-index congruences, 22 exact cone bijections PASS; observed odd-index matches (not proved): "<<odd_matches<<"/10"<<endl;
}
