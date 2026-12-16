#include <cassert>
#include <cstdint>
#include <iostream>
#include <cstdlib>
#include <vector>
using namespace std;
using U64=uint64_t;
struct Check {
 int k,t,a,b,n,i,p,q; U64 nodes=0; vector<U64> allowed;
 Check(int K,int T,int A):k(K),t(T),a(A),b(t+1-a),n(2*k+t),i(a+t+1),p(k-b),q(k-a),allowed(n+1,0) {
  assert(k>=3*t+2 && a>0 && b>0 && i<=k-b-t && n<64);
  for(int l=1;l<=n;l++) for(int r=l+1;r<=n;r++) {
   bool deleted=(l<=a && r<=p) || (r>=n-b+1 && l>=n-q+1) || (i<=l && l<=i+t && k+i<=r && r<=k+i+t);
   if(!deleted) allowed[r]|=1ULL<<l;
  }
  int count=0;for(auto x:allowed)count+=__builtin_popcountll(x);
  assert(count==(k-1)*n+a*b);
 }
 // Every rank-paired matching corresponds to a left/right/omitted word;
 // a right endpoint closes the oldest pending left.
 bool contains(int x,int opens,int skipped,U64 pending) {
  ++nodes;
  if(x==n+1) return opens==k && skipped==t && !pending;
  if(skipped<t && contains(x+1,opens,skipped+1,pending))return true;
  if(opens<k && contains(x+1,opens+1,skipped,pending|(1ULL<<x)))return true;
  if(pending) {
   U64 oldest=pending & (0ULL-pending);
   if((allowed[x]&oldest) && contains(x+1,opens,skipped,pending^oldest))return true;
  }
  return false;
 }
};
int main(int argc,char**argv){
 int maxt=argc>1?atoi(argv[1]):3;
 for(int t=1;t<=maxt;t++) for(int a=1;a<=t;a++){
  Check c(3*t+2,t,a);bool has=c.contains(1,0,0,0);
  cout<<"k="<<c.k<<" t="<<t<<" a="<<a<<" b="<<c.b<<" nodes="<<c.nodes<<" contains="<<has<<endl;
  if(has)return 1;
 }
}
