// Exact sorted-deficit certificate for complete multipartite graphs with pair parts.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>
#include <vector>
using namespace std;
using U=__uint128_t;
const int N=15; // proof/overflow certificate uses m<=11,k<2m
U fac[34], D[N];int m,a,k;U target;vector<int> ds;uint64_t cases,bad;vector<int> witness;U worst;
U powi(U x,int n){U p=1;while(n--)p*=x;return p;}
U choose(int n,int s){return fac[n]/fac[s]/fac[n-s];}
U chrom(int M,int K){if(K<M)return 0;U v=0;for(int j=0;j<=min(M,K-M);j++)v+=choose(M,j)*(fac[K]/fac[K-M-j]);return v;}
string show(U x){if(!x)return "0";string s;while(x){s.push_back('0'+x%10);x/=10;}reverse(s.begin(),s.end());return s;}
U lower(){
 U total=0;
 for(int j=0;j<=m;j++){
  const int r=max(0,j-a),p=min(j,a);
  U dp[N][2]={};dp[0][1]=1;
  for(int i=0;i<m;i++){
   U nd[N][2]={};int d=ds[i];
   for(int s=max(0,i-(m-j));s<=min(i,j);s++){
    int mono=a+j+i-s+1-d;
    if(i-s<m-j&&mono>0){nd[s][0]+=dp[s][0]*mono;nd[s][1]+=dp[s][1]*mono;}
    if(s<j){
     if(s<p){int u=a+j-2*s,w=u*(u-1)+d;nd[s+1][0]+=dp[s][0]*w;nd[s+1][1]+=dp[s][1]*w;}
     else if(d>=s-p+1){int w=max(d,r);nd[s+1][0]+=dp[s][0]*w;if(d>=r)nd[s+1][1]+=dp[s][1]*w;else nd[s+1][0]+=dp[s][1]*w;}
    }
   }
   for(int s=0;s<=j;s++){dp[s][0]=nd[s][0];dp[s][1]=nd[s][1];}
  }
  if(r){U den=powi(r,r),num=dp[j][1]*D[r]+dp[j][0]*fac[r];total+=(num+den-1)/den;}
  else total+=dp[j][1];
  if(total>=target)return total; // a valid partial sum suffices
 }
 return total;
}
void visit(int i,int lo){
 if(i==m){cases++;U v=lower();if(v<target){bad++;if(v<worst){worst=v;witness=ds;}}return;}
 for(int d=lo;d<=k;d++){ds[i]=d;visit(i+1,d);}
}
int main(int argc,char**argv){
 fac[0]=1;for(int i=1;i<34;i++)fac[i]=fac[i-1]*i;
 D[1]=1;D[2]=2;D[3]=18;D[4]=158;D[5]=1640;D[6]=49184;D[7]=2083831;for(int r=8;r<N;r++)D[r]=powi(r,r);
 int M=argc>1?stoi(argv[1]):10,lo=argc>2?stoi(argv[2]):2;assert(lo>=2&&M>=lo&&M<=11);
 uint64_t totalProfiles=0;int parameterCases=0;
 for(m=lo;m<=M;m++)for(a=1;a<m;a++){
  k=m+a;int r=k-2,h=m-1;
  U X=chrom(h,k-1),Y=chrom(h,k-2);
  if(X*r<=Y*(r+2*h*k))continue; // first-pair ratio proved analytically
  target=chrom(m,k);
  ds.resize(m);cases=bad=0;worst=target;visit(0,1); // only positive deficits; zeros handled by induction
  assert(cases==choose(k+m-1,m));
  cout<<"m="<<m<<" a="<<a<<" k="<<k<<" profiles="<<cases<<" bad="<<bad<<" target="<<show(target)<<flush;
  if(bad){cout<<" worst="<<show(worst)<<" deficits=";for(int x:witness)cout<<x<<",";}
  cout<<endl;
  assert(bad==0);
  totalProfiles+=cases;parameterCases++;
 }
 cout<<parameterCases<<" parameter cases, "<<totalProfiles<<" profiles PASS\n";
}
