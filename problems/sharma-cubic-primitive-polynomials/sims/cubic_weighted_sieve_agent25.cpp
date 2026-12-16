// Exact refined character sieve. No finite-field witness search here.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using U=uint64_t; using V=__uint128_t;
constexpr U S=1ull<<20;
vector<int> primes, spf;
vector<U> progression, prod{1};
void build(int n){
  spf.resize(n+1);
  for(int p=2;p<=n;p++) if(!spf[p]){
    primes.push_back(p); spf[p]=p;
    if(p<=n/p) for(int j=p*p;j<=n;j+=p) if(!spf[j]) spf[j]=p;
    if(p%6==1 && prod.back()<=1ull<<51){progression.push_back(p);prod.push_back(prod.back()*p);}
  }
  assert(prod.back()>1ull<<51);
}
vector<U> ordinary(int n){vector<U>a;while(n>1){int p=spf[n];assert(p>=2);a.push_back(p);while(n%p==0)n/=p;}return a;}
vector<U> upper(U n){int j=upper_bound(prod.begin(),prod.end(),n)-prod.begin()-1;return vector<U>(progression.begin(),progression.begin()+j);}
vector<U> actual(U n){vector<U>a;for(U p:primes){if(p*p>n)break;if(p%6!=1)continue;if(n%p==0){a.push_back(p);do{n/=p;}while(n%p==0);}}if(n>1){assert(n%6==1);a.push_back(n);}return a;}
vector<U> prefix(const vector<U>&a){vector<U>r{0};for(U p:a)r.push_back(r.back()+(S+p-1)/p);return r;}
bool pass(U q,const vector<U>&a,const vector<U>&b,bool refined){
  int m=a.size(),n=b.size();assert(m+n<=20);auto H=prefix(a),J=prefix(b);
  U N=q%2==0?q:q%3==1?q-1:q+1;
  U C=q%2==0?2:6, c=q%3==1?2:0;
  for(int k=0;k<=m;k++)for(int j=0;j<=n;j++){
    U tail=H[m]-H[k]+J[n]-J[j];if(tail>=S)continue;
    U D=S-tail, Wb=1ull<<k,Wq=1ull<<j,W=Wb*Wq;
    int rb=m-k,rq=n-j,r=rb+rq;
    // Baseline always tested: same conservative r=0 variant as author.
    U F=C*(W*(2*D+max(r-1,0)*S)-D);
    if(V(N)*N*D*D>V(q)*F*F)return true;
    if(!refined || q%2==0)continue;
    U E=6*(Wb-1)*Wq+4*(Wq-1), G0=c*(Wq-1), G;
    if(r>=2){
      F=7*D*(E+6*W)+S*(42ull*(r-1)*W-12ull*rq*Wq);
      G=7*D*G0+6*S*c*rq*Wq;D*=7;
    }else if(r==1){
      F=D*(E+6*W-(rq?2*Wq:0));G=D*(G0+(rq?c*Wq:0));
    }else{F=D*E;G=D*G0;}
    assert(F<(1ull<<50));assert(G<(1ull<<48));
    if(N*D>G && V(N*D-G)*(N*D-G)>V(q)*F*F)return true;
  }
  return false;
}
int main(int argc,char**argv){const int limit=(1<<25)-1;build(limit);int count=0,baseupper=0,baseactual=0,improvedupper=0,improvedactual=0;vector<pair<U,U>> basefails,newfails;
  for(U p:primes){if(p==3)continue;for(U q=p;q<=(U)limit;q*=p){
    if(p==2?q%3!=1:q%4!=1)continue;
    count++;auto a=ordinary(q-1);U Q=q*q+q+1;if(Q%3==0)Q/=3;auto b=upper(Q);
    if(pass(q,a,b,false)){baseupper++;continue;}
    bool impupper=pass(q,a,b,true);auto t=actual(Q);
    if(pass(q,a,t,false)){baseactual++;continue;}
    basefails.push_back({q,p});
    if(impupper){improvedupper++;continue;}
    if(pass(q,a,t,true)){improvedactual++;continue;}
    newfails.push_back({q,p});
  }}
  sort(newfails.begin(),newfails.end());sort(basefails.begin(),basefails.end());
  cerr<<"admissible="<<count<<" baseline upper="<<baseupper<<" baseline exact="<<baseactual<<" baseline residual="<<basefails.size()<<" max="<<basefails.back().first<<"\n";
  cerr<<"extra upper="<<improvedupper<<" extra exact="<<improvedactual<<" refined residual="<<newfails.size()<<" max="<<newfails.back().first<<"\n";
  for(auto [q,p]:(argc>1?basefails:newfails))cout<<q<<" "<<p<<"\n";
}
