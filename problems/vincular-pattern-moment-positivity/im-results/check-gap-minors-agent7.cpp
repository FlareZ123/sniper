#include <gmpxx.h>
#include <iostream>
#include <vector>
#include <algorithm>
#include <cstdint>
#include <cstdlib>
using namespace std; using Z=mpz_class;
vector<Z> eval(int c,int N,const Z&q){
 vector<Z> powq(N+1);powq[0]=1;for(int i=1;i<=N;i++)powq[i]=powq[i-1]*q;
 vector<Z>P(N+1);P[0]=P[1]=1;vector<Z>v(1,Z(1));
 for(int n=2;n<=N;n++){
  vector<Z>pref(n),wpref(n);for(int j=0;j<n-1;j++){pref[j+1]=pref[j]+v[j];if(c==1)wpref[j+1]=wpref[j]+powq[j]*v[j];}
  vector<Z>nv(n);for(int k=0;k<n;k++){if(c==1)nv[k]=wpref[k]+pref[n-1]-pref[k];else nv[k]=pref[k]+powq[k]*(pref[n-1]-pref[k]); P[n]+=nv[k];}v.swap(nv);
 }
 return P;
}
long first_negative(const Z& x, unsigned b){
 if(x<0)return -2;
 size_t count=0;vector<uint64_t> w((mpz_sizeinbase(x.get_mpz_t(),2)+63)/64);mpz_export(w.data(),&count,-1,8,0,0,x.get_mpz_t());
 size_t block=b/64;
 for(size_t i=block-1;i<count;i+=block)if(w[i]>>63)return i/block;
 return -1;
}
int main(int argc,char**argv){
 int N=argc>1?atoi(argv[1]):40;int maxc=argc>2?atoi(argv[2]):2;
 if(N<2||N>1000||maxc<1||maxc>2)return 2;
 unsigned b=((N*(N-1)+2*N*(32-__builtin_clz((unsigned)N))+66)/64)*64;
 Z B=Z(1)<<b;Z q=B+1;cerr<<"N="<<N<<" b="<<b<<endl;
 for(int c=1;c<=maxc;c++){
  auto P=eval(c,N,q);long count=0;
  for(int s=2;s<=2*N-2;s++){
   int l=max(0,s-N),h=s/2;if(l>=h)continue;Z prev=P[l]*P[s-l];
   for(int i=l+1;i<=h;i++){
    Z cur=P[i]*P[s-i],delta=prev-cur;long k=first_negative(delta,b);
    if(k!=-1){cerr<<"NEG class="<<c<<" i="<<i<<" sum="<<s<<" degree="<<k<<endl;return 1;}
    prev=std::move(cur);count++;
   }
   if(s%20==0)cerr<<"class "<<c<<" total "<<s<<" checked "<<count<<endl;
  }
  cout<<"PASS class="<<c<<" maximum entry="<<N<<" comparisons="<<count<<endl;
 }
 return 0;
}
