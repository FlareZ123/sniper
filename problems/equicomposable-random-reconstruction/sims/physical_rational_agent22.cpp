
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

int least_period(const vector<int>& F){
 int p=1;while(!period(F,p))p*=2;return p;
}
// For order l, test vanishing by reducing coefficient sums modulo z^(l/2)+1.
bool vanishes(const vector<long long>& F,int l){
 vector<long long> S(l);
 for(int i=0;i<(int)F.size();i++)S[i%l]+=F[i];
 for(int i=0;i<l/2;i++)if(S[i]!=S[i+l/2])return false;
 return true;
}
void verify_rational(const vector<int>& F,int &cases,int &drifts,int &constant,int &pSmall){
 int m=F.size(),b=m/2;
 if(m<4||least_period(F)!=m)return;
 int a=0,s=0;
 while(a<m&&!F[a])a++;
 if(a==m)return;
 for(int f:F)s+=f!=0;
 vector<int>C(b),B(b);
 map<int,int> freq;
 for(int i=0;i<b;i++){C[i]=F[i]+F[b+i];B[i]=F[b+i];freq[C[i]]++;}
 int c=freq.begin()->first;
 for(auto [v,k]:freq)if(k>freq[c])c=v;
 int l=least_period(C);
 vector<long long> CL(C.begin(),C.end()),E(m-1);
 // 2 F' - c S_m', at b-th roots.
 for(int i=1;i<m;i++)E[i-1]=1LL*i*(2*F[i]-c);
 int J=0,p=1;
 for(int order=2;order<=b;order*=2){
  if(!vanishes(CL,order)||!vanishes(E,order)){J+=order/2;p=order;}
 }
 if(p%l){cerr<<"bad root period missed C"<<endl;exit(1);}
 vector<int>D(b);
 for(int i=0;i<b;i++)D[i]=B[(i-l+b)%b]-B[i]+(i<l?C[i]-c:0);
 if(!period(D,p)){cerr<<"first-order difference not periodic"<<endl;exit(1);}
 int r=b/p,ue=0,star=0,nonzeros=0,actualChanges=0;
 vector<int>label(p,-1);
 for(int i=0;i<p;i++){
  int ce=C[i]-c;
  ue+=ce!=0;
  if(!ce && F[i]==0 && c!=0)label[i]=0;
  else if(!ce && B[i]==0 && c!=0)label[i]=1;
  else label[i]=2;
  for(int j=0;j+1<r;j++){
   // Multiply by r to use exact integer arithmetic even if drift is fractional.
   if(1LL*r*(B[i+(j+1)*p]-B[i+j*p])!=-ce){
    cerr<<"arithmetic drift failure"<<endl;exit(1);
   }
   if(ce)drifts++;
  }
  star+=label[i]==2;
 }
 vector<int>T(b);
 for(int i=1;i<m;i++)if(F[i]!=F[i-1])T[i%b]=1;
 int t=accumulate(T.begin(),T.end(),0),miss=0;
 for(int i=0;i<p;i++){
  bool all=true;
  for(int j=0;j<r;j++)all&=T[i+j*p]!=0;
  miss+=all;
 }
 int g=max({generic(F,2),generic(F,3),generic(F,5)})-b;
 if(g<t+J-miss-ue){cerr<<"spectral physical rank failure m="<<m<<" p="<<p<<" g="<<g<<" bound="<<t+J-miss-ue<<endl;exit(1);}
 int zz=0;for(int i=0;i<m;i++)zz+=!F[i]&&!F[(i+a)%m];
 if(g*2<zz){cerr<<"zero shift failure"<<endl;exit(1);}
 if(a>=2){
  int tRuns=0,u=0,excess=0;
  for(int i=1;i<m;i++)if(!F[i-1]&&F[i])tRuns++;
  for(int i=a;i<m-a;){
   if(F[i]){i++;continue;}
   int j=i;while(j<m-a&&!F[j])j++;
   u+=(j-i==1);
   excess+=max(0,j-i-a-1);
   i=j;
  }
  if(g<s-b+a-1+2*tRuns-u+excess){
   cerr<<"refined run bound failure"<<endl;exit(1);
  }
 }
 if(c!=0){
  if(s<b+(r-2)*star){cerr<<"star support lower bound failure"<<endl;exit(1);}
  int changes=0;
  for(int i=0;i<p;i++){
   int j=p-1-i;
   if(label[j]!=(label[i]==2?2:1-label[i])){cerr<<"label reflection failure"<<endl;exit(1);}
   changes+=label[i]!=label[(i+1)%p];
  }
  if(t<r*changes-1-4*star){cerr<<"label transition failure"<<endl;exit(1);}
 }
 if(l==1)constant++;
 if(p<b)pSmall++;
 cases++;
}
int main(){
 invs[1]=1;for(int i=2;i<P;i++)invs[i]=P-(P/i)*invs[P%i]%P;
 int cases=0,drifts=0,constant=0,pSmall=0;
 for(int m:{4,8,16}){
  int d=(m-1)/2,N=1;for(int i=0;i<d;i++)N*=3;
  for(int code=1;code<N;code++){
   vector<int>F(m);int x=code;
   for(int i=1;i<=d;i++){F[i]=F[m-1-i]=x%3-1;x/=3;}
   verify_rational(F,cases,drifts,constant,pSmall);
  }
 }
 mt19937 gen(2298108);
 for(int m:{32,64,128})for(int it=0;it<80;it++){
  vector<int>F(m);for(int i=1;i<m/2;i++)F[i]=F[m-1-i]=int(gen()%7)-3;
  verify_rational(F,cases,drifts,constant,pSmall);
 }
 // Construct half-sum C with exceptional residues and arithmetic-drift B,
 // then symmetrize exactly. These test p<b, nonconstant C, nonbinary values.
 for(int p:{4,8,16,32})for(int r:{2,4,8})for(int it=0;it<8;it++){
  int b=p*r,m=2*b,c=(it%3==0)?0:2*r;
  vector<int>C(p,c),B0(p),B(b),F(m);
  if(it%4!=0){
   int i=gen()%(p/2);
   C[i]=C[p-1-i]=c+((it%2)?r:-r);
  }
  for(int i=0;i<p/2;i++){
   int e=C[i]-c;
   B0[i]=i?int(gen()%9)-4:C[i];
   B0[p-1-i]=C[i]+(r-1)*e/r-B0[i];
  }
  for(int j=0;j<r;j++)for(int i=0;i<p;i++){
   B[j*p+i]=B0[i]-j*(C[i]-c)/r;
   F[j*p+i]=C[i]-B[j*p+i];
   F[b+j*p+i]=B[j*p+i];
  }
  if(F.front()||F.back()){cerr<<"bad construction"<<endl;return 1;}
  verify_rational(F,cases,drifts,constant,pSmall);
 }
 cout<<"PASS "<<cases<<" rational periodicity/spectral/run certificates; "<<drifts<<" nonzero drift steps; "<<constant<<" constant half sums; "<<pSmall<<" proper bad-frequency periods; modulus "<<P<<".\n";
}
