// Exact weighted path subset-DP diagnostic; C++17.
#include <bits/stdc++.h>
using namespace std;
int B;vector<int>w;long long cnt;
bool check(){
 int n=w.size(); if(n<=B)return true;
 int S[100];S[0]=0;for(int i=0;i<n;i++)S[i+1]=S[i]+w[i];
 int F[12][100];
 for(int r=0;r<B;r++)for(int l=0;l<=n;l++){
  if(l==n){F[r][l]=n;continue;}
  int j=l;while(j+1<n&&S[j+2]-S[l+1]<=r)j++;
  int u=j;while(u+1<n&&S[u+1]-S[j]<=r)u++;
  F[r][l]=u+1;
 }
 int dp[4096];dp[0]=0;
 for(int s=1;s<(1<<B);s++){
  dp[s]=0;for(int r=0;r<B;r++)if(s>>r&1)
   dp[s]=max(dp[s],F[r][dp[s^(1<<r)]]);
  if(dp[s]==n)return true;
 }
 return false;
}
void fail(){cerr<<"COUNTEREXAMPLE B="<<B<<": ";for(int x:w)cerr<<x<<",";cerr<<endl;exit(1);}
void rec(int rem){if(!rem){++cnt;if(!check())fail();return;}
 for(int x=1;x<=rem;x++){w.push_back(x);rec(rem-x);w.pop_back();}}
int main(int argc,char**argv){
 if(argc<2)return 2;B=atoi(argv[1]);if(B<1||B>8)return 2;
 if(argc==2){if(B>5)return 2;rec(B*B);cout<<"PASS "<<cnt<<endl;return 0;}
 mt19937 rng(12345);int trials=atoi(argv[2]);if(trials<1)return 2;
 for(int i=0;i<trials;i++){w.clear();int m=B*B;
  while(m){int x=1;while(x<m&&rng()%100<(i%99))x++;w.push_back(x);m-=x;}
  if(!check())fail();
 }
 cout<<"PASS "<<trials<<endl;
}
