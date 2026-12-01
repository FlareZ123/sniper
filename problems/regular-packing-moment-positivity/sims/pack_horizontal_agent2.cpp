#include <gmpxx.h>
#include <vector>
#include <iostream>
#include <chrono>
#include <algorithm>
#include <cstdlib>
using namespace std;
using Z=mpz_class;
struct Tri {
 int n; vector<Z> x;
 Tri(int n):n(n),x((long long)(n+1)*(n+2)/2){}
 Z& at(int a,int b){return x[(long long)(a+b)*(a+b+1)/2+b];}
 const Z& at(int a,int b)const{return x[(long long)(a+b)*(a+b+1)/2+b];}
};
vector<Z> moments(int a,int b,int c,int N){
  Tri P(b+c); P.at(b,c)=1;
  vector<Z> M{1};
  for(int n=1;n<=N;n++){
    int t=P.n;
    for(int k=0;k<a;k++)for(int j=0;j<=t;j++)for(int i=t-j-1;i>=0;i--)
       P.at(i,j)+=P.at(i+1,j);
    for(int k=0;k<b;k++)for(int s=0;s<=t;s++)for(int j=s-1;j>=0;j--)
       P.at(s-j,j)+=P.at(s-j-1,j+1);
    Tri Q(t+b+c);
    Z count=0;
    for(int s=0;s<=t;s++)for(int j=0;j<=s;j++){
      auto& z=P.at(s-j,j);
      count+=z; Q.at(s-j+b,j+c)=std::move(z);
    }
    M.push_back(std::move(count)); P=std::move(Q);
  }
  return M;
}
Z power(int n,int d){Z z;mpz_ui_pow_ui(z.get_mpz_t(),n,d);return z;}
int main(int argc,char**argv){
 if(argc<5)return 2;
 int a=atoi(argv[1]),b=atoi(argv[2]),c=atoi(argv[3]),N=atoi(argv[4]);
 if(a<1||b<1||c<1||N<0)return 2;
 if(c>a)swap(a,c);
 auto t=chrono::steady_clock::now();
 auto M=moments(a,b,c,N);
 int D=a+b+c; Z p=power(a,a)*power(b,b)*power(c,c),q=power(D,D);
 Z gcd; mpz_gcd(gcd.get_mpz_t(),p.get_mpz_t(),q.get_mpz_t());p/=gcd;q/=gcd;
 Z pwr=1,qwr;mpz_pow_ui(qwr.get_mpz_t(),q.get_mpz_t(),N);
 vector<Z> V;
 for(int r=0;r<=N;r++){V.push_back(M[r]*pwr*qwr);pwr*=p;qwr/=q;}
 long long comparisons=0; bool neg=false;
 for(int k=0;k<=N;k++){
   for(int r=0;r<=N-k;r++){comparisons++;if(V[r]<0){cout<<"NEG "<<a<<" "<<b<<" "<<c<<" "<<N<<" r="<<r<<" k="<<k<<" numerator="<<V[r]<<"\n";neg=true;goto out;}}
   for(int r=0;r<N-k;r++)V[r]-=V[r+1];
 }
 out:
 cout<<(neg?"FAIL":"PASS")<<" "<<a<<" "<<b<<" "<<c<<" N="<<N<<" tests="<<comparisons<<" M1="<<(N>=1?M[1]:Z(0))<<" M2="<<(N>=2?M[2]:Z(0))<<" time="<<chrono::duration<double>(chrono::steady_clock::now()-t).count()<<"\n";
 if(argc>5)for(int r=0;r<=N;r++)cout<<r<<" "<<M[r]<<"\n";
}
