// Exact finite verification for four binary U_{1,2} summands.
// Build: g++ -O3 -std=c++17 FourHeightTwo25.cpp -o four25
// Run: ./four25 lower 8 (or 9,10,11); ./four25 upper 12 (or 13,14,15).
// Optional inclusive-exclusive indices after lower m split the canonical pair loop.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <unordered_set>
#include <utility>
#include <vector>
using namespace std;
using Mask = uint64_t;

struct Field {
  int m, Q, modulus;
  vector<int> lg, ex, reps, cls;
  explicit Field(int m_, int modulus_): m(m_), Q(1<<m_), modulus(modulus_), lg(Q,-1), ex(2*(Q-1)), cls(Q,-1) {
    // Check that all nonzero polynomial residues are distinct powers of X.
    // This proves the quotient ring is a field, rather than assuming it.
    int a=1;
    for(int i=0;i<Q-1;i++) {
      assert(a>0 && a<Q && lg[a]==-1);
      lg[a]=i; ex[i]=ex[i+Q-1]=a;
      a <<= 1; if(a&Q) a^=modulus;
    }
    assert(a==1);
    // Orbit of r under r -> 1/(1+r) and r -> 1/r (the six basis changes).
    for(int r=2;r<Q;r++) if(cls[r]<0) {
      int c=reps.size(), s=r; reps.push_back(r);
      for(int j=0;j<3;j++) {
        assert(cls[s]<0 || cls[s]==c); cls[s]=c;
        int v=inv(s); assert(cls[v]<0 || cls[v]==c); cls[v]=c;
        s=inv(s^1);
      }
      assert(s==r);
    }
    for(int r=2;r<Q;r++) assert(cls[r]>=0);
  }
  int mul(int a,int b) const {return a&&b ? ex[lg[a]+lg[b]] : 0;}
  int inv(int a) const {assert(a); return ex[Q-1-lg[a]];}
  int frobClass(int c) const {return cls[mul(reps[c],reps[c])];}
};

// A descending echelon basis for a binary subspace. Addition is XOR.
using Basis = vector<int>;
bool add(Basis& B,int x) {
  for(int y:B) x=min(x,x^y);
  if(!x) return false;
  B.push_back(x); sort(B.rbegin(),B.rend()); return true;
}
vector<int> span(const Basis& B) {
  vector<int> W={0};
  for(int x:B) {int s=W.size();for(int i=0;i<s;i++) W.push_back(W[i]^x);}
  return W;
}
array<int,4> canonical(Basis B) {
  assert(B.size()==4);
  for(int i=3;i>=0;i--) for(int j=0;j<i;j++) B[j]=min(B[j],B[j]^B[i]);
  return {B[0],B[1],B[2],B[3]};
}
struct FourHash {
  size_t operator()(const array<int,4>& a) const {
    uint64_t x=0; for(int v:a) x=(x<<16)|v; return hash<uint64_t>{}(x);
  }
};
uint64_t choose2(uint64_t n) {return n*(n-1)/2;}

// Enumerate every four-space containing <1,a> and a scalar multiple of <1,b>.
// A duplicate is harmless. Return early if the callback returns true.
// The two planes are assumed to be in different scalar classes.
template<class Callback> bool allSpaces(const Field& F,int a,int b,Callback&& cb) {
  Basis P; assert(add(P,1)); assert(add(P,a));
  for(int t=1;t<F.Q;t++) {
    Basis B=P; add(B,t); add(B,F.mul(t,b));
    if(B.size()==4) {if(cb(B)) return true;}
    else {
      assert(B.size()==3);
      for(int x=1;x<F.Q;x++) {Basis C=B;if(add(C,x) && cb(C)) return true;}
    }
  }
  return false;
}

