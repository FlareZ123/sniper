#include <gmpxx.h>
#include <iostream>
#include <vector>
#include <set>
#include <tuple>
#include <cassert>
using namespace std;
using U=unsigned long;
mpz_class bin(U n,U k){mpz_class v;mpz_bin_uiui(v.get_mpz_t(),n,k);return v;}
mpz_class H(U k,U r){return k*bin(k-1,r);}
int cmp(U k,U r,U l,U s,U x){mpz_class v=bin(x+s,l),w=bin(x+r,k);return mpz_cmp(v.get_mpz_t(),w.get_mpz_t());}
int main(){U k,a,l,c;size_t mod=0,mag=0,signedpairs=0,right=0,other=0,hits=0,zero=0;
 set<tuple<U,U,U,U>> seen;
 while(cin>>k>>a>>l>>c){++mod;assert(k<l&&a<k&&c<l);if(H(k,a)!=H(l,c))continue;++mag;
 for(U r:set<U>{a,k-1-a})for(U s:set<U>{c,l-1-c}){
  U b=k-1-r,d=l-1-s;
  if(b%2!=d%2)continue;
  assert(seen.insert({k,r,l,s}).second);++signedpairs;
  if(b&&d)++zero;
  if(s>=r){assert(s>r&&d<b);++other;continue;}
  ++right;assert(d>b&&d-b>r-s&&(d-b)%2==0);
  U h=r-s,lo=d+1,hi=d+l+h*(r+d);
  assert(cmp(k,r,l,s,lo)<0);assert(cmp(k,r,l,s,hi)>0);
  while(hi-lo>1){U m=lo+(hi-lo)/2;if(cmp(k,r,l,s,m)<0)lo=m;else hi=m;}
  if(cmp(k,r,l,s,hi)==0){++hits;cout<<"positive "<<k<<' '<<r<<' '<<l<<' '<<s<<' '<<hi<<" neighbor="<<(l==k+1&&r==s+1)<<'\n';}
  else cout<<"bracket "<<k<<' '<<r<<' '<<l<<' '<<s<<' '<<lo<<' '<<hi<<'\n';
 }
 }
 cerr<<"modular="<<mod<<" magnitude="<<mag<<" signed="<<signedpairs<<" increasing="<<right<<" dominated="<<other<<" positive="<<hits<<" zero="<<zero<<'\n';
}
