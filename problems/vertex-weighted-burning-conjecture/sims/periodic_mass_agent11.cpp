// Exact finite phase certificate for periodic weighted-path mass theorem.
// g++ -O3 -std=c++17 periodic_mass_agent11.cpp -o periodic_mass
// ./periodic_mass binary 26 ; ./periodic_mass all 21 ; ./periodic_mass finite 6
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
using namespace std;
using I=int64_t;
I words=0, checks=0, fallback=0;
vector<int> w;
bool binary;
bool check(){
 int m=w.size(),P=accumulate(w.begin(),w.end(),0);
 vector<int> t(5*m+1,0);
 for(int j=0;j<5*m;j++)t[j+1]=t[j]+w[j%m];
 vector<vector<int>> F(P,vector<int>(m));
 for(int r=0;r<P;r++)for(int p=0;p<m;p++){
  int c=upper_bound(t.begin(),t.end(),t[p+1]+r)-t.begin()-2;
  int e=upper_bound(t.begin(),t.end(),t[c]+r)-t.begin();
  assert(c>=p && e>c && e<=3*m);
  F[r][p]=e;
 }
 auto val=[&](const vector<int>& a,int p){return a[p%m]+(p/m)*m;};
 auto mass=[&](int p){return t[p%m]+(p/m)*P;};
 for(int s=1;s<=P;s++){
  vector<int>K(m),L(m);iota(K.begin(),K.end(),0);
  for(int r=s-1;r>=0;r--){
   for(int p=0;p<m;p++)L[p]=max(val(K,F[r][p]),val(F[r],K[p]));
   K.swap(L);
  }
  for(int p=0;p<m;p++){
   checks++;
   if(mass(K[p])-t[p]<s*s){
    ++fallback;
    if(binary || s>=31){cerr<<"BITONIC FAIL P="<<P<<" s="<<s<<" p="<<p<<"\n";return false;}
    vector<int> dp(1u<<s,p);
    for(unsigned mask=1;mask<(1u<<s);mask++){
     unsigned rem=mask;int best=p;
     while(rem){unsigned j=__builtin_ctz(rem);rem&=rem-1;best=max(best,val(F[j],dp[mask^(1u<<j)]));}
     dp[mask]=best;
    }
    if(mass(dp.back())-t[p]<s*s){cerr<<"FAIL P="<<P<<" s="<<s<<" p="<<p<<" reach="<<mass(dp.back())-t[p]<<" w=";for(int z:w)cerr<<z<<",";cerr<<"\n";return false;}
   }
  }
 }
 words++;return true;
}
bool rec(int remaining){
 if(!remaining)return check();
 for(int k=1;k<=remaining&&(!binary||k<=2);k++){
  w.push_back(k);if(!rec(remaining-k))return false;w.pop_back();
 }
 return true;
}
// Finite binary words of exactly H^2 mass. Mask contains vertex boundaries.
using U=uint64_t;
int H,S;
inline int next(U p,int x){ U a=(p>>(x+1));return a?x+1+__builtin_ctzll(a):S;}
inline int prev(U p,int x){if(x<=0)return 0; U a=p&((U(1)<<x)-1);return 63-__builtin_clzll(a);}
inline int L(U p,int a,int r){if(a>=S)return S;int x=next(p,a)+r; if(x>=S)x=S; int z=prev(p,x+1);int c=prev(p,z);return c+r>=S?S:next(p,c+r);}
inline int R(U p,int b,int r){if(b<=0)return 0;int x=prev(p,b)-r; if(x<=0)x=0;int z=x==0?0:next(p,x-1);int c=next(p,z);return c-r<=0?0:prev(p,c-r);}
bool f(U p,int a,int b,int r){if(a>=b)return true;if(r==H)return false; if(f(p,L(p,a,r),b,r+1))return true;return f(p,a,R(p,b,r),r+1);}
bool finite(U p,int s,int last){
 if(s==S){if(((p>>1)&1)==0 && last==1)return true;words++;if(!f(p,0,S,0)){cerr<<"FINITE FAIL H="<<H<<" mask="<<p<<"\n";return false;}return true;}
 if(s+1<=S&&!finite(p|(U(1)<<(s+1)),s+1,1))return false;
 if(s+2<=S&&!finite(p|(U(1)<<(s+2)),s+2,2))return false;
 return true;
}
int main(int argc,char**argv){
 if(argc!=3)return 2;
 string mode=argv[1];int M=stoi(argv[2]);
 if(mode=="finite"){
  if(M<1||M>7)return 2;
  for(H=1;H<=M;H++){I a=words;S=H*H;if(!finite(1,0,0))return 1;cout<<"H="<<H<<" words="<<words-a<<endl;}
  return 0;
 }
 if(mode!="binary"&&mode!="all")return 2;
 if(M<1||M>30)return 2;binary=(mode=="binary");
 for(int P=1;P<=M;P++){I a=words,b=checks;if(!rec(P))return 1;cout<<"P="<<P<<" words="<<words-a<<" phase_checks="<<checks-b<<" cumulative="<<checks<<" fallback="<<fallback<<endl;}
 cout<<"TOTAL words="<<words<<" phase_checks="<<checks<<" fallback="<<fallback<<endl;
}
