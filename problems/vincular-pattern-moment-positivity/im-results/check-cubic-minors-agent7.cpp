#include <gmpxx.h>
#include <iostream>
#include <vector>
#include <algorithm>
#include <cstdint>
using namespace std; using Z=mpz_class;
const unsigned b=256;
const int NMAX=45;
const Z BASE=Z(1)<<b;
Z mod(Z x){mpz_fdiv_r_2exp(x.get_mpz_t(),x.get_mpz_t(),4*b);return x;}
vector<Z> eval(int c){
 Z q=BASE+1;vector<Z> powq(NMAX+1);powq[0]=1;for(int i=1;i<=NMAX;i++)powq[i]=mod(powq[i-1]*q);
 vector<Z>P(NMAX+1);P[0]=P[1]=1;vector<Z>v(1,Z(1));
 for(int n=2;n<=NMAX;n++){
  vector<Z>pref(n),wpref(n);for(int j=0;j<n-1;j++){pref[j+1]=pref[j]+v[j];if(c==1)wpref[j+1]=wpref[j]+powq[j]*v[j];}
  vector<Z>nv(n);for(int k=0;k<n;k++){if(c==1)nv[k]=wpref[k]+pref[n-1]-pref[k];else nv[k]=pref[k]+powq[k]*(pref[n-1]-pref[k]);nv[k]=mod(nv[k]);P[n]+=nv[k];}P[n]=mod(P[n]);v.swap(nv);
 }
 return P;
}
void generate(int m,int D,int min,int sum,vector<int>&v,vector<pair<int,vector<int>>>&out){
 if((int)v.size()==m){out.push_back({sum,v});return;}
 int i=v.size();for(int x=min;sum+(m-i)*x<=D;x++){v.push_back(x+i);generate(m,D,x,sum+x,v,out);v.pop_back();}
}
Z determinant(const vector<int>&r,const vector<int>&c,const vector<Z>&P){
 int m=r.size(),L=1<<m;vector<Z> dp(L);dp[0]=1;
 for(int s=1;s<L;s++){
  int i=__builtin_popcount((unsigned)s)-1;
  for(int j=0;j<m;j++)if(s>>j&1){
   Z v=dp[s^(1<<j)]*P[r[i]+c[j]];
   if(__builtin_popcount((unsigned)s>>(j+1))&1)dp[s]-=v;else dp[s]+=v;
  }
  dp[s]=mod(dp[s]);
 }
 return dp.back();
}
int main(){
 Z bound;mpz_fac_ui(bound.get_mpz_t(),44);bound*=120;bound*=Z(44*43/2)*Z(44*43/2)*Z(44*43/2);if(bound>=(BASE>>1))return 2;
 for(int cl=1;cl<=2;cl++){
  auto P=eval(cl);
  for(auto [m,Ncut]:vector<pair<int,int>>{{2,26},{3,37},{4,43},{5,45}}){
   int D=Ncut-1-m*m;vector<int>v;vector<pair<int,vector<int>>> rs;generate(m,D,0,0,v,rs);sort(rs.begin(),rs.end());
   long cnt=0,zeros[4]={};
   for(size_t i=0;i<rs.size();i++)for(size_t j=i;j<rs.size();j++){
    if(rs[i].first+rs[j].first>D)break;
    auto z=determinant(rs[i].second,rs[j].second,P);
    for(int k=0;k<=3;k++){
     if(mpz_tstbit(z.get_mpz_t(),b*(k+1)-1)){cerr<<"NEG class="<<cl<<" m="<<m<<" k="<<k<<endl;return 1;}
     Z digit;mpz_fdiv_q_2exp(digit.get_mpz_t(),z.get_mpz_t(),b*k);mpz_fdiv_r_2exp(digit.get_mpz_t(),digit.get_mpz_t(),b);
     if(digit==0)zeros[k]++;
    }
    cnt++;
   }
   if(zeros[0])return 3;
   cout<<"PASS class="<<cl<<" order="<<m<<" N<"<<Ncut<<" minors="<<cnt<<" zero="<<zeros[0]<<","<<zeros[1]<<","<<zeros[2]<<","<<zeros[3]<<endl;
  }
 }
 return 0;
}
