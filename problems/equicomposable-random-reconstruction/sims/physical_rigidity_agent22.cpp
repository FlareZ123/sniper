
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

// Number of active nontrivial dyadic roots of a binary vector B.
int root_rank(const vector<int>& B){
 int b=B.size(), R=0;
 for(int l=2;l<=b;l*=2){
  vector<int> sums(l);
  for(int i=0;i<b;i++)sums[i%l]+=B[i];
  bool active=false;
  for(int i=0;i<l/2;i++)active|=sums[i]!=sums[i+l/2];
  if(active)R+=l/2;
 }
 return R;
}
int least_period(const vector<int>& B){
 int l=1;while(!period(B,l))l*=2;
 return l;
}
void check_half(const vector<int>& A0,int repeats,int &tested,int &two,int &nonfold){
 int l=A0.size(),b=l*repeats,m=2*b,t0=0;
 if(least_period(A0)!=l)return;
 for(int i=0;i<l;i++)if(!A0[i]&&A0[(i+1)%l])t0++;
 vector<int> F(m), B(b);
 for(int i=0;i<b;i++){F[i]=A0[i%l];B[i]=F[b+i]=1-F[i];}
 int R=root_rank(B);
 int g=max(generic(F,2),generic(F,3))-m/2;
 if(g<m*t0/l+R-2*t0){cerr<<"spectral bound failed "<<l<<" "<<repeats<<" "<<t0<<endl;exit(1);}
 if(t0==2){
  if(4*R<3*l){cerr<<"two-run spectral count failed"<<endl;exit(1);}
  two++;
 }
 if(t0>1){
  int gf=l/2+2*m/l-3;
  int gap=t0==2?l/4-1:m/l-3;
  if(g<gf+gap){cerr<<"nonfold gap failed"<<endl;exit(1);}
  nonfold++;
 }
 tested++;
}
int main(){
 invs[1]=1;for(int i=2;i<P;i++)invs[i]=P-(P/i)*invs[P%i]%P;
 int tested=0,two=0,nonfold=0;
 for(int l: {2,4,8,16}){
  for(int mask=0;mask<(1<<(l/2-1));mask++){
   vector<int> A0(l);A0[l-1]=1;
   for(int i=1;i<l/2;i++){A0[i]=(mask>>(i-1))&1;A0[l-1-i]=1-A0[i];}
   for(int repeats: {2,4})check_half(A0,repeats,tested,two,nonfold);
  }
 }
 mt19937 gen(2298107);
 for(int l: {32,64})for(int rep=0;rep<30;rep++){
  vector<int> A0(l);A0[l-1]=1;
  for(int i=1;i<l/2;i++){A0[i]=gen()%2;A0[l-1-i]=1-A0[i];}
  check_half(A0,2,tested,two,nonfold);
 }
 // Also check two-run cases with very unequal runs, which are sparse
 // among the random profiles at l>=32.
 for(int l: {8,16,32,64,128})for(int a=1;a<l/2;a++){
  int b=l/2-a;
  if(a==b)continue;
  vector<int>A0;
  A0.insert(A0.end(),a,0);A0.insert(A0.end(),b,1);
  A0.insert(A0.end(),b,0);A0.insert(A0.end(),a,1);
  if(l<=64||a==1||a==2||a==l/4-1||a==l/4+1||a==l/2-1)
   check_half(A0,2,tested,two,nonfold);
 }
 cout<<"PASS "<<tested<<" half-complement spectral bounds, "<<two<<" two-run primitive-frequency bounds, "<<nonfold<<" nonfolded gaps; modulus "<<P<<".\n";
}
