// Exact finite interlacing verifier. Every sign uses GMP integers.
#include <gmpxx.h>
#include <algorithm>
#include <cassert>
#include <chrono>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
using Z=mpz_class;
constexpr unsigned BITS=192;
const Z S=Z(1)<<BITS;
struct Poly {int n,k; vector<Z> a;}; // transformed coefficients, ascending
struct Br {Z lo,hi;};
int sign(const Z& z){return mpz_sgn(z.get_mpz_t());}
void need(bool x,const string& msg){if(!x)throw runtime_error(msg);}
// (z+1)^d f((z-1)/(z+1)) by homogeneous Horner.
vector<Z> transform(const vector<Z>& a){
  int d=(int)a.size()-1; vector<Z> p{a.back()},binom{1};
  for(int i=d-1;i>=0;--i){
    vector<Z> b(binom.size()+1),r(p.size()+1);
    for(size_t j=0;j<binom.size();++j){b[j]+=binom[j];b[j+1]+=binom[j];}
    for(size_t j=0;j<p.size();++j){r[j]-=p[j];r[j+1]+=p[j];}
    for(size_t j=0;j<r.size();++j)r[j]+=a[i]*b[j];
    binom=move(b);p=move(r);
  }
  return p;
}
unsigned long long evals=0;
int at(const Poly& p,const Z& z){
  ++evals;
  if(z==0)return sign(p.a[0]);
  unsigned shift=min<unsigned>(BITS,mpz_scan1(z.get_mpz_t(),0));
  Z x=z>>shift,v=p.a.back(),term;
  unsigned den=BITS-shift;
  for(int i=(int)p.a.size()-2,j=1;i>=0;--i,++j){
    v*=x;
    mpz_mul_2exp(term.get_mpz_t(),p.a[i].get_mpz_t(),den*j);
    v+=term;
  }
  return sign(v);
}
// A relatively low-denominator dyadic point strictly between a and b.
Z between(const Z& a,const Z& b){
  Z w=b-a;need(w>1,"dyadic grid exhausted");
  unsigned bits=mpz_sizeinbase(w.get_mpz_t(),2);
  unsigned s=bits>2?bits-2:0;
  Z step=Z(1)<<s,mid=(a+b)/2;
  Z c=(mid>>s)<<s;
  if(c<=a)c+=step;
  if(c>=b)c=mid;
  need(a<c&&c<b,"bad midpoint");return c;
}
Br isolate(const Poly& p,Z a,Z b){
  int sl=at(p,a),sr=at(p,b);need(sl*sr==-1,"no sign-changing bracket at n="+to_string(p.n));
  while(true){
    Z w=b-a,da=a+S,db=S-b,edge=min(da,db);
    if(edge>0 && w*(1024*p.n)<=edge)return{a,b};
    Z c=between(a,b);int sc=at(p,c);
    if(sc==0){
      // Isolated exact zero at a dyadic point: shrink symmetrically.
      Z step=min(Z(c-a),Z(b-c))/2;
      if(step==0)step=1;
      while(step>1 && step*(4096*p.n)>min(Z(c+S),Z(S-c)))step/=2;
      Z l=c-step,r=c+step;
      need(a<=l&&r<=b&&at(p,l)*at(p,r)==-1,"exact root isolation failure");
      return{l,r};
    }
    if(sc==sl)a=c;else {need(sc==sr,"unexpected sign");b=c;}
  }
}
vector<Br> base_brackets(const Poly& p){
  vector<Br> r;Z a=-S;int sl=at(p,a);
  for(int j=1;j<=256;++j){Z b=-S+(S*j)/128;int sr=at(p,b);if(!sr)continue;
    if(sl*sr==-1)r.push_back(isolate(p,a,b));a=b;sl=sr;
  }
  need(r.size()+1==p.a.size(),"base isolation incomplete");return r;
}
vector<Br> next_brackets(const Poly& p,const vector<Br>& old){
  vector<Br> r;Z a=-S;
  for(auto &b:old){r.push_back(isolate(p,a,b.lo));a=b.hi;}
  r.push_back(isolate(p,a,S));
  need(r.size()+1==p.a.size(),"degree mismatch");return r;
}
// At separator i (0..2d-1), f has sign (-1)^(d-floor((i+1)/2)),
// g has sign (-1)^(d-floor(i/2)); here separator 0 follows g's first root.
// Derive by counting how many roots should lie to the right of that point.
bool good_separator(const vector<Poly>& f,const vector<Poly>& g,int i,const Z& z){
  int d=(int)f[0].a.size()-1;
  int sf=((d-(i+1)/2)&1)?-1:1, sg=((d-i/2)&1)?-1:1;
  for(auto &p:f)if(at(p,z)!=sf)return false;
  for(auto &p:g)if(at(p,z)!=sg)return false;
  return true;
}
int main(int argc,char**argv){try{
  int N,start=6,end=-1;if(!(cin>>N))return 2;if(argc>1)start=stoi(argv[1]);if(argc>2)end=stoi(argv[2]);if(end<0)end=N-1;
  vector<vector<Poly>> rows(N+1);for(int n=6;n<=N;++n){int nn,nr;cin>>nn>>nr;need(nn==n,"bad input rank");
    need(nr==n/2-1,"missing distinct cutoff representatives");
    for(int j=0;j<nr;++j){int k,d;cin>>k>>d;need(k==j+3&&d==n-3,"bad input cutoff/degree");
      vector<Z> a(d+1);for(auto &x:a){cin>>x;need(x>=0,"negative coefficient");}
      need(a.front()>0&&a.back()>0,"endpoint coefficient zero");
      rows[n].push_back({n,k,transform(a)});
    }
  }
  auto begin=chrono::steady_clock::now();
  vector<vector<Br>> roots(N+1);roots[6]=base_brackets(rows[6].back());
  for(int n=7;n<=N;++n)roots[n]=next_brackets(rows[n].back(),roots[n-1]);
  cerr<<"reference roots isolated through "<<N<<"; evaluations="<<evals<<"\n";
  unsigned long long crosspairs=0,fixedpairs=0;int tested=0;
  for(int n=max(6,start);n<=min(N-1,end);++n){
    auto &a=roots[n];auto &b=roots[n+1];int d=a.size();need((int)b.size()==d+1,"bad root count");
    bool ok=true;Z prev=-S;
    for(auto &p:rows[n])need(at(p,-S)==((d&1)?-1:1)&&at(p,S)==1,"boundary f signs");
    for(auto &p:rows[n+1])need(at(p,-S)==((d&1)?1:-1)&&at(p,S)==1,"boundary g signs");
    for(int i=0;i<2*d;++i){
      Z lo=(i%2==0?b[i/2].hi:a[i/2].hi),hi=(i%2==0?a[i/2].lo:b[i/2+1].lo);
      need(lo<hi,"reference bracket overlap");Z z=between(lo,hi);
      if(!good_separator(rows[n],rows[n+1],i,z)){
        bool found=false;for(int j=1;j<64&&!found;++j){Z zz=lo+((hi-lo)*j)/64;if(zz>lo&&zz<hi&&good_separator(rows[n],rows[n+1],i,zz)){found=true;z=zz;}}
        if(!found){cerr<<"common separator FAIL n="<<n<<" i="<<i<<"\n";ok=false;break;}
      }
      need(prev<z&&z<S,"separator order failure");prev=z;
    }
    need(ok,"common separator verification failed");
    crosspairs+=(unsigned long long)(n-2)*(n-1);fixedpairs+=n-2;++tested;
    if(n%5==0||n==end)cerr<<"PASS n="<<n<<" total sign evaluations="<<evals<<" elapsed="<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<"s\n";
  }
  cout<<"PASS exact common strict interlacing; sizes "<<max(6,start)<<".."<<min(N-1,end)<<"; rank transitions="<<tested<<"; all-cutoff pairs="<<crosspairs<<"; fixed-cutoff pairs="<<fixedpairs<<"; sign evaluations="<<evals<<"\n";
}catch(exception &e){cerr<<"FAIL: "<<e.what()<<"\n";return 1;}}
