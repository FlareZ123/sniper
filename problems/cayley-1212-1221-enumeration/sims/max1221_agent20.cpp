#include <algorithm>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <unordered_map>
#include <vector>
using namespace std;
using U=uint64_t;
// State: n active letters (unused or appeared); mask[a] bit 0 seen, bit b+1? for b>a
// encode triangular bits: field width n-a, LSB=used, higher j = prior appearance after first a.
// last = n means previous letter permanently irrelevant. A letter can be blocked
// only when a larger letter is appended, so last new letter remains active.
struct Res {int length; int choice;};
unordered_map<U,Res> memo[13];
U key(int n, int last,const vector<int>& A){U z=last;for(int a=0;a<n;a++) z=(z<<(n-a))|A[a];return z;}
Res solve(int n,int last,const vector<int>& A){
 U z=key(n,last,A); auto it=memo[n].find(z);if(it!=memo[n].end())return it->second;
 Res res{0,-1};
 for(int b=0;b<n;b++) if(b!=last){
  int removed=0;vector<int> B=A;B[b]|=1;
  for(int a=0;a<b;a++)if(A[a]&1){int m=1<<(b-a);if(A[a]&m)removed|=1<<a;else B[a]|=m;}
  vector<int> C;int newlast=0;
  for(int a=0;a<n;a++)if(!(removed>>a&1)){
   if(a==b)newlast=C.size();int u=B[a]&1,j=1;
   for(int c=a+1;c<n;c++)if(!(removed>>c&1)){if(B[a]>>(c-a)&1)u|=1<<j;j++;}
   C.push_back(u);
  }
  int v=1+solve(C.size(),newlast,C).length;
  if(v>res.length)res={v,b};
 }
 memo[n].emplace(z,res);return res;
}
void witness(int n,int last,vector<int>A,vector<int> labels,vector<int>&out){
 int b=solve(n,last,A).choice;if(b<0)return;out.push_back(labels[b]);
 int removed=0;vector<int>B=A;B[b]|=1;for(int a=0;a<b;a++)if(A[a]&1){int m=1<<(b-a);if(A[a]&m)removed|=1<<a;else B[a]|=m;}
 vector<int>C,la;int newlast=0;for(int a=0;a<n;a++)if(!(removed>>a&1)){if(a==b)newlast=C.size();int u=B[a]&1,j=1;for(int c=a+1;c<n;c++)if(!(removed>>c&1)){if(B[a]>>(c-a)&1)u|=1<<j;j++;}C.push_back(u);la.push_back(labels[a]);}
 witness(C.size(),newlast,C,la,out);
}
int main(int argc,char**argv){int maxn=argc>1?atoi(argv[1]):7;if(maxn<1||maxn>10){cerr<<"require 1 <= k <= 10 (64-bit state key)\n";return 2;}for(int n=1;n<=maxn;n++){auto start=chrono::steady_clock::now();vector<int>A(n,0),labels(n),out;for(int a=0;a<n;a++)labels[a]=a+1;int m=solve(n,n,A).length;witness(n,n,A,labels,out);cout<<n<<" "<<m<<" "<<memo[n].size()<<" states "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<" sec : ";for(int a:out)cout<<a<<",";cout<<endl;}}
