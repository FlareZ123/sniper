#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <random>
#include <vector>
using namespace std;
constexpr int P=1009; int invp[P];
int rankp(vector<vector<int>> A,int d){
 int r=0; for(int j=0;j<d&&r<(int)A.size();j++){
  int i=r;while(i<(int)A.size()&&!A[i][j])++i;if(i==(int)A.size())continue;
  swap(A[r],A[i]);int v=invp[A[r][j]];for(int k=j;k<d;k++)A[r][k]=A[r][k]*v%P;
  for(i=r+1;i<(int)A.size();i++)if(A[i][j]){v=A[i][j];for(int k=j;k<d;k++)A[i][k]=(A[i][k]-v*A[r][k]%P+P)%P;}++r;
 }return r;
}
int rank_profile(const vector<int>& F,bool physical,int periodH=0){
 int n=F.size(),m=periodH?periodH:n,d=(m-1)/2;
 auto ix=[&](int i){i%=m;return min(i,m-1-i)-1;};
 vector<vector<int>> A(n,vector<int>(d));
 for(int i=0;i<n;i++){
  if(ix(i)>=0)A[i][ix(i)]+=F[i];
  for(int j=1;j<=i;j++)if(ix(i-j)>=0)A[i][ix(i-j)]-=F[j]-F[j-1];
 }
 if(physical)for(int i=1;i<n;i++)if(F[i]!=F[i-1]){vector<int> row(d);if(ix(i)>=0)++row[ix(i)];if(ix(i-1)>=0)--row[ix(i-1)];A.push_back(row);}
 for(auto& row:A)for(int& x:row)x=(x%P+P)%P;
 return rankp(A,d);
}
bool period(const vector<int>& F,int m){for(int i=m;i<(int)F.size();i++)if(F[i]!=F[i%m])return false;return true;}
bool nonzero(const vector<int>& F){return any_of(F.begin(),F.end(),[](int x){return x!=0;});}
vector<int> repeat(const vector<int>& F,int q){vector<int> G;for(int j=0;j<q;j++)G.insert(G.end(),F.begin(),F.end());return G;}
vector<int> dilate(const vector<int>& B,int k){vector<int> F;for(int x:B)for(int j=0;j<k;j++)F.push_back(x);return F;}
uint64_t dyadic=0,odd=0,aligned=0,nonaligned=0,sharper=0;
void check_dyadic(const vector<int>& F){int n=F.size();if(!nonzero(F)||period(F,n/2))return;
 int r=rank_profile(F,false,n/2); // Fourier reduction over Q; modular lower rank inside known periodic subspace.
 if(n/4+r<3*n/8){cerr<<"dyadic full-order lower bound diagnostic failed\n";exit(1);}dyadic++;
}
void check_odd(const vector<int>& F,int p,int q){
 int m=F.size(),k=m/p,n=m*q;if(!nonzero(F)||period(F,k))return;
 vector<int> flags(k);for(int i=1;i<m;i++)if(F[i]!=F[i-1])flags[i%k]=1;
 int s=0,r=0;for(int i=0;i<k;i++)s+=flags[i];for(int i=1;i<=(k-1)/2;i++){if(flags[i]!=flags[k-i])abort();r+=flags[i];}
 int bound=(q*k-1)/2-((q-1)/2)*min(s,k-1)-r;
 int stratum=(k==1)?(q-1)/2:q*(k-1)/2;
 int K=(n-1)/2-rank_profile(repeat(F,q),true);
 if(K>bound||bound>stratum){cerr<<"odd bound diagnostic failed p,m,q="<<p<<","<<m<<","<<q<<" K="<<K<<" bound="<<bound<<" stratum="<<stratum<<"\n";exit(1);}
 if(s==1&&flags[0]){if(K!=stratum){cerr<<"aligned sharp witness failed\n";exit(1);}aligned++;}
 else {if(K>=stratum){cerr<<"nonaligned equality diagnostic failed\n";exit(1);}nonaligned++;}
 if(bound<stratum)sharper++;odd++;
}
int main(){invp[1]=1;for(int i=2;i<P;i++)invp[i]=P-(P/i)*invp[P%i]%P;mt19937 rng(22051205);
 // Exhaustive ternary profiles n=8,16 and sampled larger rational/integer profiles.
 for(int n:{8,16}){int d=(n-1)/2,tot=1;for(int i=0;i<d;i++)tot*=3;for(int b=0;b<tot;b++){int v=b;vector<int> F(n);for(int i=1;i<=d;i++){F[i]=F[n-1-i]=v%3-1;v/=3;}check_dyadic(F);} }
 for(int n:{32,64,128,256}){int d=(n-1)/2;for(int j=0;j<150;j++){vector<int> F(n);for(int i=1;i<=d;i++)F[i]=F[n-1-i]=(int)(rng()%7)-3;check_dyadic(F);}vector<int> F(n);for(int i=n/4;i<3*n/4;i++)F[i]=1;int r=rank_profile(F,false,n/2);if(n/4+r!=3*n/8)abort();check_dyadic(F);}
 // Every binary profile at the small odd prime powers m=3,9,27,5,25,7,49 (49 sampled).
 for(int p:{3,5,7}){for(int m=p;m<=49;m*=p){int d=(m-1)/2;int tot=d<=13?(1<<d):1000;for(int b=1;b<tot;b++){vector<int> F(m);for(int i=1;i<=d;i++)F[i]=F[m-1-i]=d<=13?((b>>(i-1))&1):(rng()&1);for(int q:{1,p})if(m*q<=81)check_odd(F,p,q);}for(int j=0;j<80;j++){vector<int> F(m);for(int i=1;i<=d;i++)F[i]=F[m-1-i]=(int)(rng()%5)-2;for(int q:{1,p})if(m*q<=81)check_odd(F,p,q);} }
  for(int k:{1,p,p*p}){if(p*k>81)continue;for(int j=0;j<20;j++){vector<int>B(p);for(int i=1;i<=(p-1)/2;i++)B[i]=B[p-1-i]=(int)(rng()%5)-2;if(!nonzero(B))B[1]=B[p-2]=1;for(int q:{1,p,p*p})if(p*k*q<=81)check_odd(dilate(B,k),p,q);}}
 }
 cout<<"PASS dyadic full-order rational/integer diagnostics="<<dyadic<<", odd prime-power stratum checks="<<odd<<", aligned="<<aligned<<", nonaligned="<<nonaligned<<", stronger transition bounds="<<sharper<<"; modulus="<<P<<"\n";
}
