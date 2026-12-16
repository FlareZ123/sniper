// Exact rank certificate, Agent8 2026-12-05.
// g++ -O3 -std=c++17 prime_cube_disjoint_rank_agent8.cpp -o rank && ./rank 5 && ./rank 7
#include <bits/stdc++.h>
using namespace std;
const int MOD=1009; int inv[MOD];
int norm(int a){a%=MOD;return a<0?a+MOD:a;}
int rankmat(vector<vector<int>> A,int n){
 int m=A.size(),r=0;
 for(int j=0;j<n;j++){
  int i=r;while(i<m&&!A[i][j])i++;if(i==m)continue;
  swap(A[i],A[r]);int b=inv[A[r][j]];
  for(int k=j;k<n;k++)A[r][k]=A[r][k]*b%MOD;
  for(int i=r+1;i<m;i++)if(A[i][j]){
   int c=A[i][j];for(int k=j;k<n;k++)A[i][k]=norm(A[i][k]-c*A[r][k]);
  }
  r++;if(r==n)break;
 }
 return r;
}
int main(int argc,char**argv){
 int p=argc>1?atoi(argv[1]):5;
 if(p!=5&&p!=7){cerr<<"Use p=5 or p=7 for this certificate.\n";return 2;}
 int m=p*p,d=(p-1)/2;
 inv[1]=1;for(int i=2;i<MOD;i++)inv[i]=MOD-MOD/i*inv[MOD%i]%MOD;
 int N=1;for(int i=0;i<p;i++)N*=3;
 vector<vector<int>> seq;
 for(int v=0;v<N;v++){
  vector<int>a(p);int z=v,s=0,w=0;
  for(int i=0;i<p;i++){a[i]=z%3-1;z/=3;s+=a[i];w+=i*a[i];}
  if(!s&&!w)seq.push_back(a);
 }
 int Z=1;for(int i=0;i<d;i++)Z*=3;
 long long ct=0,rankbad=0;map<pair<int,int>,long long> counts;vector<int> g(m);
 function<void(int,int)> rec=[&](int r,int used){
  if(r<=d){
   for(auto&a:seq){
    bool nz=any_of(a.begin(),a.end(),[](int x){return x;});
    if(used+2*nz>p-2)continue;
    for(int k=0;k<p;k++){int i=r+k*p;g[i]=a[k];g[m-i]=-a[k];}
    rec(r+1,used+2*nz);
   }
   return;
  }
  for(int v=0;v<Z;v++){
   int z=v;bool nz=0;
   for(int k=1;k<=d;k++){int a=z%3-1;z/=3;g[k*p]=a;g[m-k*p]=-a;nz|=(a!=0);}
   int missing=p-used-nz;
   if(missing<2||(!used&&!nz))continue;
   ct++;
   if(!used){counts[{missing,0}]++;continue;} // dilation, handled analytically
   vector<int>G(m),id(m);int c=1;
   for(int i=1;i<m;i++){G[i]=G[i-1]+g[i];id[i]=g[i]?id[i-1]:c++;}
   int rnk=0;
   for(int y:{2,7,11}){
    vector<vector<int>>A(m,vector<int>(c));
    for(int r=0;r<m;r++)for(int t=0;t<m;t++){
     int j=(r-t+m)%m;
     A[r][id[t]]=norm(A[r][id[t]]+(G[t]-G[j])*(t>r?y:1));
    }
    rnk=max(rnk,rankmat(A,c));
    if(rnk==c-1)break;
   }
   int null=c-rnk;
   counts[{missing,null}]++;
   if(null>1){
    rankbad++;
    if(rankbad<=10){cout<<"g";for(int a:g)cout<<" "<<a;cout<<" | missing="<<missing<<" null="<<null<<"\n";}
   }
  }
 };
 rec(1,0);
 cout<<"p="<<p<<" balanced sequences="<<seq.size()<<" tested="<<ct<<" nondilation rankbad="<<rankbad<<"\n";
 for(auto [k,v]:counts)cout<<"missing="<<k.first<<" "<<(k.second==0?"dilation":k.second==1?"nondilation":"FAILED")<<" "<<v<<"\n";
 map<pair<int,int>,long long> expected=p==5?
   map<pair<int,int>,long long>{{{2,1},96},{{3,1},12},{{4,0},8}}:
   map<pair<int,int>,long long>{{{2,1},79872},{{3,1},3072},{{4,1},2496},{{5,1},96},{{6,0},26}};
 if(rankbad||counts!=expected||ct!=(p==5?116:85562)||seq.size()!=(p==5?7:33))return 1;
 cout<<"PASS\n";return 0;
}
