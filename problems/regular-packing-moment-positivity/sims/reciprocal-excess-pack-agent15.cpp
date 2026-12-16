// Exact signed-digit decoder for reciprocal-excess-plan-agent15.py.
#include <gmpxx.h>
#include <bits/stdc++.h>
using namespace std;
using P=mpz_class;
vector<P> factors;
size_t bits;
P product(vector<pair<int,int>> const &fs){
    vector<P> a;
    for(auto [i,k]:fs){P t;mpz_pow_ui(t.get_mpz_t(),factors[i].get_mpz_t(),k);a.push_back(move(t));}
    if(a.empty())return P(1);
    while(a.size()>1){
        sort(a.begin(),a.end(),[](auto const &x,auto const &y){return mpz_sizeinbase(x.get_mpz_t(),2)<mpz_sizeinbase(y.get_mpz_t(),2);});
        P z=a[0]*a[1]; a.erase(a.begin(),a.begin()+2);a.push_back(move(z));
    }
    return move(a[0]);
}
vector<pair<int,int>> read_factors(){int n;cin>>n;vector<pair<int,int>> fs(n);for(auto &[i,k]:fs)cin>>i>>k;return fs;}
int main(){
 int nv,nf,ng;cin>>nv>>bits;vector<size_t> radix(nv),stride(nv,1);size_t slots=1;
 for(int i=0;i<nv;i++){cin>>radix[i];stride[i]=slots;slots*=radix[i];}
 cin>>nf;factors.resize(nf);
 for(int i=0;i<nf;i++){
   int k;cin>>k;for(int j=0;j<k;j++){size_t idx=0,d;for(int l=0;l<nv;l++){cin>>d;idx+=stride[l]*d;}P c;cin>>c;mpz_mul_2exp(c.get_mpz_t(),c.get_mpz_t(),bits*idx);factors[i]+=c;}
 }
 cin>>ng;P total=0;
 for(int j=0;j<ng;j++){
   auto fs=read_factors();int n;cin>>n;P dy=0;
   for(int k=0;k<n;k++){auto ts=read_factors();dy+=product(ts);}
   P fx=product(fs); P term=fx*dy;
   if(j%2)total-=term;else total+=term;
 }
 assert(total>0&&bits%GMP_NUMB_BITS==0);
 size_t limbs=bits/GMP_NUMB_BITS, nl=mpz_size(total.get_mpz_t());auto raw=mpz_limbs_read(total.get_mpz_t());
 size_t pos=0,neg=0,zero=0;bool carry=0;P minpos=0;vector<mp_limb_t> digit(limbs);
 for(size_t j=0;j<slots;j++){
    bool cy=carry;
    for(size_t k=0;k<limbs;k++){auto x=j*limbs+k<nl?raw[j*limbs+k]:0;digit[k]=x+cy;cy=cy && digit[k]==0;}
    bool sign=digit.back()>>(GMP_NUMB_BITS-1);
    carry=sign||cy;
    bool nz=any_of(digit.begin(),digit.end(),[](auto x){return x!=0;});
    if(sign){neg++;if(neg<=5){cerr<<"negative index "<<j<<"\n";}}
    else if(nz){pos++;P v;mpz_import(v.get_mpz_t(),limbs,-1,sizeof(mp_limb_t),0,0,digit.data());if(minpos==0||v<minpos)minpos=move(v);}
    else zero++;
 }
 assert(!carry&&nl<=slots*limbs);
 cout<<"positive="<<pos<<" negative="<<neg<<" zero="<<zero<<" minpositive="<<minpos<<" slots="<<slots<<" bits="<<bits<<"\n";
 return neg?1:0;
}
