#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <random>
#include <vector>
using namespace std; using U=uint64_t;
int m;U mask;
U rot(U x,int a){a=(a%m+m)%m;if(!a)return x;return ((x<<a)|(x>>(m-a)))&mask;}
vector<U> sub(const vector<int>& A,int k){vector<U>d(k+1);d[0]=1;int n=0;for(int a:A){n++;for(int j=min(k,n);j>=1;j--)d[j]|=rot(d[j-1],a);}return d;}
U sumset(U A,U B){U z=0;for(;B;B&=B-1)z|=rot(A,__builtin_ctzll(B));return z;}
U neg(U A){U z=0;for(;A;A&=A-1)z|=1ull<<((m-__builtin_ctzll(A))%m);return z;}
int total(const vector<int>& A){int s=0;for(int a:A)s=(s+a)%m;return s;}
bool check(const vector<int>& A,const vector<int>& B,const vector<int>& C,const vector<int>& D){int k=C.size();auto a=sub(A,m),b=sub(B,m),c=sub(C,k),d=sub(D,k);if((a[m]&b[m]&1)!=0)return true;for(int j=1;j<k;j++){if(sumset(a[m-j],b[m-j])&neg(sumset(c[j],d[j])))return true;}return false;}
int main(int argc,char**argv){m=atoi(argv[1]);assert(m<=63&&m>=3);mask=(1ull<<m)-1;int trials=atoi(argv[2]);mt19937 rng(119);vector<int> div;for(int i=1;i<=m;i++)if(m%i==0)div.push_back(i);for(int z=0;z<trials;z++){int k=2+rng()%(m-2),L=2*m-k;vector<vector<int>> X;for(int n:{L,L,k,k}){int t=rng()%m,d=div[rng()%div.size()],q=rng()%101,step=m/d;vector<int>A;for(int i=0;i<n;i++)A.push_back(rng()%100<q?t:(t+step*(rng()%d))%m);X.push_back(A);}int sum=0;for(auto A:X)sum=(sum+total(A))%m;X[3].back()=(X[3].back()+m-sum)%m;if(!check(X[0],X[1],X[2],X[3])){cout<<"BAD m="<<m<<" k="<<k<<" trial="<<z<<"\n";for(auto A:X){for(int a:A)cout<<a<<",";cout<<"\n";}return 1;}}cout<<"PASS m="<<m<<" trials="<<trials<<"\n";}
