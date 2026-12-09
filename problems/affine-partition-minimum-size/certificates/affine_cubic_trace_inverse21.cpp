// Exact classification of E-linear reverse-Frobenius trace-hyperplane lifts for
// F/E cubic, for the finite fields |E|<37. Compile: c++ -O3 -std=c++17 ...
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using I=int;
using U=uint8_t;
using L=uint64_t;

// Polynomial ring F_p[X]/(X^m+sum f_i X^i), base-p low digit first.
struct PrimeRing {
  I p,m,s; vector<I> f;
  PrimeRing(I p_, I m_,I s_,I code):p(p_),m(m_),s(s_),f(m_){
    for(auto &a:f){a=code%p;code/=p;}
  }
  I mul(I a,I b)const{
    array<I,10> x{},y{},z{};
    for(I i=0;i<m;i++){x[i]=a%p;a/=p;y[i]=b%p;b/=p;}
    for(I i=0;i<m;i++)for(I j=0;j<m;j++)z[i+j]+=x[i]*y[j];
    for(I i=2*m-2;i>=m;i--){I c=(z[i]%p+p)%p;for(I j=0;j<m;j++)z[i-m+j]-=c*f[j];}
    I r=0;for(I i=m-1;i>=0;i--)r=r*p+(z[i]%p+p)%p;return r;
  }
  I pow(I a,I k)const{I r=1;for(;k;k>>=1,a=mul(a,a))if(k&1)r=mul(r,a);return r;}
  I add(I a,I b)const{I r=0,w=1;for(I i=0;i<m;i++,w*=p){r+=w*((a%p+b%p)%p);a/=p;b/=p;}return r;}
};
struct Efield {
 I s,p,m,code; vector<vector<I>> add,mul; vector<I> neg;
 explicit Efield(I s_):s(s_),p(0),m(0),code(0){
   for(I d=2;d<=s;d++)if(s%d==0){p=d;break;}
   for(I t=s;t>1;t/=p){assert(t%p==0);m++;}
   assert(m>=1&&m<=5);
   // All nonzero residues invertible iff the quotient is a field.
   for(;code<s;code++){
     PrimeRing R(p,m,s,code);bool ok=true;
     for(I a=1;a<s;a++)if(R.pow(a,s-1)!=1){ok=false;break;}
     if(ok)break;
   }
   assert(code<s);
   PrimeRing R(p,m,s,code);add.assign(s,vector<I>(s));mul=add;neg.resize(s);
   for(I a=0;a<s;a++)for(I b=0;b<s;b++){
     add[a][b]=R.add(a,b);mul[a][b]=R.mul(a,b);if(add[a][b]==0)neg[a]=b;
   }
 }
};
struct Cubic {
 Efield E; I s,q; array<I,3> f{}; I code; vector<array<I,3>> digits;
 explicit Cubic(I s_):E(s_),s(s_),q(s*s*s),digits(q){
   for(I a=0;a<q;a++)digits[a]={a%s,(a/s)%s,a/(s*s)};
   for(code=1;code<q;code++){
     f=digits[code];bool ok=true;
     for(I x=0;x<s;x++){
       I v=1;for(I j=2;j>=0;j--)v=E.add[E.mul[v][x]][f[j]];
       if(v==0){ok=false;break;}
     }
     if(ok)break;
   }
   assert(code<q); // a root-free cubic over a field is irreducible
 }
 I enc(array<I,3> x)const{return x[0]+s*x[1]+s*s*x[2];}
 I add(I a,I b)const{array<I,3> r;for(I j=0;j<3;j++)r[j]=E.add[digits[a][j]][digits[b][j]];return enc(r);}
 I mul(I a,I b)const{
   array<I,5> z{};for(I i=0;i<3;i++)for(I j=0;j<3;j++)z[i+j]=E.add[z[i+j]][E.mul[digits[a][i]][digits[b][j]]];
   for(I i=4;i>=3;i--)for(I j=0;j<3;j++)z[i-3+j]=E.add[z[i-3+j]][E.neg[E.mul[z[i]][f[j]]]];
   return enc({z[0],z[1],z[2]});
 }
 I pow(I a,I k)const{I r=1;for(;k;k>>=1,a=mul(a,a))if(k&1)r=mul(r,a);return r;}
 I trace(I a)const{I b=pow(a,s),c=pow(b,s),r=add(add(a,b),c);assert(r<s);return r;}
 bool direct(I c0,I c1,I c2)const{
   for(I a=1;a<q;a++){
     I b=pow(a,s),c=pow(b,s);
     I A=add(add(mul(c0,a),mul(c1,c)),mul(c2,b));
     if(trace(mul(pow(a,s*s-1),A))==0)return false;
   }
   return true;
 }
};

