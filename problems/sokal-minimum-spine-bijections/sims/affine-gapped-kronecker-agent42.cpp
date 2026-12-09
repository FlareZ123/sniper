// Exact full homogeneous coefficient scan of consecutive-row, arbitrary-column minors.
// g++ -O3 -std=c++17 affine-gapped-kronecker-agent42.cpp -lgmpxx -lgmp -o affgaps
// ./affgaps 4 20 400
#include <gmpxx.h>
#include <iostream>
#include <vector>
#include <algorithm>
#include <cassert>
#include <random>
#include <set>
using namespace std;using Z=mpz_class;
vector<Z> moments(int n,const Z&a,const Z&x,const Z&z){
 vector<Z> F(1,1),row(1,1);
 for(int k=1;k<=n;k++){vector<Z> next(k+1);
 for(int i=0;i<k;i++){Z p=1;for(int l=i;l>=0;l--){Z w=row[i]*p;for(int j=l;j>=0;j--){next[j+1]+=w;w*=a*(j+1);}if(l){p*=z*l;p/=i-l+1;}}}
 row.swap(next);Z f=0;for(int i=k;i>=0;i--)f=f*x+row[i];F.push_back(f);}
 return F;
}
Z minor(const vector<Z>&F,const vector<int>&M){
 int r=M.size();vector<vector<Z>> A(r,vector<Z>(r));for(int i=0;i<r;i++)for(int j=0;j<r;j++)A[i][j]=F[i+M[j]];
 Z prev=1;
 for(int k=0;k<r-1;k++){
  assert(A[k][k]!=0);
  for(int i=k+1;i<r;i++)for(int j=k+1;j<r;j++){Z u=A[k][k]*A[i][j]-A[i][k]*A[k][j];mpz_divexact(A[i][j].get_mpz_t(),u.get_mpz_t(),prev.get_mpz_t());}
  prev=A[k][k];
 }
 return A[r-1][r-1];
}
int main(int argc,char**argv){
 if(argc!=4)return 2;int r=atoi(argv[1]),m=atoi(argv[2]),ntrials=atoi(argv[3]);assert(r>=2 && m>=r-1);
 int D=r*m,n=m+r-1;auto Fs=moments(n,1,1,1);Z bound=1;for(int i=0;i<r;i++)bound*=Fs[n];for(int i=2;i<=r;i++)bound*=i;
 size_t k=(mpz_sizeinbase(bound.get_mpz_t(),2)+65)/64*64;Z x=Z(1)<<k,a=Z(1)<<(k*(D+1));
 cerr<<"r="<<r<<" m="<<m<<" D="<<D<<" k="<<k<<endl;auto F=moments(n,a,x,1);mt19937 rng(123+r*1000+m);set<vector<int>> seen;
 auto test=[&](const vector<int>&M){if(!seen.insert(M).second)return true;Z v=minor(F,M);assert(v!=0);
  int degree=r*(r-1)/2;for(int q:M)degree+=q;
  int nbits=mpz_sizeinbase(v.get_mpz_t(),2);int digits=(nbits+k-1)/k;int bad=-1; Z c;
  if(v<0){ // Balanced recovery for a negative encoded integer.
   Z w=v;
   for(int i=0;w!=0;i++){mpz_fdiv_r_2exp(c.get_mpz_t(),w.get_mpz_t(),k);mpz_fdiv_q_2exp(w.get_mpz_t(),w.get_mpz_t(),k);if(c>=x/2){c-=x;w+=1;}if(c<0){bad=i;break;}}
   assert(bad>=0);
  }else{
   // Before the first negative coefficient, no balanced-digit carries occur.
   for(int i=0;i<digits;i++)if(mpz_tstbit(v.get_mpz_t(),(i+1)*k-1)){bad=i;break;}
   if(bad>=0){mpz_fdiv_q_2exp(c.get_mpz_t(),v.get_mpz_t(),bad*k);mpz_fdiv_r_2exp(c.get_mpz_t(),c.get_mpz_t(),k);if(c>=x/2)c-=x;}
  }
  if(bad>=0){cout<<"NEG r="<<r<<" M=";for(int q:M)cout<<q<<",";cout<<" x="<<bad%(D+1)<<" a="<<bad/(D+1)<<" z="<<degree-bad%(D+1)-bad/(D+1)<<" coeff="<<c<<endl;return false;}
  return true;};
 for(int s=0;s+r-1<=m;s++)for(int j=0;j<r;j++)for(int d=0;d<=min(m-s-r+1,4);d++){
  vector<int>M(r);for(int i=0;i<r;i++)M[i]=s+i+(i>=j?d:0);if(!test(M))return 1;}
 cerr<<"near solid PASS "<<seen.size()<<endl;
 for(int t=0;t<ntrials;t++){
  vector<int>M;while((int)M.size()<r){int q=rng()%(m+1);if(find(M.begin(),M.end(),q)==M.end())M.push_back(q);}sort(M.begin(),M.end());
  if(t%3==0&&M[0]>0){int s=M[0];for(int&q:M)q-=s;}
  if(!test(M))return 1;
  if(t%50==49)cerr<<"random PASS "<<t+1<<" unique "<<seen.size()<<endl;
 }
 cout<<"PASS "<<seen.size()<<endl;
}
