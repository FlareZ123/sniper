#include <gmpxx.h>
#include <cassert>
#include <iostream>
#include <vector>
using Z=mpz_class;
// Exact prefix-plane count; H=max horizontal subdivision; R=max moment index.
int main(int argc,char**argv){
 if(argc!=3){std::cerr<<"usage: raw_prefix H maxr\n";return 2;}
 const int H=std::stoi(argv[1]), R=std::stoi(argv[2]), d=H+1, n=R+2;
 assert(H>=0&&R>=0);
 std::vector<std::vector<Z>> f(n); f[0].resize(1); f[0][0]=1;
 for(int b=1;b<n;b++)f[b].resize(b);
 std::vector<std::vector<Z>> s(n+1);for(int b=0;b<=n;b++)s[b].resize(b+1);
 for(int a=1;a<=d*(R+1);a++){
   int B=(a-1)/d;
   for(int b=1;b<=B;b++){
     auto&row=f[b];auto&prev=f[b-1];
     mpz_add(row[0].get_mpz_t(),row[0].get_mpz_t(),prev[0].get_mpz_t());
     for(int c=1;c<b-1;c++){
       mpz_add(row[c].get_mpz_t(),row[c].get_mpz_t(),prev[c].get_mpz_t());
       mpz_add(row[c].get_mpz_t(),row[c].get_mpz_t(),row[c-1].get_mpz_t());
     }
     if(b>1)mpz_add(row[b-1].get_mpz_t(),row[b-1].get_mpz_t(),row[b-2].get_mpz_t());
   }
   if(a%d)continue;
   const int j=a/d;
   for(int c=0;c<=j;c++)s[j+1][c]=1;
   for(int b=j;b>=1;b--)for(int c=b-1;c>=0;c--){
     s[b][c]=s[b+1][c];
     if(c+1<b)s[b][c]+=s[b][c+1];
   }
   Z m=s[1][0];
   for(int b=1;b<=B;b++)for(int c=0;c<b;c++)
     mpz_addmul(m.get_mpz_t(),f[b][c].get_mpz_t(),s[b][c].get_mpz_t());
   std::cout<<m<<'\n';
   if((j-1)%25==0)std::cerr<<"H="<<H<<" r="<<j-1<<" bits="<<mpz_sizeinbase(m.get_mpz_t(),2)<<'\n';
 }
}
