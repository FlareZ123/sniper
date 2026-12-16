// Independent exact census of normalized quotient eleven, |a|<2^17, c!=0.
// g++ -O3 -std=c++17 scan11_91.cpp -lgmpxx -lgmp -o scan11_91
#include <gmpxx.h>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
#include <algorithm>
#include <tuple>
#include <cstdlib>
#include <limits>
using ll=long long; using ull=unsigned long long;
using namespace std;
constexpr int MAX=131071;
ll mod(ll x,ll q){ll r=x%q;return r<0?r+q:r;}
ll inv(ll a,ll q){ll r=q,s=mod(a,q),u=0,v=1;while(s){ll n=r/s;ll z=r-n*s;r=s;s=z;z=u-n*v;u=v;v=z;}assert(r==1);return mod(u,q);}
// Complete roots via factorization and linear Hensel lifting. Prime roots
// are enumerated directly (no unverified square-root or factorization oracle).
vector<vector<int>> roots(MAX+2);
vector<int> spf(MAX+2);
ll P(ll k){return k*k-k-10;}
void setup(){
 for(int i=2;i<=MAX+1;i++)if(!spf[i])for(int j=i;j<=MAX+1;j+=i)if(!spf[j])spf[j]=i;
 roots[1]={0};
 for(int q=2;q<=MAX+1;q++){
  int p=spf[q], m=q/p;
  if(p==q){for(int r=0;r<p;r++)if(P(r)%p==0)roots[q].push_back(r);}
  else if(m%p==0){
   for(int r:roots[m]){ll b=mod(P(r)/m,p),d=mod(2LL*r-1,p);assert(P(r)%m==0);
    if(d==0){if(b==0)for(int j=0;j<p;j++)roots[q].push_back(r+j*m);}
    else roots[q].push_back(r+mod(-b*inv(d,p),p)*m);
   }
  }else{
   ll i=inv(m,p);for(int r:roots[m])for(int s:roots[p])roots[q].push_back(r+mod((s-r)*i,p)*m);
  }
  sort(roots[q].begin(),roots[q].end());assert(adjacent_find(roots[q].begin(),roots[q].end())==roots[q].end());
  for(int r:roots[q])assert(0<=r&&r<q&&P(r)%q==0);
 }
}
mpz_class rep(ll a,int j){mpz_class r=0;for(int i=0;i<j;i++)r=r*(long)a+1;return r;}
mpz_class ab(mpz_class a){return a>=0?a:-a;}
int main(int argc,char**argv){
 int lo=argc>1?atoi(argv[1]):2,hi=argc>2?atoi(argv[2]):MAX;assert(2<=lo&&lo<=hi&&hi<=MAX);
 setup();ull bases=0,withroots=0,progressions=0,candidates=0,passB=0,passD=0,passC=0;
 vector<tuple<ll,ll,mpz_class>> hits;
 for(ll x=lo;x<=hi;x++)for(ll a:{x,-x}){
  ++bases;ll q=a-1,Q=llabs(q),S=a*q;assert(S>0&&Q<=MAX+1);
  if(roots[Q].empty())continue;++withroots;
  mpz_class R10=rep(a,10),R11=rep(a,11),ymax;
  // B divides R11, and for c!=0 use |L| >= (xQ^2-3Q-1)y.
  ymax=(ab(R11)+1)/(long)S;
  ll L=x*Q*Q-3*Q-1;
  if(L>0){mpz_class u=ab(R10)/((mpz_class((long)(x-1)))*(long)L),r;mpz_root(r.get_mpz_t(),u.get_mpz_t(),3);if(r<ymax)ymax=r;}
  assert(ymax.fits_slong_p());ll Y=ymax.get_si();
  // The actual candidates have |B| fitting unsigned long, so GMP exact
  // single-word divisibility avoids allocation in the inner loop.
  assert(Y>=0&&(__int128)S*Y+1<=numeric_limits<unsigned long>::max());
  for(ll sg:{1LL,-1LL}){
   if(sg<0&&S%11==0)continue; // |B|=1 mod 11 for every solution.
   ll stride=Q;ll target=S%11?mod((sg>0?0:2)*inv(S,11),11):0;
   if(S%11)stride*=11;
   for(ll r:roots[Q]){
    ll u=mod(sg*r,Q);
    if(S%11)u+=Q*mod((target-u)*inv(Q,11),11);
    ++progressions;
    for(ll y=(u==0?stride:u);y<=Y;y+=stride){
     ++candidates;unsigned long b=sg>0?(unsigned long)((__int128)S*y+1):(unsigned long)((__int128)S*y-1);
     if(!mpz_divisible_ui_p(R11.get_mpz_t(),b))continue;++passB;
     ll k=sg*y;mpz_class B=1+mpz_class((long)S)*(long)k;
     mpz_class d=mpz_class((long)k)*(mpz_class((long)a)*(long)k-1);
     if(R10%d!=0)continue;++passD;
     mpz_class cnum=R10/d-1-mpz_class((long)q)*(long)(k-1),den=mpz_class((long)q)*B;
     if(cnum%den!=0)continue;++passC;
     mpz_class c=cnum/den;
     mpz_class rhs=1+mpz_class((long)q)*B+mpz_class((long)(k-1))*B*(B-1)+c*B*(B-1)*(B-(long)a),lhs;
     mpz_ui_pow_ui(lhs.get_mpz_t(),x,11);if(a<0)lhs=-lhs;assert(lhs==rhs);
     if(c!=0)hits.emplace_back(a,k,c);
    }
   }
  }
 }
 cout<<"range "<<lo<<".."<<hi<<" signed bases "<<bases<<" nonempty q roots "<<withroots<<" progressions "<<progressions<<" candidates "<<candidates<<" B passes "<<passB<<" d passes "<<passD<<" terminal passes "<<passC<<"\n";
 for(auto&[a,k,c]:hits)cout<<"HIT "<<a<<" "<<k<<" "<<c<<"\n";
 assert(hits.size()==(lo<=2&&2<=hi?1:0));if(!hits.empty())assert(get<0>(hits[0])==2&&get<1>(hits[0])==-1&&get<2>(hits[0])==-342);
 cout<<"VERIFIED\n";
}
