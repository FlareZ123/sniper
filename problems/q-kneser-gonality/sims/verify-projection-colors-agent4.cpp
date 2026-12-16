// Exact certificate verifier: all color assignments up to PGL(2,q), plus MDS.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
struct FF{
 int p,d,Q,mod;vector<int> E,L;vector<vector<uint16_t>> S;
 FF(int pp,int dd,int f):p(pp),d(dd),Q(1),mod(f){for(int i=0;i<d;i++)Q*=p;L.assign(Q,-1);E.resize(2*(Q-1));int a=1;for(int i=0;i<Q-1;i++){assert(a&&L[a]<0);L[a]=i;E[i]=E[i+Q-1]=a;a=raw(a,p);}assert(a==1);if(p!=2&&Q<=7000){S.resize(Q,vector<uint16_t>(Q));for(int a=0;a<Q;a++)for(int b=0;b<Q;b++)S[a][b]=subslow(a,b);}}
 int raw(int a,int b)const{vector<int>A(d),B(d),F(d),C(2*d-1);int f=mod;for(int i=0;i<d;i++){A[i]=a%p;a/=p;B[i]=b%p;b/=p;F[i]=f%p;f/=p;}for(int i=0;i<d;i++)for(int j=0;j<d;j++)C[i+j]=(C[i+j]+A[i]*B[j])%p;for(int i=2*d-2;i>=d;i--)for(int j=0;j<d;j++)C[i-d+j]=(C[i-d+j]+p-C[i]*F[j]%p)%p;int c=0;for(int i=d-1;i>=0;i--)c=c*p+C[i];return c;}
 int subslow(int a,int b)const{int r=0,m=1;for(int i=0;i<d;i++){r+=m*((a%p-b%p+p)%p);m*=p;a/=p;b/=p;}return r;}
 int sub(int a,int b)const{return p==2?a^b:(!S.empty()?S[a][b]:subslow(a,b));}
 int mul(int a,int b)const{return a&&b?E[L[a]+L[b]]:0;}
 int divi(int a,int b)const{assert(b);return a?E[L[a]+Q-1-L[b]]:0;}
 vector<int> colors(int q)const{vector<int> f{0,Q,1};for(int a=2;a<Q;a++)if((long long)L[a]*(q-1)%(Q-1)==0)f.push_back(a);assert((int)f.size()==q+1);return f;}
};
bool invertible(int a[32][32],int n,const FF&F){for(int j=0;j<n;j++){int r=j;while(r<n&&!a[r][j])r++;if(r==n)return false;if(r!=j)for(int h=j;h<n;h++)swap(a[r][h],a[j][h]);for(int i=j+1;i<n;i++)if(a[i][j]){int c=F.divi(a[i][j],a[j][j]);for(int h=j+1;h<n;h++)a[i][h]=F.sub(a[i][h],F.mul(c,a[j][h]));}}return true;}
void verify(int q,int k,int p,int e,int poly,vector<int>x,vector<int>repair={}){
 int N=k+2,s=N/2;assert(N<=32&&N%2==0&&(int)x.size()==N);FF F(p,k*e,poly);vector<vector<int>>G(N,vector<int>(s));for(int i=0;i<N;i++){G[i][0]=1;for(int j=1;j<s;j++)G[i][j]=F.mul(G[i][j-1],x[i]);}if(!repair.empty()){assert((int)repair.size()==s);G[0]=repair;}
 int a[32][32];int minors=0;for(int mask=0;mask<(1<<N);mask++)if(__builtin_popcount((unsigned)mask)==s){int r=0;for(int i=0;i<N;i++)if(mask>>i&1){for(int j=0;j<s;j++)a[r][j]=G[i][j];r++;}assert(invertible(a,s,F));minors++;}
 auto colors=F.colors(q);vector<vector<vector<int>>>rows(N,vector<vector<int>>(q+1,vector<int>(N)));for(int i=0;i<N;i++)for(int c=0;c<=q;c++)for(int j=0;j<s;j++){if(colors[c]==F.Q)rows[i][c][s+j]=G[i][j];else{rows[i][c][j]=G[i][j];rows[i][c][s+j]=F.sub(0,F.mul(colors[c],G[i][j]));}}
 vector<int> choice(N),counts(q+1);long long checks=0;
 auto dfs=[&](auto&&self,int i,int seen)->void{if(i==N){if(seen>=3){for(int r=0;r<N;r++)for(int j=0;j<N;j++)a[r][j]=rows[r][choice[r]][j];assert(invertible(a,N,F));checks++;}return;}for(int c=0;c<(seen<3?seen+1:q+1);c++)if(counts[c]<s-1){counts[c]++;choice[i]=c;self(self,i+1,max(seen,c+1));counts[c]--;}};dfs(dfs,0,0);
 cout<<"q="<<q<<" k="<<k<<" field="<<F.Q<<" MDS minors="<<minors<<" colorings="<<checks<<" PASS\n";
}
int main(){
 verify(2,6,2,1,3,{0,1,23,42,25,6,61,16});
 verify(3,6,3,1,5,{0,1,32,715,398,638,430,146});
 verify(4,6,2,2,83,{0,1,1860,3005,360,3065,1652,2489});
 verify(2,8,2,1,29,{0,1,192,219,59,11,41,29,176,36},{204,1,83,180,112});
 verify(3,8,3,1,29,{0,1,5735,650,4806,2223,497,1087,1639,2653});
 verify(4,8,2,2,45,{0,1,27052,38313,40345,13205,3396,9906,36922,15754});
 verify(5,8,5,1,38,{0,1,208207,378585,134002,136764,249721,141755,376495,87020});
}
