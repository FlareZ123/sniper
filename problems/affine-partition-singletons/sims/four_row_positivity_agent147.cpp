// Independent cyclotomic determinant obstruction for 2/3-hole positivity.
// Every arithmetic determinant is represented exactly by 17 integer
// coefficients in Z[z]/(z^17-1), with z a primitive complex 17th root.
// No reduction to an auxiliary prime field, and no normalization of x moments.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
constexpr int P=17;
int m(int x){x%=P;return x<0?x+P:x;}
int inv(int x){x=m(x);assert(x);for(int y=1;y<P;y++)if(x*y%P==1)return y;abort();}
int power(int x,int n){int a=1;while(n--)a=m(a*x);return a;}
int B(int n,int k){int a=1;for(int j=1;j<=k;j++)a=a*(n+1-j)/j;return a;}
using A4=array<int,4>;using A3=array<int,3>;
struct Perm{array<int,5> p;int sign,rhs;};
vector<Perm> perms;
void init(){
 array<int,5> a{0,1,2,3,4};
 do{int s=1,r=-1;for(int i=0;i<5;i++){if(a[i]==4)r=i;for(int j=i+1;j<5;j++)if(a[i]>a[j])s=-s;}perms.push_back({a,s,r});}while(next_permutation(a.begin(),a.end()));
 assert(perms.size()==120);
}
struct Target{int u;vector<int> roots;};
uint64_t determinants=0;
// A nonzero determinant of the 5x5 augmented Fourier matrix disproves
// consistency over Q(z). Since Phi_17=1+z+...+z^16 and the determinant
// vanishes at z=1, a vanishing cyclotomic determinant has all coefficients 0.
bool nonzero(const A4 &A,const array<const Target*,5> &T){
 ++determinants;int coef[17]={};
 for(const Perm &p:perms){
  int base=0;for(int i=0;i<5;i++)if(i!=p.rhs)base+=T[i]->u*A[p.p[i]];
  for(int x:T[p.rhs]->roots)coef[(base+x)%17]+=p.sign;
 }
 int sum=0;for(int x:coef)sum+=x;assert(sum==0);
 for(int x:coef)if(x)return true;return false;
}
template<class F> void comb(const vector<Target>& v,int k,int i,vector<const Target*>& pick,F &fn){
 if(!k){fn(pick);return;}
 for(int j=i;j<=int(v.size())-k;j++){pick.push_back(&v[j]);comb(v,k-1,j+1,pick,fn);pick.pop_back();}
}
uint64_t tests2=0,tests3=0;
void two(){
 for(int c=1;c<P;c++){
  vector<Target> T;
  for(int u=0;u<P;u++)for(int x=0;x<P;x++)if(m(x*x-u*u-c)==0){T.push_back({u,{x,m(-x)}});break;}
  if(T.size()<5)continue;
  for(int a=0;a<P;a++)if(a!=1&&a!=16)for(int b=a+1;b<P;b++)if(b!=1&&b!=16){
   A4 A{1,16,a,b};vector<const Target*> pick;
   auto f=[&](const vector<const Target*> &L){
    ++tests2;array<const Target*,5> R;copy(L.begin(),L.end(),R.begin());assert(nonzero(A,R));
   };comb(T,5,0,pick,f);
  }
 }
 cout<<"PASS two-hole all nonzero centered variances, tests="<<tests2<<" determinants="<<determinants<<"\n";
}
using Poly=array<int,7>;
Poly multiply(Poly a,Poly b){Poly c{};for(int i=0;i<7;i++)for(int j=0;j+i<7;j++)c[i+j]=m(c[i+j]+a[i]*b[j]);return c;}
Poly scale(Poly a,int s){for(int &x:a)x=m(x*s);return a;}
Poly add(Poly a,Poly b){for(int i=0;i<7;i++)a[i]=m(a[i]+b[i]);return a;}
Poly annihilator(A4 A){
 Poly f{};f[0]=1;for(int a:A){Poly q{};q[0]=m(-a);q[1]=1;f=multiply(f,q);}return f;
}
using Sig=array<int,4>; // (mixed xy^2, x^2y, x^2, x^3)
bool necessary(int a,int d,int e,int f,int c,int g,const Poly &P0){
 // M_j(u) is sum (x+uy)^j. Independently extract the three
 // annihilator moments by coefficient/binomial, instead of using a
 // preprinted formula for the restrictions on the signatures.
 array<Poly,7> M{};M[0][0]=3;M[2][0]=c;M[2][2]=a;
 M[3][0]=g;M[3][1]=m(3*f);M[3][2]=m(3*e);M[3][3]=d;
 M[4]=scale(multiply(M[2],M[2]),inv(2));
 M[5]=scale(multiply(M[2],M[3]),m(5*inv(6)));
 M[6]=add(scale(multiply(multiply(M[2],M[2]),M[2]),inv(4)),scale(multiply(M[3],M[3]),inv(3)));
 for(auto [i,j]:array<pair<int,int>,3>{{{1,0},{1,1},{2,0}}}){
  int v=0;for(int k=0;k<=4;k++)v=m(v+P0[k]*M[i+j+k][j+k]*inv(B(i+j+k,j+k)));
  if(v)return false;
 }
 return true;
}
map<pair<int,int>,A3> rootmap;
set<A3> baseorbits;
void roots(){
 for(int a=0;a<P;a++)for(int b=a;b<P;b++)for(int c=b;c<P;c++)if(m(a+b+c)==0){
  A3 R{a,b,c};pair<int,int> key{m(a*a+b*b+c*c),m(power(a,3)+power(b,3)+power(c,3))};
  auto [it,ok]=rootmap.emplace(key,R);assert(ok||it->second==R);
  if(a==c)continue;
  A3 best{17,17,17};for(int s=1;s<P;s++){auto w=R;for(int &x:w)x=m(s*x);sort(w.begin(),w.end());best=min(best,w);}
  baseorbits.insert(best);
 }
 assert(baseorbits.size()==4);
}
void three(){
 roots();uint64_t prof=0,signatures=0,atomic=0,eligible=0;
 uint64_t before=determinants;
 for(auto B0:baseorbits){
  int a=0,d=0,bmask=0;for(int y:B0){a=m(a+y*y);d=m(d+power(y,3));bmask|=1<<y;}
  assert(a);
  set<Sig> atom;
  for(int x=0;x<P;x++)for(int y=0;y<P;y++){
   A3 X{x,y,m(-x-y)};int b=0,e=0,f=0,c=0,g=0;
   for(int i=0;i<3;i++){int v=X[i],w=B0[i];b=m(b+v*w);e=m(e+v*w*w);f=m(f+v*v*w);c=m(c+v*v);g=m(g+power(v,3));}
   if(!b)atom.insert({e,f,c,g});
  }
  for(int mask=0;mask<(1<<17);mask++)if(__builtin_popcount((unsigned)mask)==4&&(mask&bmask)==bmask){
   A4 A{};int j=0;for(int x=0;x<P;x++)if(mask>>x&1)A[j++]=x;
   ++prof;Poly P0=annihilator(A);
   for(int e=0;e<P;e++)for(int f=0;f<P;f++)for(int c=0;c<P;c++){
    // The three annihilator expressions are independent of g: the
    // relevant M5/M6 coefficients have u degree >=3,4 respectively,
    // and g occurs only in degrees <=2,3. We also evaluate every
    // retained g directly below. No x-scaling quotient is taken.
    if(!necessary(a,d,e,f,c,0,P0))continue;
    for(int g=0;g<P;g++){
     assert(necessary(a,d,e,f,c,g,P0));++signatures;
     if(atom.count({e,f,c,g})){++atomic;continue;}
     vector<Target> T;
     for(int u=0;u<P;u++){
      int p2=m(a*u*u+c),p3=m(d*u*u*u+3*e*u*u+3*f*u+g);
      auto it=rootmap.find({p2,p3});if(it!=rootmap.end())T.push_back({u,vector<int>(it->second.begin(),it->second.end())});
     }
     if(T.size()<6)continue;++eligible;vector<const Target*> pick;
     auto check=[&](const vector<const Target*>& L){
      ++tests3;bool impossible=false;
      for(int omit=0;omit<6&&!impossible;omit++){
       array<const Target*,5> R;int k=0;for(int j=0;j<6;j++)if(j!=omit)R[k++]=L[j];
       impossible=nonzero(A,R);
      }
      assert(impossible);
     };comb(T,6,0,pick,check);
    }
   }
  }
 }
 assert(prof==147);
 cout<<"PASS three-hole profiles="<<prof<<" signatures="<<signatures<<" atomic="<<atomic<<" eligible-nonatomic="<<eligible<<" tests="<<tests3<<" determinants="<<determinants-before<<"\n";
}
int main(){init();two();three();}
