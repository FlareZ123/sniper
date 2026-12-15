// Exact bounded search for an irreducible homogeneous-pair cubic carrying three classes.
// Reference pair (x,y), target (x+(p/q)L,y+(r/q)L), L=A*x+B*y.
// A cubic difference has a linear quotient; restricting to that line gives
// equality of the squared coordinates by the degree-4 and degree-2 coefficients,
// so every homogeneous competitor admits this alignment, up to signs and exchange.
// Bounds on p,r,q,A,B are explicit. This is a finite search, not a global proof.
#include <array>
#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <unordered_map>
#include <vector>
using I=int64_t; using J=__int128_t;
using Key=std::array<I,6>;
struct Hash { size_t operator()(const Key& k) const { uint64_t h=0x9e3779b97f4a7c15ULL; for(I a:k){uint64_t x=(uint64_t)a+0x9e3779b97f4a7c15ULL; x=(x^(x>>30))*0xbf58476d1ce4e5b9ULL;x=(x^(x>>27))*0x94d049bb133111ebULL;h^=(x^(x>>31))+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);}return h;} };
struct Matrix { I a,b,c,d,q; bool operator==(const Matrix& m) const {return a==m.a&&b==m.b&&c==m.c&&d==m.d&&q==m.q;} };
Matrix canon(I A,I B,I p,I r,I q){
  I a=q+p*A,b=p*B,c=r*A,d=q+r*B;
  if(a<0||(a==0&&b<0)){a=-a;b=-b;} if(c<0||(c==0&&d<0)){c=-c;d=-d;}
  if(std::array<I,2>{a,b}>std::array<I,2>{c,d}){std::swap(a,c);std::swap(b,d);}
  I g=std::gcd(q,std::gcd(std::gcd(a,b),std::gcd(c,d)));return {a/g,b/g,c/g,d/g,q/g};
}
void printmat(Matrix m){std::cout<<m.a<<","<<m.b<<","<<m.c<<","<<m.d<<","<<m.q;}
Key key(I A,I B,I p,I r,I q){
 I p2=p*p,r2=r*r,q2=q*q,q3=q*q2,p3=p*p2,r3=r*r2,V=p2*p2+r2*r2;
 // q^4*(P_target-P_ref)/L, in x^3,x^2y,xy^2,y^3,x,y.
 Key k={
 4*p*q3+6*p2*A*q2+4*p3*A*A*q+V*A*A*A,
 6*p2*B*q2+4*(2*p3*A*B+r3*A*A)*q+3*V*A*A*B,
 6*r2*A*q2+4*(p3*B*B+2*r3*A*B)*q+3*V*A*B*B,
 4*r*q3+6*r2*B*q2+4*r3*B*B*q+V*B*B*B,
 -10*(2*p*q3+(p2+r2)*A*q2),
 -10*(2*r*q3+(p2+r2)*B*q2)};
 I g=0;for(I a:k)g=std::gcd(g,a);if(g==0)return k;for(I &a:k)a/=g;
 for(I a:k)if(a!=0){if(a<0)for(I &b:k)b=-b;break;}
 return k;
}
bool irreducible(const Key& k){
 // The odd cubic C3+C1 is absolutely irreducible iff C1!=0 and C1
 // does not divide C3. Any noncentral line factor would force its
 // central reflection as another factor, leaving a central line.
 if(k[4]==0&&k[5]==0)return false;
 J x=k[5],y=-J(k[4]);
 return J(k[0])*x*x*x+J(k[1])*x*x*y+J(k[2])*x*y*y+J(k[3])*y*y*y!=0;
}
int main(int argc,char**argv){
 I L=argc>1?std::atoll(argv[1]):8, N=argc>2?std::atoll(argv[2]):16, Q=argc>3?std::atoll(argv[3]):16;
 // Conservative coefficient and 128-bit evaluation bounds:
 // |C3_i|<2^35, |C1_i|<2^30, hence the four evaluation terms sum <2^127.
 if(L<1||N<1||Q<1||L>16||N>32||Q>32){std::cerr<<"bounds must be in safe ranges L<=16,N,Q<=32\n";return 2;}
 std::unordered_map<Key,Matrix,Hash> seen; size_t tested=0,irred=0,repeated=0,collisions=0;
 for(I A=0;A<=L;++A) for(I B=-L;B<=L;++B){
  if(A==0&&B<=0)continue; if(std::gcd(A,B)!=1)continue;
  for(I q=1;q<=Q;++q) for(I p=-N;p<=N;++p) for(I r=-N;r<=N;++r){
   // An axial or diagonal shift gives an extra linear factor of P_target-P_ref,
   // so its quotient cannot be an irreducible cubic.
   if(p==0||r==0||std::abs(p)==std::abs(r)||std::gcd(q,std::gcd(p,r))!=1)continue;
   ++tested; Key k=key(A,B,p,r,q); if(!irreducible(k))continue; ++irred;
   Matrix m=canon(A,B,p,r,q); auto [it,added]=seen.emplace(k,m);if(added)continue;
   if(it->second==m){++repeated;continue;}
   ++collisions; if(collisions<=100){std::cout<<"COLLISION ";for(I a:k)std::cout<<a<<",";std::cout<<" ";printmat(it->second);std::cout<<" ";printmat(m);std::cout<<"\n";}
  }
 }
 std::cout<<"bounds="<<L<<","<<N<<","<<Q<<" tested="<<tested<<" irred="<<irred<<" unique="<<seen.size()<<" repeated="<<repeated<<" distinct_class_collisions="<<collisions<<"\n";
 return 0;
}
