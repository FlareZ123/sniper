// Independent exhaustive finite comparison against the closed model list.
// All ordered pairs of nonempty subsets with |A|>|B|, including saturation.
// Not a proof for arbitrary primes.
#include <bits/stdc++.h>
using namespace std;
using U=uint32_t;using K=uint64_t;
int p,M;U all;
int mod(int a){a%=p;return a<0?a+p:a;}
U interval(int s,int n){U b=0;for(int i=0;i<n;i++)b|=1u<<mod(s+i);return b;}
U affine(U A,int d,int t){U ans=0;while(A){int i=__builtin_ctz(A);A&=A-1;ans|=1u<<mod(d*i+t);}return ans;}
U negset(U A){return affine(A,-1,0);}
int card(U A){return __builtin_popcount(A);}
K key(U A,U B){return ((K)A<<p)|B;}
void run(int P){p=P;M=1<<p;all=M-1;unordered_set<K> models;
 auto add=[&](U A,U B){assert(card(A)>card(B)&&B);models.insert(key(A,B));};
 auto orbit=[&](U A,U B){for(int d=1;d<p;d++)for(int t=0;t<p;t++)add(affine(A,d,t),affine(B,d,t));};
 for(int a=2;a<=p;a++)for(int b=1;b<a;b++){
  int n=a+b;
  if(n<=p-1){
   if(b==1){for(U A=1;A<M;A++)if(card(A)==a)for(U x=A;x;x&=x-1)add(A,x&-x);}
   else if(b==2){orbit(interval(0,a),3);for(int s=3;s+a-3<=p-2;s++)orbit(3|interval(s,a-2),3);}
   else if(a==b+1){U A=interval(0,a);for(int x=0;x<a;x++)orbit(A,A^(1u<<x));if(a==4)for(int r=1;r<p;r++)for(int s=1;s<p;s++)if(s!=r&&s!=p-r){U C=(1u<<r)|(1u<<(p-r))|(1u<<s)|(1u<<(p-s));for(U x=C;x;x&=x-1)orbit(C,C^(x&-x));}}
   else if(a==b+2){U A=interval(0,a);orbit(A,A^3);orbit(A,A^5);}
   else {orbit(interval(0,a),interval(0,b));if(p==13&&a==7&&b==4){U A=0,B=0;for(int x:{0,4,7,8,10,11,12})A|=1u<<x;for(int x:{0,7,8,11})B|=1u<<x;orbit(A,B);}}
  }else if(n==p){int d=(p+1)/2;U D=interval(0,b);orbit(all^interval(1,b),negset(D));D=interval(-d-b+1,b);orbit(all^D,negset(D));for(int r=1;r<b;r++){int s=b-r;U I=interval(-d-s+1,s);D=interval(0,r)|I;orbit(all^(interval(1,r)|I),negset(D));}}
  else if(n==p+1){for(U B=1;B<M;B++)if(card(B)==b)for(U x=B;x;x&=x-1){int c=__builtin_ctz(x);U A=all^(affine(B,-1,2*c)^(1u<<c));add(A,B);}}
 }
 vector<U>S(M);vector<int>sz(M);for(int B=1;B<M;B++)sz[B]=sz[B&(B-1)]+1;
 long long tested=0,critical=0;for(U A=1;A<M;A++){int a=sz[A];if(a<2)continue;U row[32]={};for(int b=0;b<p;b++)row[b]=affine(A^(A&(1u<<b)),1,b);S[0]=0;for(U B=1;B<M;B++){S[B]=S[B&(B-1)]|row[__builtin_ctz(B)];int b=sz[B];if(a<=b)continue;bool eq=card(S[B])==min(p,a+b-2);bool pred=a+b>=p+2||models.count(key(A,B));tested++;critical+=eq;if(eq!=pred){cerr<<"mismatch p="<<p<<" A="<<A<<" B="<<B<<" a="<<a<<" b="<<b<<" S="<<S[B]<<" eq="<<eq<<" pred="<<pred<<endl;exit(1);}}}
 cout<<"PASS p="<<p<<" tested="<<tested<<" critical="<<critical<<" nontrivial models="<<models.size()<<endl;
}
int main(){for(int p:{2,3,5,7,11,13})run(p);}
