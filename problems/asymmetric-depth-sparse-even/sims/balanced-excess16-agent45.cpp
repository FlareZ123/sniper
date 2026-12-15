// Exhaustive E=16 balanced signed-kernel multigraph sieve, for n=18,22,26.
// Output exact determinant-square survivors for characteristic-polynomial follow-up.
#include <array>
#include <vector>
#include <iostream>
#include <cstdint>
#include <algorithm>
#include <set>
#include <boost/multiprecision/cpp_int.hpp>
using boost::multiprecision::cpp_int;
using A=std::array<std::array<int,16>,16>;
using P=std::array<int,8>;
std::vector<P> ps;
void partitions(P p,int k,int m){if(k==8){ps.push_back(p);return;}for(int x=0;x<=m+1;x++){if(k%2&&x==p[k-1])continue;p[k]=x;partitions(p,k+1,std::max(m,x));}}
std::vector<std::vector<int>> pp;
void iparts(std::vector<int> p,int n,int lo){if(!n){pp.push_back(p);return;}for(int k=lo;k<=n;k++){auto q=p;q.push_back(k);iparts(q,n-k,k);}}
struct Edge{int s,i,t,j;};
int inv[7][257],primes[7]={101,103,107,109,113,127,131};bool sq[7][257];
int mod(int x,int p){x%=p;return x<0?x+p:x;}
int rank_det(const A& Z,int l,int n,int pi,bool rank_only){int p=primes[pi];int M[16][16];for(int i=0;i<l;i++)for(int j=0;j<l;j++)M[i][j]=mod(rank_only?Z[i][j]:(n-1)*(i==j)-4*Z[i][j],p);
 int rank=0,d=1;for(int j=0;j<l;j++){int k=rank;while(k<l&&!M[k][j])k++;if(k==l){if(!rank_only)return 0;continue;}if(k!=rank){for(int z=j;z<l;z++)std::swap(M[rank][z],M[k][z]);d=p-d;}int a=M[rank][j],iv=inv[pi][a];d=d*a%p;for(k=rank+1;k<l;k++)if(M[k][j]){int w=M[k][j]*iv%p;for(int z=j+1;z<l;z++)M[k][z]=mod(M[k][z]-w*M[rank][z],p);M[k][j]=0;}rank++;}return rank_only?rank:d;}
cpp_int determinant(const A&Z,int l,int n){cpp_int M[16][16];for(int i=0;i<l;i++)for(int j=0;j<l;j++)M[i][j]=(n-1)*(i==j)-4*Z[i][j];cpp_int prev=1;int sign=1;for(int k=0;k<l-1;k++){if(M[k][k]==0){int i=k+1;while(i<l&&M[i][k]==0)i++;if(i==l)return 0;for(int j=k;j<l;j++)std::swap(M[k][j],M[i][j]);sign=-sign;}cpp_int p=M[k][k];for(int i=k+1;i<l;i++)for(int j=k+1;j<l;j++)M[i][j]=(M[i][j]*p-M[i][k]*M[k][j])/prev;prev=p;for(int i=k+1;i<l;i++)M[i][k]=0;}return sign*M[l-1][l-1];}
cpp_int sqrtint(cpp_int x){if(x<=1)return x;cpp_int y=cpp_int(1)<<((boost::multiprecision::msb(x)+2)/2);while(true){cpp_int z=(y+x/y)/2;if(z>=y)return y;y=z;}}
struct Stats{uint64_t rank=0,modular=0,exact=0,nonpositive=0,square=0;};Stats st[3];
std::set<std::vector<int>> seen[3];
int main(){for(int pi=0;pi<7;pi++){int p=primes[pi];for(int x=0;x<p;x++){sq[pi][x*x%p]=1;if(x)for(int y=1;y<p;y++)if(x*y%p==1){inv[pi][x]=y;break;}}}
 partitions({},0,-1);iparts({},4,1);std::cout<<"partitions "<<ps.size()<<" cycle partitions "<<pp.size()<<std::endl;if(ps.size()!=1657||pp.size()!=5)return 2;
 uint64_t count=0;
 for(auto p:pp){std::vector<Edge>es;int start=0;for(int h:p){std::vector<std::pair<int,int>> q;for(int j=0;j<h;j++)for(int c=0;c<2;c++)for(int i=0;i<2;i++)q.push_back({c,start+2*j+i});for(int k=0;k<(int)q.size();k++){auto [s,i]=q[k];auto[t,j]=q[(k+1)%q.size()];es.push_back({s,i,t,j});}start+=2*h;}if(es.size()!=16||start!=8)return 3;
 for(const auto&a:ps)for(const auto&b:ps){++count;int u=*std::max_element(a.begin(),a.end())+1,l=u+*std::max_element(b.begin(),b.end())+1;A Z{};for(auto e:es){int x=e.s?u+b[e.i]:a[e.i],y=e.t?u+b[e.j]:a[e.j];if(x==y)return 4;Z[x][y]++;Z[y][x]++;}int r=rank_det(Z,l,0,0,true);
 for(int ni=0;ni<3;ni++){int n=18+4*ni;auto&s=st[ni];if(r*(n-1)>l*(l-1)){s.rank++;continue;}
 bool ok=true;for(int pi=0;pi<7;pi++){int p0=primes[pi],d=rank_det(Z,l,n,pi,false);if((n-l)&1)d=d*(n-1)%p0;if(!sq[pi][d]){ok=false;break;}}if(!ok){s.modular++;continue;}
 cpp_int D=determinant(Z,l,n);if(D<=0){s.nonpositive++;continue;}if((n-l)&1)D*=n-1;cpp_int q=sqrtint(D);if(q*q!=D){s.exact++;continue;}s.square++;
 std::vector<int> key{l};for(int i=0;i<l;i++)for(int j=i+1;j<l;j++)key.push_back(Z[i][j]);if(seen[ni].insert(key).second){std::cout<<"SQUARE "<<n<<" "<<l;for(size_t k=1;k<key.size();k++)std::cout<<" "<<key[k];std::cout<<"\n";}
 }}
 std::cout<<"through "<<count<<std::endl;
 }
 for(int ni=0;ni<3;ni++){auto s=st[ni];if(s.rank+s.modular+s.exact+s.nonpositive+s.square!=count)return 5;std::cout<<"PASS n="<<18+4*ni<<" total="<<count<<" rank="<<s.rank<<" modular="<<s.modular<<" exact="<<s.exact<<" nonpositive="<<s.nonpositive<<" square="<<s.square<<" distinct_labeled="<<seen[ni].size()<<"\n";}if(count!=13728245)return 6;
}
