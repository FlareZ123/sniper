#include<bits/stdc++.h>
using namespace std;
// Compute 2R-1 mod p on all vectors in [1,p-1]^k, for fixed quotient edges and clique flags.
int main(int argc,char**argv){
 if(argc!=5)return 2;
 int k=stoi(argv[1]),mask=stoi(argv[2]),flag=stoi(argv[3]),p=stoi(argv[4]);
 if(k<1||k>4||p<3||p>37)return 2;
 int B=p,N=1; vector<int>powB(k,1);
 for(int i=0;i<k;i++){powB[i]=N;N*=B;}
 vector<array<int,5>> a(N);vector<int>ct(N),edges(N),conn(N),total(N);
 vector<vector<int>> bi(B,vector<int>(B));
 for(int i=0;i<B;i++){bi[i][0]=bi[i][i]=1;for(int j=1;j<i;j++)bi[i][j]=(bi[i-1][j-1]+bi[i-1][j])%p;}
 vector<int>pw(1+k*k*B*B,1);for(int i=1;i<(int)pw.size();i++)pw[i]=2*pw[i-1]%p;
 for(int x=0;x<N;x++){int y=x;for(int i=0;i<k;i++){a[x][i]=y%B;y/=B;ct[x]+=a[x][i];if(flag>>i&1)edges[x]+=a[x][i]*(a[x][i]-1)/2;}int bit=0;for(int i=0;i<k;i++)for(int j=i+1;j<k;j++){if(mask>>bit&1)edges[x]+=a[x][i]*a[x][j];bit++;}total[x]=pw[edges[x]];}
 for(int x=1;x<N;x++){
  int root=0;while(!a[x][root])root++;int sum=0;
  auto rec=[&](auto&&self,int i,int y,int coef)->void{
   if(i==k){if(y!=x)sum=(sum+coef*conn[y]%p*total[x-y])%p;return;}
   int b=a[x][i];if(i==root){for(int j=1;j<=b;j++)self(self,i+1,y+j*powB[i],coef*bi[b-1][j-1]%p);}
   else for(int j=0;j<=b;j++)self(self,i+1,y+j*powB[i],coef*bi[b][j]%p);
  };
  rec(rec,0,0,1);conn[x]=(total[x]-sum+p)%p;
 }
 for(int x=1;x<N;x++){bool good=1;for(int i=0;i<k;i++)if(!a[x][i])good=0;
  if(good&&2*conn[x]%p==total[x]){for(int i=0;i<k;i++)cout<<a[x][i]<<' ';cout<<'\n';}}
}
