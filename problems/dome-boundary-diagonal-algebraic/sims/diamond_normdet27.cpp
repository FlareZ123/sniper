#include <iostream>
#include <vector>
#include <array>
#include <cassert>
#include <algorithm>
#include <chrono>
#include <string>
using namespace std;
using U=uint32_t;using V=vector<U>;using E=array<U,4>;
const U p=65537;
U add(U a,U b){U s=a+b;return s>=p?s-p:s;}
U sub(U a,U b){return a>=b?a-b:a+p-b;}
U mul(U a,U b){return uint64_t(a)*b%p;}
U neg(U a){return a?p-a:0;}
U powm(U a,U n){U r=1;while(n){if(n&1)r=mul(r,a);a=mul(a,a);n>>=1;}return r;}
U inv(U a){assert(a);return powm(a,p-2);}
void ntt(V &a,bool inverse){size_t n=a.size();for(size_t i=1,j=0;i<n;i++){size_t bit=n>>1;for(;j&bit;bit>>=1)j^=bit;j^=bit;if(i<j)swap(a[i],a[j]);}for(size_t len=2;len<=n;len*=2){U w=powm(3,(p-1)/len);if(inverse)w=inv(w);for(size_t i=0;i<n;i+=len){U q=1;for(size_t j=0;j<len/2;j++){U u=a[i+j],v=mul(a[i+j+len/2],q);a[i+j]=add(u,v);a[i+j+len/2]=sub(u,v);q=mul(q,w);}}}if(inverse){U q=inv(n);for(U &x:a)x=mul(x,q);}}
struct Algebra{
 int m,n,N;V b,d; // B=y^m+sum b_i y^i, D=w^n+sum d_{ji} w^j y^i
 V timesY(const V &v) const{V a(N);for(int j=0;j<n;j++){int k=j*m;U s=v[k+m-1];a[k]=neg(mul(s,b[0]));for(int i=1;i<m;i++)a[k+i]=sub(v[k+i-1],mul(s,b[i]));}return a;}
 V timesW(const V &v) const{
 V a(N);for(int j=1;j<n;j++)for(int i=0;i<m;i++)a[j*m+i]=v[(j-1)*m+i];
 V top(v.end()-m,v.end());for(int i=0;i<m;i++){
 if(top[i]){V f=d;for(int k=0;k<i;k++)f=timesY(f);for(int j=0;j<N;j++)a[j]=sub(a[j],mul(top[i],f[j]));}}
 return a;}
 U det(const V &v) const{
 V A(N*N);V w=v;for(int j=0;j<n;j++){V y=w;for(int i=0;i<m;i++){copy(y.begin(),y.end(),A.begin()+(j*m+i)*N);if(i+1<m)y=timesY(y);}if(j+1<n)w=timesW(w);}
 U det=1;for(int k=0;k<N;k++){int i=k;while(i<N&&!A[i*N+k])i++;if(i==N)return 0;if(i!=k){for(int j=k;j<N;j++)swap(A[i*N+j],A[k*N+j]);det=neg(det);}U pivot=A[k*N+k];det=mul(det,pivot);U z=inv(pivot);for(int j=k+1;j<N;j++)A[k*N+j]=mul(A[k*N+j],z);for(i=k+1;i<N;i++){U f=A[i*N+k];if(!f)continue;for(int j=k+1;j<N;j++)A[i*N+j]=sub(A[i*N+j],mul(f,A[k*N+j]));}}
 return det;}
};
vector<E> readpoly(){int k;cin>>k;vector<E> a(k);for(E &e:a)cin>>e[0]>>e[1]>>e[2]>>e[3];return a;}
int main(int argc,char**argv){ios::sync_with_stdio(false);cin.tie(nullptr);int m,n,da,dc;cin>>m>>n>>da>>dc;auto B=readpoly(),D=readpoly(),A=readpoly(),C=readpoly();int N=m*n,deg=N*max(da,dc);int K=1;while(K<=deg)K*=2;assert(K<=65536);assert(powm(3,(p-1)/2)==p-1);int start=argc>1?stoi(argv[1]):0,end=argc>2?stoi(argv[2]):K;cerr<<"N="<<N<<" bound="<<deg<<" NTT="<<K<<" range="<<start<<":"<<end<<"\n";
 auto eval=[&](U z,int mode){V zp(100,1);for(int i=1;i<100;i++)zp[i]=mul(zp[i-1],z);Algebra a{m,n,N,V(m),V(N)};
 for(auto [j,i,k,v]:B)if(i<U(m)){assert(j==0);a.b[i]=add(a.b[i],mul(v,zp[k]));}
 for(auto [j,i,k,v]:D)if(j<U(n)){assert(i<U(m));a.d[j*m+i]=add(a.d[j*m+i],mul(v,zp[k]));}
 V u(N),v(N);for(auto [j,i,k,c]:A){assert(j<U(n)&&i<U(m));u[j*m+i]=add(u[j*m+i],mul(c,zp[k]));}
 for(auto [j,i,k,c]:C){assert(j<U(n)&&i<U(m));v[j*m+i]=add(v[j*m+i],mul(c,zp[k]));}
 if(mode==0)return a.det(u);if(mode==1)return a.det(v);for(int i=0;i<N;i++)u[i]=add(u[i],mul(mode-1,v[i]));return a.det(u);};
 U root=powm(3,(p-1)/K),z=powm(root,start);int mode=argc>3?stoi(argv[3]):0;for(int k=start;k<end;k++){cout<<k<<" "<<eval(z,mode)<<"\n";z=mul(z,root);}
}
