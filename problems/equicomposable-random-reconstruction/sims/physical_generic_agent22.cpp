
#include <bits/stdc++.h>
using namespace std;
const int P=1009;
int invs[P];
int rankm(vector<vector<int>> A,int n){
 int r=0;
 for(int j=0;j<n && r<(int)A.size();j++){
  int i=r;while(i<(int)A.size()&&!A[i][j])i++;
  if(i==(int)A.size())continue;
  swap(A[r],A[i]); int v=invs[A[r][j]];
  for(int k=j;k<n;k++) A[r][k]=(A[r][k]*v)%P;
  for(i=r+1;i<(int)A.size();i++) if(A[i][j]){
   int v=A[i][j]; for(int k=j;k<n;k++)A[i][k]=(A[i][k]-v*A[r][k]%P+P)%P;
  }
  r++;
 }
 return r;
}
int generic(const vector<int>& F,int y){
 int m=F.size();
 vector<int> c(m);
 for(int i=1;i<m;i++)c[i]=F[i]-F[i-1];
 vector<vector<int>> M(m,vector<int>(m));
 for(int i=0;i<m;i++){
  M[i][i]=(1-y)*F[i];
  for(int j=0;j<m;j++) {int k=i-j;int f=1;if(k<0){k+=m;f=y;} M[i][j]-=f*c[k];}
 }
 for(int i=1;i<m;i++)if(c[i]){vector<int> row(m);row[i]=1;row[i-1]=-1;M.push_back(row);}
 for(auto &row:M)for(auto &x:row)x=(x%P+P)%P;
 return rankm(M,m);
}
int phys(const vector<int>& F){
 int n=F.size(),d=(n-1)/2;
 vector<int> c(n);
 for(int i=1;i<n;i++)c[i]=F[i]-F[i-1];
 vector<vector<int>> M(n,vector<int>(d));
 auto ix=[&](int i){return min(i,n-1-i)-1;};
 for(int i=0;i<n;i++){
  if(ix(i)>=0)M[i][ix(i)]+=F[i];
  for(int j=1;j<=i;j++)if(ix(i-j)>=0)M[i][ix(i-j)]-=c[j];
 }
 for(int i=1;i<n;i++)if(c[i]){vector<int> row(d);if(ix(i)>=0)row[ix(i)]++;if(ix(i-1)>=0)row[ix(i-1)]--;M.push_back(row);}
 for(auto &row:M)for(auto &x:row)x=(x%P+P)%P;
 return rankm(M,d);
}

bool period(const vector<int>& F,int m){
 for(int i=m;i<(int)F.size();i++)if(F[i]!=F[i%m])return false;
 return true;
}
void verify_generic(const vector<int>& F,int &cases){
 int m=F.size(),a=0,s=0,t=0,u=0;
 while(a<m&&!F[a])a++;
 if(a==m)return;
 for(int i=0;i<m;i++)s+=F[i]!=0;
 for(int i=1;i<m;i++)if(!F[i-1]&&F[i])t++;
 for(int i=1;i+1<m;i++)if(F[i-1]&&!F[i]&&F[i+1])u++;
 int v=t-u;
 int bound=a==1?min({s,m-s-t,t}):min({s,m-s-(2*t-u)-a+1,(a-1)*v});
 int rk=max(generic(F,2),generic(F,3));
 if(m-rk>bound){cerr<<"generic bound failure m="<<m<<" a="<<a<<" nu="<<m-rk<<" bound="<<bound<<endl;exit(1);}
 cases++;
}
int main(){
 invs[1]=1;for(int i=2;i<P;i++)invs[i]=P-(P/i)*invs[P%i]%P;
 int binary=0,rational=0,twoblock=0,folded=0;
 vector<int> minima={1,3,6,12};
 int j=0;
 for(int m: {4,8,16,32}){
  int d=(m-1)/2, best=d, nbest=0;
  for(int b=1;b<(1<<d);b++){
   vector<int> F(m);
   for(int i=1;i<=d;i++)F[i]=F[m-1-i]=(b>>(i-1))&1;
   verify_generic(F,binary);
   int r=phys(F);
   if(r<minima[j]){cerr<<"small rank failed"<<endl;return 1;}
   if(r<best){best=r;nbest=0;}
   if(r==best)nbest++;
   if(m<=16 && !period(F,m/2)){
    vector<int> FF=F;FF.insert(FF.end(),F.begin(),F.end());
    int a=find(F.begin(),F.end(),1)-F.begin(),rr=phys(FF);
    // 8*kappa >= m-4*a, where kappa=rr-m/2.
    if(8*(rr-m/2)<m-4*a){cerr<<"two-block bound failure"<<endl;return 1;}
    twoblock++;
   }
  }
  cout<<"n="<<m<<" binary minimum modular rank="<<best<<", profiles attaining it="<<nbest<<"\n";
  j++;
 }
 mt19937 gen(22051205);
 for(int m=3;m<=48;m++){
  int d=(m-1)/2;
  for(int j=0;j<20;j++){
   vector<int> F(m);
   for(int i=1;i<=d;i++)F[i]=F[m-1-i]=(int)(gen()%5)-2;
   verify_generic(F,rational);
  }
 }
 for(int k: {1,2,3,4,5,8,16})for(int T: {1,2,3,4,5,8,16}){
  int m=4*k*T;
  if(m>512)continue;
  vector<int> F(m);
  for(int i=0;i<m;i++){int j=i/T;F[i]=(j<2*k)?j%2:1-j%2;}
  int nu=T==1?1:(T-2)*(2*k-1)+1;
  int rk=max(generic(F,2),generic(F,3));
  if(m-rk!=nu){cerr<<"folded generic mismatch "<<k<<" "<<T<<endl;return 1;}
  verify_generic(F,folded);
 }
 cout<<"PASS "<<binary<<" exhaustive binary generic/physical profiles, "
     <<rational<<" sampled integer profiles, "<<twoblock<<" exact doubled-profile inequalities, "
     <<folded<<" folded generic equalities; modulus "<<P<<".\n";
}
