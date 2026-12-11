// Exact candidate support gate for all-order cone deficiency theorem.
// C++17; default D=12. The dense-complement theorem bounds s+1<100(D+1)^2.
// Every output is a necessary degree support, not a graph.
// C++ __int128 only prevents overflow in modular product.
#include <algorithm>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
using I=int64_t;
using Mask=uint32_t;
I gcd3mod(I p,I a,I b,I c){return gcd(p,(I)((__int128)a*b*c%p));}
I merge(I a,I b){return a/gcd(a,b)*b;}
int first(Mask m){return __builtin_ctz(m);}
struct Gate {
 int s,D; vector<I> k,def; Mask all;
 vector<I> A,B;
 I &a(int i,int j,int h){return A[(i*D+j)*D+h];}
 I &b(int i,int j,int r,int h){return B[((i*D+j)*D+r)*D+h];}
 Gate(int s0,int D0):s(s0),D(min(D0,s0-3)),k(D),def(D),all((1u<<D)-1),A(D*D*D),B(D*D*D*D){
  for(int i=0;i<D;i++){def[i]=i+1;k[i]=s-2-i;}
  for(int i=0;i<D;i++)for(int j=0;j<D;j++)if(i!=j){I p=k[i]*k[j]-1;
    for(int h=0;h<D;h++){a(i,j,h)=h==j?1:gcd3mod(p,k[i]-1,k[i],k[i]*k[h]-1);}
    for(int r=0;r<D;r++)if(r!=i&&r!=j)for(int h=0;h<D;h++)b(i,j,r,h)=gcd3mod(p,k[i]-1,k[r],k[r]*k[h]-1);
  }
 }
 I own(int i,int j,Mask S){I g=1;for(Mask m=S;m;m&=m-1)g=merge(g,a(i,j,first(m)));return g;}
 I row(int i,int j,int r,Mask S,I g){for(Mask m=S;m;m&=m-1)g=merge(g,b(i,j,r,first(m)));return g;}
 I unit(int i,int j,Mask S){I p=k[i]*k[j]-1,g=own(i,j,S),G=p;for(Mask m=S&~((1u<<i)|(1u<<j));m;m&=m-1)G=gcd(G,row(i,j,first(m),S,g));return p/G;}
 // A positive cross count requires both directed units <= degrees.
 bool permits(int i,int j,int r, I g,I h){I p=k[i]*k[j]-1;return p/row(i,j,r,all,g)<=k[i]&&p/row(j,i,r,all,h)<=k[j];}
 // Every class must have a possible cross edge (otherwise regular component).
 // A forbidden cross edge caps each class size by the opposite deficiency.
 bool check(Mask S){
   int dmax=32-__builtin_clz(S);if((I)s+1>=100LL*(dmax+1)*(dmax+1))return false;
   vector<Mask> nbr(D,0);vector<I> cap(D,s);
   for(Mask mi=S;mi;mi&=mi-1){int i=first(mi);for(Mask mj=mi&(mi-1);mj;mj&=mj-1){int j=first(mj);if(unit(i,j,S)<=k[i]&&unit(j,i,S)<=k[j]){nbr[i]|=1u<<j;nbr[j]|=1u<<i;}else{cap[i]=min(cap[i],def[j]);cap[j]=min(cap[j],def[i]);}}}
   I total=0;for(Mask m=S;m;m&=m-1){int i=first(m);if(!nbr[i])return false;total+=cap[i];}
   return total>=s;
 }
 set<Mask> candidates(){set<Mask> ss;for(int i=0;i<D;i++)for(int j=i+1;j<D;j++){
   I g=own(i,j,all),h=own(j,i,all);Mask T=0;
   // Enlarge every candidate support to all possible degrees in denominators
   // before filtering a third degree. This only weakens the gate.
   for(int r=0;r<D;r++)if(r!=i&&r!=j&&permits(i,j,r,g,h))T|=1u<<r;
   for(Mask m=T;m;m=(m-1)&T){Mask S=m|(1u<<i)|(1u<<j);if(!ss.count(S)&&check(S))ss.insert(S);}
 }return ss;}
};
int main(int argc,char**argv){
 int D=argc>1?atoi(argv[1]):12;
 if(D<1||D>24){cerr<<"D must be 1..24\n";return 2;}
 int lim=argc>2?atoi(argv[2]):100*(D+1)*(D+1)-2; int start=argc>3?atoi(argv[3]):4;
 if(start<4||lim>100*(D+1)*(D+1)-2||lim<start){cerr<<"invalid bounds\n";return 2;}
 I ct=0;auto t=chrono::steady_clock::now();for(int s=start;s<=lim;s++){
 Gate g(s,D);auto cs=g.candidates();for(Mask S:cs){ct++;cout<<s<<":";for(Mask m=S;m;m&=m-1)cout<<" "<<g.k[first(m)];cout<<"\n";}
 if(s%1000==0)cerr<<"s="<<s<<" count="<<ct<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-t).count()<<"\n";
 }cerr<<"total="<<ct<<"\n";
}
