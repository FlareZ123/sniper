// Exhaustive affine-orbit classification of small restricted-sumset equality.
// For every extension A (size k) to B (size m), hΣ(B) contains
// jΣ(A)+(h-j)Σ(B\A). Dias da Silva--Hamidoune and Cauchy--Davenport
// imply the necessary inequalities used below. No heuristic pruning.
#include <algorithm>
#include <array>
#include <bitset>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <unordered_set>
#include <vector>
using namespace std;
using Mask=bitset<256>;
using Key=uint64_t;
struct Scan {
  int p,m,h,K; Mask modulus; vector<int> inv;
  Scan(int P,int M,int H):p(P),m(M),h(H),K(H*(M-H)+1),inv(P) {
    if(p<=K||p>255||m>8||h<2||h>m-2) throw runtime_error("domain");
    for(int q=2;q*q<=p;q++)if(p%q==0)throw runtime_error("not prime");
    for(int x=0;x<p;x++)modulus.set(x);
    for(int x=1;x<p;x++){for(int y=1;y<p;y++)if(x*y%p==1){inv[x]=y;break;}if(!inv[x])throw runtime_error("inverse");}
  }
  static Key pack(const vector<int>& a) { Key k=0; for(int x:a)k=(k<<8)|x; return k; }
  static vector<int> unpack(Key a,int n) {
    vector<int> v(n); for(int i=n-1;i>=0;i--){v[i]=a&255;a>>=8;} return v;
  }
  Key canonical(const vector<int>& a) const {
    // All affine maps taking some ordered pair to (0,1).
    // Every orbit has such a representative, and this set of normalized
    // images is invariant under every invertible affine map.
    Key best=UINT64_MAX; int n=int(a.size()); array<int,8> b{};
    for(int x:a)for(int y:a)if(x!=y){
      int d=inv[(y-x+p)%p];
      for(int i=0;i<n;i++)b[i]=(a[i]-x+p)*d%p;
      sort(b.begin(),b.begin()+n);
      Key k=0;for(int i=0;i<n;i++)k=(k<<8)|b[i];
      best=min(best,k);
    }
    return best;
  }
  Mask rotate(const Mask& s,int x) const {
    return ((s<<x)|(s>>(p-x)))&modulus;
  }
  vector<Mask> sums(const vector<int>& a) const {
    vector<Mask> S(h+1);S[0].set(0);
    int k=0;for(int x:a){++k;for(int j=min(h,k);j>=1;j--)S[j]|=rotate(S[j-1],x);}
    return S;
  }
  bool necessary(const vector<Mask>& S,int x,int k) const {
    // Parent has k-1 elements; child has k. Outside completion has r=m-k.
    // As p>K, the min(p,...) bound can never hide a violation.
    int r=m-k;
    for(int j=max(1,h-r);j<=min(h,k);j++){
      int t=h-j;
      Mask B=S[j]|rotate(S[j-1],x);
      if(int(B.count())+t*(r-t)>K)return false;
    }
    // j=0 gives 1+h(r-h)<=K automatically if h<=r<=m.
    return true;
  }
  void run() {
    unordered_set<Key> layer{pack({0,1})};
    for(int k=3;k<=m;k++){
      unordered_set<Key> next; uint64_t edges=0,passed=0;
      for(Key code:layer){
        vector<int>a=unpack(code,k-1); auto S=sums(a);
        Mask used;for(int x:a)used.set(x);
        for(int x=0;x<p;x++)if(!used.test(x)){
          ++edges;if(!necessary(S,x,k))continue;++passed;
          a.push_back(x);next.insert(canonical(a));a.pop_back();
        }
      }
      layer.swap(next);
      cout<<"LAYER p="<<p<<" m="<<m<<" h="<<h<<" k="<<k<<" edges="<<edges<<" passed="<<passed<<" orbits="<<layer.size()<<endl;
    }
    vector<int> ap(m);iota(ap.begin(),ap.end(),0);
    Key apKey=canonical(ap);size_t equality=0,nonAP=0;
    vector<Key> final(layer.begin(),layer.end());sort(final.begin(),final.end());
    for(Key code:final){
      auto a=unpack(code,m);auto S=sums(a);
      // Independent exact literal subset enumeration, not DP, on every final orbit.
      Mask literal;for(unsigned b=0;b<(1u<<m);b++)if(__builtin_popcount(b)==h){
        int sum=0;for(int i=0;i<m;i++)if(b>>i&1)sum+=a[i];literal.set(sum%p);
      }
      if(literal!=S[h]||int(literal.count())>K)throw runtime_error("literal mismatch");
      if(int(literal.count())<K)throw runtime_error("direct bound contradicted");
      ++equality;
      if(code!=apKey){
        // Independent AP check over all starting points and differences.
        Mask A;for(int x:a)A.set(x);
        for(int x=0;x<p;x++)for(int d=1;d<p;d++){
          Mask B;for(int i=0;i<m;i++)B.set((x+i*d)%p);
          if(A==B)throw runtime_error("AP canonical mismatch");
        }
        ++nonAP;cout<<"EXCEPTION p="<<p<<" m="<<m<<" h="<<h<<" A=";for(int x:a)cout<<x<<",";cout<<" missing=";
        for(int x=0;x<p;x++)if(!literal.test(x))cout<<x<<",";cout<<endl;
      }
    }
    if(!layer.count(apKey))throw runtime_error("AP omitted");
    cout<<"TOTAL p="<<p<<" m="<<m<<" h="<<h<<" equality_orbits="<<equality<<" nonAP="<<nonAP<<" COMPLETE=1"<<endl;
  }
};
int main(int argc,char**argv){
  if(argc!=5)return 2;
  int m=stoi(argv[1]),h=stoi(argv[2]),lo=stoi(argv[3]),hi=stoi(argv[4]);
  for(int p=lo;p<=hi;p++){bool prime=p>=2;for(int q=2;q*q<=p;q++)if(p%q==0)prime=false;
    if(prime&&p>h*(m-h)+1)Scan(p,m,h).run();}
}