// Mark exactly the pairs of other plane classes covered by four-spaces.
// Only positive coverage is used for the nonexistence certificates.
struct PairCover {
  const Field& F; int a,b; uint64_t remaining, spaces=0;
  vector<Mask> covered;
  unordered_set<array<int,4>,FourHash> seen;
  PairCover(const Field& f,int a_,int b_): F(f),a(a_),b(b_),remaining(choose2(f.reps.size()-2)),covered((choose2(f.reps.size())+63)/64,0) {}
  bool visit(const Basis& B) {
    if(!seen.insert(canonical(B)).second) return false;
    auto W=span(B); int cs[105],n=0;
    for(int i=1;i<16;i++) for(int j=i+1;j<16;j++) {
      int r=F.mul(W[i],F.inv(W[j])); int c=F.cls[r];
      assert(c>=0); if(c!=a&&c!=b) cs[n++]=c;
    }
    sort(cs,cs+n);n=unique(cs,cs+n)-cs;
    for(int j=1;j<n;j++) for(int i=0;i<j;i++) {
      uint64_t p=choose2(cs[j])+cs[i], bit=Mask(1)<<(p&63);
      if(!(covered[p>>6]&bit)) {covered[p>>6]|=bit;--remaining;}
    }
    ++spaces;
    return remaining==0;
  }
};
vector<pair<int,int>> orbitPairs(const Field& F) {
  vector<pair<int,int>> out;
  int n=F.reps.size();
  for(int j=1;j<n;j++) for(int i=0;i<j;i++) {
    int a=i,b=j; bool canon=true;
    for(int d=1;d<F.m;d++) {
      a=F.frobClass(a);b=F.frobClass(b);
      if(make_pair(min(a,b),max(a,b))<make_pair(i,j)) {canon=false;break;}
    }
    if(canon) out.emplace_back(i,j);
  }
  return out;
}
int lower(const Field& F,int start,int end) {
  auto pairs=orbitPairs(F); end=min(end,(int)pairs.size());
  assert(0<=start && start<=end);
  cerr<<"m="<<F.m<<" plane classes="<<F.reps.size()<<" pair orbits="<<pairs.size()<<" range=["<<start<<","<<end<<")\n";
  uint64_t total=0;
  for(int p=start;p<end;p++) {
    auto [a,b]=pairs[p]; PairCover c(F,a,b);
    allSpaces(F,F.reps[a],F.reps[b],[&](const Basis& B){return c.visit(B);});
    if(c.remaining) {
      cerr<<"FAIL pair "<<F.reps[a]<<","<<F.reps[b]<<" has "<<c.remaining<<" uncovered pairs\n";return 1;
    }
    total+=c.spaces;
    if((p+1)%500==0) cerr<<"through "<<p+1<<" pairs\n";
  }
  cout<<"PASS lower m="<<F.m<<" pairs=["<<start<<","<<end<<") visited="<<total<<"\n";return 0;
}

// Independent, simpler positive checker: for each enumerated W directly test
// whether there is w != 0 with w*r in W. No masks or class coverage used.
bool fits(const Field& F,const vector<int>& W,int r) {
  for(int w:W) if(w && find(W.begin(),W.end(),F.mul(w,r))!=W.end()) return true;
  return false;
}
int upper(const Field& F,array<int,4> r) {
  for(int i=0;i<4;i++) for(int j=0;j<i;j++) assert(F.cls[r[i]]!=F.cls[r[j]]);
  uint64_t visited=0;
  bool bad=allSpaces(F,r[0],r[1],[&](const Basis& B){++visited;auto W=span(B);return fits(F,W,r[2])&&fits(F,W,r[3]);});
  if(bad) {cerr<<"FAIL upper m="<<F.m<<"\n";return 1;}
  cout<<"PASS upper m="<<F.m<<" ratios="<<r[0]<<","<<r[1]<<","<<r[2]<<","<<r[3]<<" visits="<<visited<<"\n";return 0;
}
int main(int argc,char** argv) {
  if(argc<3) return 2;
  int m=atoi(argv[2]);
  const int polynomials[]={0x11d,0x211,0x409,0x805,0x1053,0x201b,0x402b,0x8003};
  if(m<8||m>15) return 2;
  Field F(m,polynomials[m-8]);
  if(string(argv[1])=="lower"&&m<=11) return lower(F,argc>3?atoi(argv[3]):0,argc>4?atoi(argv[4]):1000000000);
  if(string(argv[1])=="upper"&&m>=12) {
    const array<int,4> witnesses[]={{2,4,40,146},{2,4,106,124},{2,4,16,106},{2,4,16,106}};
    return upper(F,witnesses[m-12]);
  }
  return 2;
}