// Normalize nonzero c0 by a -> b*a (c0 changes by b^(s^2)).
// If c0=0 and c2!=0 normalize c2 by the bijective exponent s^2+s-1.
// Last branch c0=c2=0 tests every nonzero c1.  No randomness.
void run(I s){
 Cubic F(s); const I q=F.q; const auto &E=F.E;
 vector<array<I,7>> rows;
 for(I a=1;a<q;a++){
   auto x=F.digits[a]; I first=x[0]?x[0]:(x[1]?x[1]:x[2]); if(first!=1)continue;
   array<I,7> r{};r[0]=F.trace(a);
   I u=F.pow(a,2*s*s-1),v=F.pow(a,s*s+s-1);
   for(I j=0,w=1;j<3;j++,w*=s){r[1+j]=F.trace(F.mul(u,w));r[4+j]=F.trace(F.mul(v,w));}
   rows.push_back(r);
 }
 const I n=rows.size();assert(n==s*s+s+1);assert(gcd(s*s+s-1,q-1)==1);
 // Tables of the two trace contributions for every coefficient and projective point.
 vector<U> T1(size_t(q)*n),T2(size_t(q)*n);
 for(I a=0;a<q;a++)for(I i=0;i<n;i++){
   auto x=F.digits[a];const auto&r=rows[i];
   I t1=0,t2=0;for(I j=0;j<3;j++){
     t1=E.add[t1][E.mul[x[j]][r[1+j]]];t2=E.add[t2][E.mul[x[j]][r[4+j]]];
   }
   T1[size_t(a)*n+i]=t1;T2[size_t(a)*n+i]=t2;
 }
 cout<<"s="<<s<<" Ecode="<<E.code<<" Fcode="<<F.code<<" rows="<<n<<" ";
 array<L,3> tested{};array<I,3> witness{-1,-1,-1};
 // For large fields use exact bitset sieving on the first 128 rows.
 const I cut=q>=10000?min(n,128):0, words=(q+63)/64;
 vector<L> masks(size_t(cut)*s*words);
 for(I b=0;b<q;b++)for(I i=0;i<cut;i++)
   masks[(size_t(i)*s+T2[size_t(b)*n+i])*words+b/64]|=L(1)<<(b%64);
 vector<L> live(words);
 // Search c0=1,c1!=0,c2 arbitrary. c1=0 impossible by quadratic obstruction;
 // nevertheless include it to make the finite census standalone.
 for(I mode=0;mode<3&&witness[0]<0;mode++){
   I a0=mode==2?1:0;
   for(I a=a0;a<q&&witness[0]<0;a++){
     vector<U> forbid(n);for(I i=0;i<n;i++)forbid[i]=E.neg[E.add[mode==0?rows[i][0]:0][T1[size_t(a)*n+i]]];
     I b0=mode==1?1:0,b1=mode==0?q:b0+1;
     if(mode==0&&cut){
       fill(live.begin(),live.end(),~L(0));if(q%64)live.back()=(L(1)<<(q%64))-1;
       for(I i=0;i<cut;i++){
         const L* bad=&masks[(size_t(i)*s+forbid[i])*words];
         for(I j=0;j<words;j++)live[j]&=~bad[j];
       }
       for(I j=0;j<words&&witness[0]<0;j++)for(L w=live[j];w;w&=w-1){
         I b=64*j+__builtin_ctzll(w);const U* u=&T2[size_t(b)*n];I i=cut;
         while(i<n&&u[i]!=forbid[i])i++;
         if(i==n){witness={1,a,b};break;}
       }
       tested[mode]+=q; // all candidates either rejected in sieve or checked
     }else for(I b=b0;b<b1;b++){
       tested[mode]++;const U* u=&T2[size_t(b)*n];I i=0;while(i<n&&u[i]!=forbid[i])i++;
       if(i==n){witness={mode==0?1:0,a,b};break;}
     }
   }
 }
 if(witness[0]>=0){assert(F.direct(witness[0],witness[1],witness[2]));cout<<"YES c="<<witness[0]<<","<<witness[1]<<","<<witness[2];}
 else {assert(tested[0]==L(q)*q&&tested[1]==L(q)&&tested[2]==L(q-1));cout<<"NO";}
 cout<<" tested="<<tested[0]<<","<<tested[1]<<","<<tested[2]<<endl;
}
int main(int argc,char**argv){
 vector<I> S={2,3,4,5,7,8,9,11,13,16,17,19,23,25,27,29,31,32};
 if(argc==2){I s=atoi(argv[1]);assert(find(S.begin(),S.end(),s)!=S.end());run(s);}
 else {assert(argc==1);for(I s:S)run(s);}
}
