// Exact polynomial determinant coefficient sign test via radix packing.
#include <gmpxx.h>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <vector>
using namespace std;
int main(){
  ios::sync_with_stdio(false);cin.tie(nullptr);
  int n;size_t bytes,slots;
  if(!(cin>>n>>bytes>>slots) || n<1 || !bytes || !slots)return 2;
  vector<vector<mpz_class>> a(n,vector<mpz_class>(n));
  vector<unsigned char> buf;
  for(int i=0;i<n;++i)for(int j=i;j<n;++j){
    size_t cnt;cin>>cnt;
    vector<pair<size_t,mpz_class>> terms(cnt);size_t last=0;
    for(auto &t:terms){cin>>t.first>>t.second;if(t.first>=slots)return 3;last=max(last,t.first);}
    for(int s:{1,-1}){
      buf.assign((last+1)*bytes,0);
      for(auto &t:terms)if(s*mpz_sgn(t.second.get_mpz_t())>0){
        if(mpz_sizeinbase(t.second.get_mpz_t(),2)>8*bytes-1)return 4;
        size_t used=0;mpz_export(buf.data()+t.first*bytes,&used,-1,1,-1,0,t.second.get_mpz_t());
      }
      mpz_class z;mpz_import(z.get_mpz_t(),buf.size(),-1,1,-1,0,buf.data());
      if(s>0)a[i][j]=move(z);else a[i][j]-=z;
    }
  }
  vector<unsigned char>().swap(buf);
  // Fraction-free symmetric Bareiss, exact evaluated arithmetic.
  mpz_class prev=1,tmp;
  for(int k=0;k<n-1;++k){
    if(a[k][k]==0){cout<<"ZERO_PIVOT\n";return 0;}
    for(int i=k+1;i<n;++i)for(int j=i;j<n;++j){
      mpz_mul(tmp.get_mpz_t(),a[k][k].get_mpz_t(),a[i][j].get_mpz_t());
      mpz_submul(tmp.get_mpz_t(),a[k][i].get_mpz_t(),a[k][j].get_mpz_t());
      if(k)mpz_divexact(tmp.get_mpz_t(),tmp.get_mpz_t(),prev.get_mpz_t());
      mpz_swap(tmp.get_mpz_t(),a[i][j].get_mpz_t());
    }
    prev=move(a[k][k]);
    for(int j=k+1;j<n;++j){mpz_class z;mpz_swap(a[k][j].get_mpz_t(),z.get_mpz_t());}
    cerr<<"pivot "<<k+1<<" done; bits="<<mpz_sizeinbase(prev.get_mpz_t(),2)<<"\n";
  }
  const mpz_class &d=a[n-1][n-1];
  if(d==0){cout<<"ZERO\n";return 0;}
  if(d<0){cout<<"NEGATIVE_VALUE\n";return 0;}
  size_t need=(mpz_sizeinbase(d.get_mpz_t(),2)+7)/8;
  if(need>slots*bytes){cout<<"BOUND_EXCEEDED\n";return 0;}
  size_t padded=((need+bytes-1)/bytes)*bytes;
  buf.assign(padded,0);size_t actual=0;
  mpz_export(buf.data(),&actual,-1,1,-1,0,d.get_mpz_t());
  size_t nonzero=0;
  for(size_t i=0;i<padded;i+=bytes){
    if(buf[i+bytes-1]&128){cout<<"NEGATIVE_COEFFICIENT "<<i/bytes<<"\n";return 0;}
    bool nz=false;for(size_t j=0;j<bytes;++j)nz|=(buf[i+j]!=0);nonzero+=nz;
  }
  cout<<"POSITIVE_CERTIFICATE "<<nonzero<<" coefficients; "<<padded/bytes<<" slots\n";
}
