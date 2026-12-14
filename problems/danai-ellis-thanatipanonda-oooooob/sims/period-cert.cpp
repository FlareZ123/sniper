// Exact normal-play Version B backward induction, sorted padded tuples.
#include <bits/stdc++.h>
using namespace std; using U=uint64_t;
U C[128][128];
int main(int argc,char**argv){
 if(argc!=3)return 2;
 int k=atoi(argv[1]),m=atoi(argv[2]);
 if(k<1||m<3||k+m>=64)return 2;
 for(int n=0;n<128;n++){C[n][0]=1;for(int j=1;j<=n;j++) C[n][j]=C[n-1][j-1]+C[n-1][j];}
 U N=C[k+m][k];cerr<<"states "<<N<<"\n";
 vector<unsigned char>P(N);vector<int>a(k);
 vector<int> maxbad(k+1,-1),periodbad(k+1,-1);
 vector<vector<int>>ex(k+1),pex(k+1);
 vector<U> rowbad(k+1),checks(k+1),mismatch(k+1);
 auto ideal=[](int n,int o){if(n%2) return o%2==0; if(o<n/2) return o%2==0; if(o>n/2) return o%2==1;return false;};
 for(U r=0;r<N;r++){
  bool lose=1; int first=k,n=0,o=0;
  for(int i=0;i<k;i++)if(a[i]){
   first=min(first,i);n++;o+=a[i]%2;
   if(i==0||a[i]!=a[i-1]){U q=r-C[a[i]+i-1][i];assert(q<r);if(P[q])lose=0;}
  }
  if(n){U q=0;for(int i=first;i<k;i++)q+=C[a[i]+i-1][i+1];assert(q<r);if(P[q])lose=0;}
  P[r]=lose;
  if(n>=3&&lose!=ideal(n,o)){
   if(a[first]>maxbad[n]){maxbad[n]=a[first];ex[n]=a;}
   if(a[first]>(n+2)/3)rowbad[n]++;
  }
  for(int i=first;i<k;){
   int j=i+1;while(j<k&&a[j]==a[i])j++;int h=a[i];
   if(h>=3){
    int t=i;while(t>0&&a[t-1]==h-1)t--;
    U q=r-C[h+i-1][i]-C[h+t-2][t];assert(q<r);
    if(h==m) checks[n]++;
    if(P[q]!=lose){
     if(h>periodbad[n]){periodbad[n]=h;pex[n]=a;}
     if(h==m)mismatch[n]++;
    }
   }
   i=j;
  }
  if(r+1<N){int i=0;while(i+1<k&&a[i]==a[i+1])i++;a[i]++;for(int j=0;j<i;j++)a[j]=0;}
 }
 for(int n=1;n<=k;n++){
  cout<<"k="<<n<<" maxbadmin="<<maxbad[n]<<" count violations="<<rowbad[n]<<" example ";
  for(int v:ex[n])if(v)cout<<v<<",";
  cout<<"; max period mismatch height="<<periodbad[n]<<" example ";
  for(int v:pex[n])if(v)cout<<v<<",";
  cout<<"; top tests="<<checks[n]<<", mismatches="<<mismatch[n]<<"\n";
 }
}
