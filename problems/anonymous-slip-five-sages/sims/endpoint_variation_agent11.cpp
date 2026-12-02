#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <unordered_set>
#include <vector>
using namespace std;
constexpr int N=60, MOD=240, P=1009;
using Key=array<unsigned char,N>;
struct Hash { size_t operator()(const Key& k) const {uint64_t h=0xcbf29ce484222325ULL; for(auto x:k) h=(h^x)*1099511628211ULL; return h;} };
struct Term {int i,d; Key k;};
int mod(int x,int p){return (x%p+p)%p;}
int inv(int x){for(int y=1;y<P;y++)if(x*y%P==1)return y;assert(false);return 0;}
Key add(const Key&a,const Key&b){Key c;for(int i=0;i<N;i++)c[i]=(a[i]+b[i])%MOD;return c;}
Key comp(const Key&a){Key c;for(int i=0;i<N;i++)c[i]=mod(160-a[i],MOD);return c;}
int main(){
 map<array<int,3>,int> index;
 for(int a=0;a<5;a++)for(int b=0;b<5;b++)for(int c=0;c<5;c++)if(a!=b&&a!=c&&b!=c){int n=index.size(); index[{a,b,c}]=n;}
 assert(index.size()==N);
 int A[N][N]={}, B[N][N]={}, aug[N][2*N]={};
 array<int,5> s={0,1,2,3,4}; int permutations=0;
 do {int x[3];for(int i=0;i<3;i++)x[i]=index.at({s[i],s[i+1],s[i+2]});for(int i=0;i<3;i++)for(int j=0;j<3;j++)if(i!=j)A[x[i]][x[j]]++;permutations++;}while(next_permutation(s.begin(),s.end()));
 assert(permutations==120);
 for(int i=0;i<N;i++){assert(accumulate(A[i],A[i]+N,0)==12);for(int j=0;j<N;j++)aug[i][j]=A[i][j];aug[i][N+i]=1;}
 // Recover an integer matrix B=240 A^{-1} modulo 1009, then check over Z.
 for(int j=0;j<N;j++){
  int i=j;while(i<N&&!aug[i][j])i++;assert(i<N);
  for(int k=0;k<2*N;k++)swap(aug[i][k],aug[j][k]);
  int d=inv(aug[j][j]);for(int k=0;k<2*N;k++)aug[j][k]=aug[j][k]*d%P;
  for(int r=0;r<N;r++)if(r!=j){int m=aug[r][j];for(int k=0;k<2*N;k++)aug[r][k]=mod(aug[r][k]-m*aug[j][k],P);}
 }
 for(int i=0;i<N;i++)for(int j=0;j<N;j++){assert(aug[i][j]==(i==j));int x=aug[i][j+N]*MOD%P;B[i][j]=x>P/2?x-P:x;}
 for(int i=0;i<N;i++)for(int j=0;j<N;j++){int sum=0;for(int k=0;k<N;k++)sum+=A[i][k]*B[k][j];assert(sum==(i==j?MOD:0));}
 vector<Term> v;for(int i=0;i<N;i++)for(int d=-4;d<=8;d++)if(d){Term t={i,d,{}};for(int j=0;j<N;j++)t.k[j]=mod(B[j][i]*d,MOD);v.push_back(t);}
 unordered_set<Key,Hash> H;H.reserve(300000);H.insert(Key{});for(auto&t:v)H.insert(t.k);
 for(int i=0;i<(int)v.size();i++)for(int j=i+1;j<(int)v.size();j++)if(v[i].i!=v[j].i)H.insert(add(v[i].k,v[j].k));
 assert(H.size()==255601);for(const auto& x:H)assert(!H.count(comp(x)));
 // Every nonempty support can be relabelled to contain the triple (0,1,2), index 0.
 long long tests=0;
 for(int z=0;z<12;z++)for(int i=12;i<(int)v.size();i++)for(int j=i+1;j<(int)v.size();j++)if(v[i].i!=v[j].i){tests++;assert(!H.count(comp(add(v[z].k,add(v[i].k,v[j].k)))));}
 assert(tests==2956608);
 cout<<"PASS: 120 permutations, exact 60x60 inverse identity, "<<H.size()<<" pair keys, "<<tests<<" normalized triples; support <=5 excluded\n";
}
