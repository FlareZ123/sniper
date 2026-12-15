// Exact independent reconstruction and a NEW saturated-pattern search.
// For normalized A1={0,1}, A3 size 3, A2 size 4, A4 size p-2,
// a target s is missing precisely when the complement E of A4 contains
// every permitted required d=s-x-z-b.  A z is permissible iff its mask
// of such d's is a subset of E. This eliminates the need to enumerate A3.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using U = uint64_t;
U bit(int x) { return U(1)<<x; }
int pc(U x) { return __builtin_popcountll(x); }
int mod(int x,int p) { x%=p;return x<0?x+p:x; }
U literal(int p, const vector<int>& A,const vector<int>& B,const vector<int>& C,const vector<int>& D) {
  U out=0;
  for(int a:A)for(int b:B)for(int c:C)for(int d:D)
    if(a!=b&&b!=c&&c!=d&&d!=a)out|=bit(mod(a+b+c+d,p));
  return out;
}
void printvec(const vector<int>& v) { for(int a:v)cout<<a<<","; }
int main() {
  assert(literal(7,{0,1},{0,1,3,4},{3,4,6},{0,1,3,4,6}) == (U(127)^bit(2)));
  cout<<"Original witness: exact six residues, missing 2\n";
  // Complete for this size pattern up to affine normalization; no
  // assertion about other cardinality patterns or primes outside list.
  for(int p: {7,11,13,17,19,23,29,31}) {
    uint64_t trials=0, feasible=0;
    bool printed=false;
    for(int a=0;a<p;a++)for(int b=a+1;b<p;b++)for(int c=b+1;c<p;c++)for(int d=c+1;d<p;d++) {
      vector<int>B={a,b,c,d};
      for(int s=0;s<p;s++) {
        ++trials;
        // A z whose mask has >2 bits cannot belong to A3.
        vector<pair<int,U>> cand;
        for(int z=0;z<p;z++){
          U mask=0;
          for(int x:{0,1})for(int y:B)if(y!=x&&y!=z){
            int t=mod(s-x-z-y,p);
            if(t!=x&&t!=z)mask|=bit(t);
          }
          if(pc(mask)<=2)cand.emplace_back(z,mask);
        }
        if(cand.size()<3)continue;
        // Any three compatible masks have union size <=2; extend this
        // union arbitrarily to an exactly two-element E.
        for(int i=0;i<(int)cand.size();i++)for(int j=i+1;j<(int)cand.size();j++)for(int k=j+1;k<(int)cand.size();k++){
          U E=cand[i].second|cand[j].second|cand[k].second;
          if(pc(E)>2)continue;
          ++feasible;
          for(int t=0;pc(E)<2;t++)E|=bit(t);
          vector<int>C={cand[i].first,cand[j].first,cand[k].first},D;
          for(int t=0;t<p;t++)if(!(E&bit(t)))D.push_back(t);
          U out=literal(p,{0,1},B,C,D);
          assert(!(out&bit(s))); assert(2+B.size()+C.size()+D.size()==size_t(p+7));
          if(!printed){cout<<"p="<<p<<" witness s="<<s<<" B=";printvec(B);cout<<" C=";printvec(C);cout<<" D=";printvec(D);cout<<" |image|="<<pc(out)<<"\n";printed=true;}
        }
      }
    }
    cout<<"p="<<p<<" B-target trials="<<trials<<" compatible triples="<<feasible<<"\n";
  }
}
