// Independent exact modular-rank and real-PSD Gram census for F17.
#include <bits/stdc++.h>
using namespace std;
using I=__int128_t;
using M=vector<vector<int>>;
int mod(int a){a%=17;return a<0?a+17:a;}
int inv(int a){for(int b=1;b<17;b++)if(mod(a*b)==1)return b;abort();}
I det(M A){
 int n=A.size();vector<vector<I>> B(n,vector<I>(n));
 for(int i=0;i<n;i++)for(int j=0;j<n;j++)B[i][j]=A[i][j];
 I prev=1;int sign=1;
 for(int k=0;k<n-1;k++){
  if(!B[k][k]){int i=k+1;while(i<n&&!B[i][k])i++;if(i==n)return 0;swap(B[i],B[k]);sign=-sign;}
  I pivot=B[k][k];
  for(int i=k+1;i<n;i++)for(int j=k+1;j<n;j++){I z=B[i][j]*pivot-B[i][k]*B[k][j];assert(z%prev==0);B[i][j]=z/prev;}
  for(int i=k+1;i<n;i++)B[i][k]=0;
  prev=pivot;
 }return sign*B[n-1][n-1];
}
bool inverse(M A,M& B){
 int n=A.size();B.assign(n,vector<int>(n));for(int i=0;i<n;i++)B[i][i]=1;
 for(auto&row:A)for(int&x:row)x=mod(x);
 for(int k=0;k<n;k++){
  int i=k;while(i<n&&!A[i][k])i++;if(i==n)return false;
  swap(A[i],A[k]);swap(B[i],B[k]);int d=inv(A[k][k]);
  for(int j=0;j<n;j++){A[k][j]=mod(A[k][j]*d);B[k][j]=mod(B[k][j]*d);}
  for(i=0;i<n;i++)if(i!=k){d=A[i][k];for(int j=0;j<n;j++){A[i][j]=mod(A[i][j]-d*A[k][j]);B[i][j]=mod(B[i][j]-d*B[k][j]);}}
 }return true;
}
bool connected(const M&A){
 int n=A.size();vector<int>seen(n);seen[0]=1;vector<int>q={0};
 while(!q.empty()){int i=q.back();q.pop_back();for(int j=0;j<n;j++)if(i!=j&&A[i][j]&&!seen[j]){seen[j]=1;q.push_back(j);}}
 return accumulate(seen.begin(),seen.end(),0)==n;
}
int main(){
 for(int r=1;r<=4;r++){
  vector<pair<int,int>> edges;for(int i=0;i<r;i++)for(int j=i+1;j<r;j++)edges.push_back({i,j});
  int pmax=1;for(auto e:edges)pmax*=5;
  uint64_t bases=0,pdnodes=0,sg=0;int maxpd=0,maxsg=0;
  for(int code=0;code<pmax;code++){
   M A(r,vector<int>(r));for(int i=0;i<r;i++)A[i][i]=12;
   int t=code;for(auto[i,j]:edges){A[i][j]=A[j][i]=-(t%5);t/=5;}
   vector<int> perm(r);iota(perm.begin(),perm.end(),0);bool canonical=true;
   do{int z=0,m=1;for(auto[i,j]:edges){z+=m*(-A[perm[i]][perm[j]]);m*=5;}if(z<code){canonical=false;break;}}while(next_permutation(perm.begin(),perm.end()));
   if(!canonical)continue;
   M B;if(!inverse(A,B))continue;
   bool pd=true;for(int k=1;k<=r;k++){M C(k,vector<int>(k));for(int i=0;i<k;i++)for(int j=0;j<k;j++)C[i][j]=A[i][j];if(det(C)<=0){pd=false;break;}}
   if(!pd)continue;bases++;
   auto form=[&](const vector<int>&v,const vector<int>&w){int z=0;for(int i=0;i<r;i++)for(int j=0;j<r;j++)z+=v[i]*B[i][j]*w[j];return mod(z);};
   int vmax=1;for(int i=0;i<r;i++)vmax*=5;
   vector<vector<int>>V;
   for(int z=0;z<vmax;z++){vector<int>v(r);int x=z;for(int&i:v){i=-(x%5);x/=5;}if(form(v,v)==12)V.push_back(v);}
   int nv=V.size();M pair(nv,vector<int>(nv,99));
   for(int i=0;i<nv;i++)for(int j=0;j<i;j++){int z=form(V[i],V[j]);if(z==0||z>=13)pair[i][j]=pair[j][i]=z==0?0:z-17;}
   auto dfs=[&](auto&&self,M& C,vector<int>&chosen,const vector<int>&cand)->void{
    pdnodes++;int n=C.size();maxpd=max(maxpd,n);
    for(int i:cand){
     vector<int>row=V[i];for(int j:chosen)row.push_back(pair[i][j]);assert((int)row.size()==n);
     for(int j=0;j<n;j++)C[j].push_back(row[j]);row.push_back(12);C.push_back(row);
     // C's proper prefix is PD, so determinant sign is an exact Schur test.
     // Hadamard keeps determinant/intermediates safely inside 128-bit for the
     // actual r<=4 search; assert n<=12 before every determinant.
     assert(n<=12);I d=det(C);
     if(d==0){if(connected(C)){maxsg=max(maxsg,n+1);sg++;}}
     else if(d>0){
      vector<int>next;for(int j:cand)if(j>i&&pair[i][j]!=99)next.push_back(j);
      chosen.push_back(i);self(self,C,chosen,next);chosen.pop_back();
     }
     C.pop_back();for(auto&v:C)v.pop_back();
    }
   };
   vector<int>chosen,cand(nv);iota(cand.begin(),cand.end(),0);dfs(dfs,A,chosen,cand);
  }
  cout<<"RANK "<<r<<" BASES "<<bases<<" PD_NODES "<<pdnodes<<" MAX_PD "<<maxpd<<" SINGULAR "<<sg<<" MAX_CONNECTED_SINGULAR "<<maxsg<<"\n";
  if(r==1)assert(maxpd<=1&&maxsg<=1);
  if(r==2)assert(max(maxpd,maxsg)<=3);
  if(r==3)assert(bases==32&&maxpd==6&&maxsg==6);
  if(r==4)assert(bases==845&&maxpd==9&&maxsg==10);
 }
}
