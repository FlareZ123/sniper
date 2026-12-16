// Polynomial derivative sieve. All arithmetic is exact in F_p.
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <algorithm>
#include <cstdlib>
using namespace std; using I=int64_t;
bool prime(int p){if(p<2)return false;for(int q=2;I(q)*q<=p;q++)if(p%q==0)return false;return true;}
struct Field{
 int p; explicit Field(int p):p(p){}
 int mod(I x)const{x%=p;return x<0?x+p:x;}
 vector<int> step(const vector<int>& T,int n)const{
   assert((int)T.size()==n-1);
   vector<int> U(n);
   for(int i=0;i<n;i++){
      I a=(i+1<n-1?16*I(i+1)*T[i+1]:0)+(i<n-1?35*I(n+i)*T[i]:0)+(i>0?18*I(n+i)*T[i-1]:0);
      U[i]=mod(a);
   }
   assert(U.back());return U;
 }
 int eval(const vector<int>& T,int x)const{I a=0;for(auto i=T.rbegin();i!=T.rend();i++)a=mod(a*x+*i);return a;}
 int multiplicity(vector<int> T,int x)const{
    int a=0;
    while(T.size()>1){
      vector<int> U(T.size()-1);U.back()=T.back();
      for(int i=(int)U.size()-2;i>=0;i--)U[i]=mod(T[i+1]+I(x)*U[i+1]);
      if(mod(T[0]+I(x)*U[0])!=0)break;
      T.swap(U);a++;
    }
    return a;
 }
};
int main(int argc,char**argv){
 int bound=argc>1?atoi(argv[1]):10000,start=argc>2?atoi(argv[2]):23;
 assert(bound<=1000000&&start>=23);
 I ps=0,branches=0,roots=0,survivors=0,linear=0;
 for(int e=2;9*e+5<=bound;e+=2){
   int p=9*e+5;if(p<start||!prime(p))continue;ps++;Field F(p);
   vector<int>T{1};for(int n=2;n<e+1;n++)T=F.step(T,n);
   auto U=F.step(T,e+1);
   for(int k=3;3*k<=4*e-1;k+=2){
     branches++;int m=e+k,b=(8*e+3-k)/2,s=b-m,l=min(m,s);assert(l>=e+2);
     if(F.mod(16+35*I(m)+18*I(m)*m)==0){linear++;continue;}
     if(F.eval(U,m)!=0)continue;roots++;
     int a=F.multiplicity(U,m);
     if(a<l-e-1||F.eval(T,m)==0)continue;
     survivors++;cout<<"SURVIVOR p="<<p<<" k="<<k<<" multiplicity="<<a<<" required="<<l-e-1<<endl;
   }
   if(ps%50==0)cout<<"progress p="<<p<<" primes="<<ps<<" branches="<<branches<<" roots="<<roots<<" survivors="<<survivors<<endl;
 }
 cout<<"complete start="<<start<<" bound="<<bound<<" primes="<<ps<<" branches="<<branches<<" linear="<<linear<<" roots="<<roots<<" survivors="<<survivors<<endl;
}
